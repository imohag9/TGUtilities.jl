using XML

"""
    to_xml(data)

Converts Julia data structures (dictionaries, arrays, structs) into an XML string.

# Arguments
- `data`: The Julia data structure to convert. Can be a dictionary, array, struct, or a primitive type.

# Returns
- `String`: An XML string representation of the input data.
"""
function to_xml(data)
    io = IOBuffer()
    _to_xml(io, data, 0)
    return String(take!(io))
end

"""
    _to_xml(io::IO, data, indent::Int)

Internal recursive function to convert Julia data to XML and write it to an IO buffer.

# Arguments
- `io::IO`: The IO buffer to write the XML to.
- `data`: The Julia data structure to convert.
- `indent::Int`: The current indentation level for pretty-printing the XML.
"""
function _to_xml(io::IO, data, indent::Int)
    indent_str = "    "^indent
    if isa(data, AbstractDict)
        for (key, value) in data
            tag = string(key)
            print(io, indent_str, "<$tag>\n")
            _to_xml(io, value, indent + 1)
            print(io, indent_str, "</$tag>\n")
        end
    elseif isa(data, AbstractArray)
        for item in data
            print(io, indent_str, "<item>\n")
            _to_xml(io, item, indent + 1)
            print(io, indent_str, "</item>\n")
        end
    elseif isstruct(data)
        for field in fieldnames(typeof(data))
            tag = string(field)
            val = getfield(data, field)
            print(io, indent_str, "<$tag>\n")
            _to_xml(io, val, indent + 1)
            print(io, indent_str, "</$tag>\n")
        end
    else
        print(io, indent_str, XML.escape(string(data)), "\n")
    end
end

"""
    isstruct(x)

Checks if a type is a concrete struct, excluding common non-struct types like
dictionaries, arrays, strings, symbols, numbers, and booleans.

# Arguments
- `x`: The type or value to check.

# Returns
- `Bool`: `true` if `x` is considered a struct for XML conversion purposes, `false` otherwise.
"""
isstruct(x) = isstructtype(typeof(x))
isstructtype(T) = isconcretetype(T) &&
                  !(T <: AbstractDict) &&
                  !(T <: AbstractArray) &&
                  T != String &&
                  T != Symbol &&
                  !(T <: Number) &&
                  T != Bool
export to_xml
