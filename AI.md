# PrePack assistant quick reference

The complete reference lives in [LLM.md](LLM.md). Read the section for the task. For work on PrePack.luau itself, follow [AGENTS.md](AGENTS.md).

| If the user asks for… | Read |
| --- | --- |
| A working Command Bar example | [First build](LLM.md#first-build) |
| Exact function names or typed Luau | [All 42 functions](LLM.md#all-42-functions) |
| A library, code entry or field list | [Code and layouts](LLM.md#code-and-layouts) |
| Game-side reads, flags or strings | [Binary formats](LLM.md#binary-formats) |
| Compilation without mutating the library | [Raw layouts](LLM.md#raw-layouts) |
| A writer, assembler, emitter or UI hint | [Extension contracts](LLM.md#extension-contracts) |
| Load, save, migration or selective import | [Packages and persistence](LLM.md#packages-and-persistence) |
| Incorrect length, missing fields or a failed call | [Troubleshooting](LLM.md#troubleshooting) |

## Six facts to keep in context

1. Use dot calls on `_G.PrePack` in Studio. Pack there and ship the matching reader and bytes.
2. RegisterLayout accepts `{Key=...,DataType=...,DefaultValue="..."}` entries. Compile takes a saved name or encoded field buffers. GetLayout returns decoded declarations.
3. Use `local data,used=api.Compile(rows,name,"Integrated")` and `local text=api.Emit(data,used,"Hex")`. A stock emitter produces Luau that creates a local `buff`.
4. Use exact type names in layouts. Integrated warns and omits an unknown type. Subsequent offsets change.
5. Register and Merge keep existing names by default. Update writes even when the target is absent. Selection keys and deletions have their own rules. Supply only the sections you intend to change.
6. Library sources execute in Studio and can replay on startup. Inspect unfamiliar packages before loading them. Test on an isolated save when the example modifies registries.

For a binary format proposal, include a row, the ordered layout, expected hex bytes, and the exact expression that reads at least the second row. State any precision loss or truncation that matters to that example.
