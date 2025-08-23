
"""
    TGError

A comprehensive error object for Julia AI Stack, providing detailed information
for tracking, categorization, and remediation of errors.

# Fields
- `id::String`: Unique identifier for tracking this specific error instance.
- `message::String`: Human-readable error message explaining what went wrong.
- `layer::String`: Error origin layer indicating where in the stack the error occurred.
  Common values include: `file`, `llm`, `serialization`, `network`, `validation`, `unknown`.
- `severity::String`: Severity level of the error for prioritization and filtering.
  Possible values: `debug`, `info`, `warning`, `error`, `critical`.
- `timestamp::ZonedDateTime`: ISO 8601 timestamp when the error occurred.
- `possible_solutions::Vector{String}`: Actionable solutions to resolve the error.
- `source::String`: The source of the error.
- `stacktrace::Vector{String}`: Captured stack trace frames showing the call sequence
  leading to the error.
- `tags::Vector{String}`: Categorization tags for filtering and searching errors.
"""
Base.@kwdef mutable struct TGError <: OpenAPI.APIModel
    id::Union{Nothing, String} = nothing
    message::Union{Nothing, String} = nothing
    layer::Union{Nothing, String} = nothing
    severity::Union{Nothing, String} = nothing
    timestamp::Union{Nothing, ZonedDateTime} = nothing
    possible_solutions::Union{Nothing, Vector{String}} = nothing
    source::Union{Nothing, String} = nothing
    stacktrace::Union{Nothing, Vector{String}} = nothing
    tags::Union{Nothing, Vector{String}} = nothing

    function TGError(id, message, layer, severity,timestamp, possible_solutions, source, stacktrace, tags, )

        o = new(id, message, layer, severity, timestamp, possible_solutions, source, stacktrace, tags, )
        OpenAPI.validate_properties(o)
        return o
    end
end # type tgError



"""
    tgError(; message=nothing, layer=nothing, severity=nothing, possible_solutions=nothing, source=nothing, stacktrace=nothing, tags=nothing)

Constructs a new `TGError` instance with a unique `id` and current `timestamp`.

# Arguments
- `message::Union{Nothing, String}`: Human-readable error message.
- `layer::Union{Nothing, String}`: Error origin layer.
- `severity::Union{Nothing, String}`: Severity level of the error. value must be in ["debug", "info", "warning", "error", "critical"]
- `possible_solutions::Union{Nothing, Vector{String}}`: Actionable solutions.
- `source::Union{Nothing, String}`: The source of the error.
- `stacktrace::Union{Nothing, Vector{String}}`: Captured stack trace frames.
- `tags::Union{Nothing, Vector{String}}`: Categorization tags.

# Returns
- `tgError`: A new `tgError` object.
"""

function tgError(;message= nothing, layer= nothing, severity= nothing, possible_solutions= nothing, source= nothing, stacktrace= nothing, tags= nothing )

        id = string(uuid4())


        timestamp = now(localzone())

    
    o = TGError(id, message, layer, severity, timestamp, possible_solutions, source, stacktrace, tags, )

    return o
end


const _property_types_TGError = Dict{Symbol,String}(Symbol("id")=>"String", Symbol("message")=>"String", Symbol("layer")=>"String", Symbol("severity")=>"String", Symbol("timestamp")=>"ZonedDateTime", Symbol("possible_solutions")=>"Vector{String}", Symbol("source")=>"String", Symbol("stacktrace")=>"Vector{String}", Symbol("tags")=>"Vector{String}", )
OpenAPI.property_type(::Type{ TGError }, name::Symbol) = Union{Nothing,eval(Base.Meta.parse(_property_types_TGError[name]))}

function OpenAPI.check_required(o::TGError)
    true
end

function OpenAPI.validate_properties(o::TGError)
    OpenAPI.validate_property(TGError, Symbol("id"), o.id)
    OpenAPI.validate_property(TGError, Symbol("message"), o.message)
    OpenAPI.validate_property(TGError, Symbol("layer"), o.layer)
    OpenAPI.validate_property(TGError, Symbol("severity"), o.severity)
    OpenAPI.validate_property(TGError, Symbol("timestamp"), o.timestamp)
    OpenAPI.validate_property(TGError, Symbol("possible_solutions"), o.possible_solutions)
    OpenAPI.validate_property(TGError, Symbol("source"), o.source)
    OpenAPI.validate_property(TGError, Symbol("stacktrace"), o.stacktrace)
    OpenAPI.validate_property(TGError, Symbol("tags"), o.tags)
end

function OpenAPI.validate_property(::Type{ TGError }, name::Symbol, val)

    if name === Symbol("id")
        OpenAPI.validate_param(name, "TGError", :format, val, "uuid")
    end



    if name === Symbol("severity")
        OpenAPI.validate_param(name, "TGError", :enum, val, ["debug", "info", "warning", "error", "critical"])
    end



    if name === Symbol("timestamp")
        OpenAPI.validate_param(name, "TGError", :format, val, "date-time")
    end




end

function isTGError(x::Any)
    return isa(x,TGError)
    
end
