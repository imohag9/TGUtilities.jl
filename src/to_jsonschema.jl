using OrderedCollections

"""
    to_json_schema(T::Type)

Generates a JSON Schema for the Julia type `T` without using JSONSchemaGenerator.
Handles nested structs, arrays, dicts, unions, and optional fields.
"""
function to_json_schema(T::Type)
    schema_dict = _type_to_schema(T)
    return OpenAPI.to_json(schema_dict)
end

"""
    _type_to_schema(T::Type)

Recursively converts a Julia type `T` into its corresponding JSON Schema representation.
Handles unions, arrays, dictionaries, structs, and primitive types.
"""
function _type_to_schema(T::Type)
    if T isa Union
        types = Base.uniontypes(T)
        schemas = []
        is_optional = false
        for typ in types
            if typ === Nothing || typ === Missing
                is_optional = true
            else
                push!(schemas, _type_to_schema(typ))
            end
        end
        if length(schemas) == 1
            return schemas[1]
        else
            return Dict("anyOf" => schemas)
        end
    elseif T <: AbstractArray
        item_schema = _type_to_schema(eltype(T))
        return Dict("type" => "array", "items" => item_schema)
    elseif T <: AbstractDict
        val_schema = _type_to_schema(valtype(T))
        return Dict("type" => "object", "additionalProperties" => val_schema)
    elseif _is_struct_type(T)
        return _struct_to_schema(T)
    else
        json_type = _determine_json_type(T)
        if json_type === nothing
            return Dict("type" => "string")
        else
            return Dict("type" => json_type)
        end
    end
end

"""
    _struct_to_schema(T::Type)

Converts a Julia struct type `T` into its JSON Schema representation,
including properties and required fields.
"""
function _struct_to_schema(T::Type)
    properties = OrderedDict{String, Any}()
    required = String[]

    for field in fieldnames(T)
        field_type = fieldtype(T, field)
        field_schema = _type_to_schema(field_type)
        is_optional = _is_optional_field(field_type)
        properties[string(field)] = field_schema
        if !is_optional
            push!(required, string(field))
        end
    end

    schema = Dict(
        "type" => "object",
        "properties" => properties
    )
    if !isempty(required)
        schema["required"] = required
    end
    return schema
end

"""
    _is_struct_type(T::Type)

Helper to determine if a type `T` is a struct type, excluding arrays and dictionaries.
"""
function _is_struct_type(T::Type)
    isstructtype(T) && !(T <: AbstractArray) && !(T <: AbstractDict)
end

"""
    _is_optional_field(T::Type)

Checks if a Julia type `T` represents an optional field, meaning it's a Union
that includes `Nothing` or `Missing`.
"""
function _is_optional_field(T::Type)
    T isa Union && (Nothing in Base.uniontypes(T) || Missing in Base.uniontypes(T))
end

"""
    _determine_json_type(T::Type)

Determines the corresponding JSON Schema type for a given Julia primitive type `T`.
Returns `nothing` if the type is not directly mappable to a standard JSON type.
"""
function _determine_json_type(T::Type)
    if T <: AbstractDict
        return "object"
    elseif T <: AbstractArray
        return "array"
    elseif T <: Bool
        return "boolean"
    elseif T <: Integer
        return "integer"
    elseif T <: Real
        return "number"
    elseif T <: AbstractString || T <: Symbol || T <: AbstractChar
        return "string"
    elseif T <: Nothing || T <: Missing
        return "null"
    else
        return nothing
    end
end

export to_json_schema