# TGUtilities

[![Build Status](https://github.com/imohag9/TGUtilities.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/imohag9/TGUtilities.jl/actions/workflows/CI.yml?query=branch%3Amain)[![Aqua QA](https://raw.githubusercontent.com/JuliaTesting/Aqua.jl/master/badge.svg)](https://github.com/JuliaTesting/Aqua.jl)[![SciML Code Style](https://img.shields.io/static/v1?label=code%20style&message=SciML&color=9558b2&labelColor=389826)](https://github.com/SciML/SciMLStyle)

## Description

The `TGUtilities` module provides a comprehensive collection of utility functions and tools
designed to streamline various development tasks within Julia projects. It includes functionalities for:

## Features

*   **Structured Error Handling**: `tgError` type for detailed, trackable errors with metadata (ID, timestamp, layer, severity, solutions, tags).
*   **XML Serialization**: `to_xml()` function converts Julia data structures (dicts, arrays, structs) to formatted XML.
*   **JSON Schema Generation**: `to_json_schema()` function creates JSON schemas from Julia types.

## Installation

```julia
using Pkg
Pkg.add("TGUtilities")
```

## Quick Start

### Error Handling

```julia
using TGUtilities

# Create a structured error
err = tgError(
    message = "File not found",
    layer = "file",
    severity = "error",
    possible_solutions = ["Check the file path", "Ensure the file exists"]
)
# Test if err is an instance of TGErro
@show isTGError(err)
# Convert to JSON
json_string = OpenAPI.to_json(err)
println(json_string)
```

### XML Serialization

```julia
using TGUtilities

data = Dict(
    "user" => Dict(
        "name" => "Alice",
        "roles" => ["admin", "user"]
    )
)

# Convert to XML
xml_string = to_xml(data)
println(xml_string)
# Output:
# <user>
#     <name>
#     Alice
#     </name>
#     <roles>
#         <item>
#         admin
#         </item>
#         <item>
#         user
#         </item>
#     </roles>
# </user>
```

### JSON Schema Generation

```julia
using TGUtilities

struct Person
    name::String
    age::Int
    active::Bool
end

# Generate JSON Schema
schema_json = to_json_schema(Person)
println(schema_json)
# Output:
# {"type":"object","properties":{"name":{"type":"string"},"age":{"type":"integer"},"active":{"type":"boolean"}},"required":["name","age","active"]}
```

## License

MIT License.
