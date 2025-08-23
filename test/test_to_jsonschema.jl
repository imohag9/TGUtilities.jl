@testset "to_jsonschema Implementation" begin
# Sample types for testing
struct SimpleStruct
    a::Int
    b::String
end

struct NestedStruct
    x::SimpleStruct
    y::Vector{Float64}
end

struct DictStruct
    d::Dict{String, Int}
end

struct OptionalStruct
    a::Union{Int, Nothing}
    b::Union{String, Missing}
end

struct MixedStruct
    arr::Vector{Union{Int, Nothing}}
    dict::Dict{String, Union{Float64, Nothing}}
end



@testset "to_json_schema basic types" begin
    @test TGUtilities.to_json_schema(Int) == "{\"type\":\"integer\"}"
    @test TGUtilities.to_json_schema(Float64) == "{\"type\":\"number\"}"
    @test TGUtilities.to_json_schema(String) == "{\"type\":\"string\"}"
    @test TGUtilities.to_json_schema(Bool) == "{\"type\":\"boolean\"}"
end

@testset "to_json_schema simple struct" begin
    schema = TGUtilities.to_json_schema(SimpleStruct)
    @test occursin("\"type\":\"object\"", schema)
    @test occursin("\"a\":{\"type\":\"integer\"}", schema)
    @test occursin("\"b\":{\"type\":\"string\"}", schema)
    @test occursin("\"required\":[\"a\",\"b\"]", schema)
end

@testset "to_json_schema nested struct" begin
    schema = TGUtilities.to_json_schema(NestedStruct)
    @test occursin("\"x\"", schema)
    @test occursin("\"y\"", schema)
    @test occursin("\"items\":{\"type\":\"number\"}", schema)
end

@testset "to_json_schema dict struct" begin
    schema = TGUtilities.to_json_schema(DictStruct)
    @test occursin("\"type\":\"object\"", schema)
    @test occursin("\"additionalProperties\":{\"type\":\"integer\"}", schema)
end

@testset "to_json_schema optional fields" begin
    schema = TGUtilities.to_json_schema(OptionalStruct)
    @test occursin("\"a\":{\"type\":\"integer\"}", schema)
    @test occursin("\"b\":{\"type\":\"string\"}", schema)
    @test !occursin("\"required\"", schema)  # All fields optional
end

@testset "to_json_schema mixed struct" begin
    schema = TGUtilities.to_json_schema(MixedStruct)
    @test occursin("\"arr\"", schema)
    @test occursin("\"items\":{\"type\":\"integer\"}", schema)
    @test occursin("\"dict\"", schema)
    @test occursin("\"additionalProperties\":{\"type\":\"number\"}", schema)
end

@testset "to_json_schema union types" begin
    struct UnionStruct
        u::Union{Int, String}
    end
    schema = TGUtilities.to_json_schema(UnionStruct)
    @test occursin("\"anyOf\"", schema)
    @test occursin("\"type\":\"integer\"", schema)
    @test occursin("\"type\":\"string\"", schema)
end

@testset "to_json_schema arrays of structs" begin
    struct ArrayStruct
        arr::Vector{SimpleStruct}
    end
    schema = TGUtilities.to_json_schema(ArrayStruct)
    @test occursin("\"items\"", schema)
    @test occursin("\"a\":{\"type\":\"integer\"}", schema)
    @test occursin("\"b\":{\"type\":\"string\"}", schema)
end
end