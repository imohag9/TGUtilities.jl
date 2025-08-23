
@testset "to_xml Implementation" begin
    struct MyStruct
        a::Int
        b::String
    end
    @testset "to_xml basic dictionary" begin
        d = Dict("file_name" => "Readme.md", "action" => "delete")
        xml = to_xml(d)
        @test occursin("<file_name>", xml)
        @test occursin("</file_name>", xml)
        @test occursin("Readme.md", xml)
        @test occursin("<action>", xml)
        @test occursin("delete", xml)
    end

    @testset "to_xml nested dictionary" begin
        d = Dict("meta" => Dict("user" => "imohag", "id" => 42))
        xml = to_xml(d)
        @test occursin("<meta>", xml)
        @test occursin("<user>", xml)
        @test occursin("imohag", xml)
        @test occursin("<id>", xml)
        @test occursin("42", xml)
    end

    @testset "to_xml array values" begin
        d = Dict("numbers" => [1, 2, 3])
        xml = to_xml(d)
        @test occursin("<numbers>", xml)
        @test occursin("<item>", xml)
        @test occursin("1", xml)
        @test occursin("2", xml)
        @test occursin("3", xml)
    end

    @testset "to_xml struct values" begin
        s = MyStruct(7, "hello")
        d = Dict("struct" => s)
        xml = to_xml(d)
        @test occursin("<struct>", xml)
        @test occursin("<a>", xml)
        @test occursin("7", xml)
        @test occursin("<b>", xml)
        @test occursin("hello", xml)
    end

    @testset "to_xml deeply nested" begin
        s = MyStruct(1, "x")
        d = Dict("outer" => Dict("inner" => Dict("struct" => s)))
        xml = to_xml(d)
        @test occursin("<outer>", xml)
        @test occursin("<inner>", xml)
        @test occursin("<struct>", xml)
        @test occursin("<a>", xml)
        @test occursin("1", xml)
        @test occursin("<b>", xml)
        @test occursin("x", xml)
    end

    @testset "to_xml escapes special characters" begin
        d = Dict("text" => "a < b & c > d")
        xml = to_xml(d)
        @test occursin("a &lt; b &amp; c &gt; d", xml)
    end

    @testset "to_xml handles empty dict" begin
        d = Dict{String, Any}()
        xml = to_xml(d)
        @test xml == ""
    end

    @testset "to_xml handles empty array" begin
        d = Dict("arr" => [])
        xml = to_xml(d)
        @test occursin("<arr>", xml)
        @test occursin("</arr>", xml)
    end
end