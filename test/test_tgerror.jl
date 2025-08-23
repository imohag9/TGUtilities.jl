@testset "tgError Implementation" begin
    @testset "Basic Construction and Properties" begin
        err = tgError(;message="Test error")
        @test isTGError(err)
        @test err.message !== nothing
        @test err.id !== nothing
        @test err.layer === nothing
        @test err.timestamp !== nothing
        @test err.severity === nothing
        @test err.source === nothing
        @test err.possible_solutions === nothing
        @test err.tags === nothing

        # Test with all parameters
        err2 = tgError(;
            message="Detailed error",
            layer="llm",
            severity="critical",
            possible_solutions=["Check API key and retry"],
            tags=["timeout", "api"],
        )

        @test err2.layer == "llm"
        @test err2.severity == "critical"
        @test err2.possible_solutions == ["Check API key and retry"]
        @test "timeout" in err2.tags
    end

    @testset "Severity Validation" begin

        for severity in ["debug", "info", "warning", "error", "critical"]
            err = tgError(;message="Error", severity=severity)
            @test err.severity == severity
        end
    end

    @testset "Error Chaining and Copying" begin
        io_err = ErrorException("IO failure")
        base_err = tgError(;
            message=io_err.msg,
            layer="file",
            source=string(typeof(io_err))
        )

        # Test error chaining
        chained_err = tgError(;
            message="Chained error",
            layer="llm",
            source=base_err.source,
        )
        @test chained_err.source === string(typeof(io_err))

        # Test copying with modifications
        modified_err = tgError(;
            source=base_err.source,
            message="Modified message",
            layer="network"
        )
        @test modified_err.id !== base_err.id
        @test modified_err.message == "Modified message"
        @test modified_err.layer == "network"
        @test modified_err.tags == base_err.tags  # Unchanged
    end



    @testset "Serialization and Deserialization" begin
        original_err = tgError(;
            message="Serialization test error",
            layer="serialization",
            severity="warning",
            possible_solutions=["Use JSON3.jl for better performance"],
            tags=["performance", "json"],
        )

        # Test conversion to Dict
        json_str = OpenAPI.to_json(original_err)
        parsed_error = JSON.parse(json_str)

        @test parsed_error["message"] == "Serialization test error"
        @test parsed_error["layer"] == "serialization"
        @test parsed_error["severity"] == "warning"
        @test parsed_error["possible_solutions"][1] == "Use JSON3.jl for better performance"
        @test "performance" in parsed_error["tags"]
  

        # Test with source exception
        io_err = ErrorException("Underlying error")
        source_err = tgError(;message=io_err.msg, source=string(typeof(io_err)))
        source_json = OpenAPI.to_json(source_err)
        @test occursin("\"source\":\"ErrorException\"", source_json)
    end

end