using TGUtilities
using Test
using UUIDs
using JSON
using OpenAPI,Aqua



@testset "Project meta quality checks" begin
    # Not checking compat section for test-only dependencies
    Aqua.test_ambiguities(TGUtilities)
    Aqua.test_all(TGUtilities;
                  ambiguities=false,
                  project_extras=true,
                  deps_compat=true,
                  stale_deps=false,
                  piracies=false, 
                  unbound_args=true,
    )
end

include("test_tgerror.jl")
include("test_to_xml.jl")
include("test_to_jsonschema.jl")
