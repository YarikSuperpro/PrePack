# Claude Code instructions for PrePack

@AGENTS.md
@AI.md

## Read only what the task needs

Open [LLM.md](LLM.md) at the relevant heading before generating calls. For a new field type read “Custom data type” and “Integrated execution order”. For a package read “Package shape” and “What skipConflicts actually does”. For typed callers use “Copyable Luau interface”. For a consumer use “Binary formats” and the record examples.

## Match the deliverable to the request

- **A library for PrePack** — Return a small table or a Studio Command Bar snippet using the installed API. Use the existing library's canonical type names. Keep the user's current assembler and emitter unless they requested new defaults.
- **Generated game code** — Show exactly where the payload comes from, its used length, byte order and the matching read expression. Use the actual emitter's output variable. Keep Studio registry calls in the build step.
- **A custom extension** — Supply self-contained source with the exact return shape for singular or bulk registration. Give one byte-level test. Avoid capturing variables from the calling Command Bar.
- **A fix in PrePack.luau** — Trace the public call to its implementation and test the smallest failing example. Verify reload separately when editing source registries or settings.
- **A speed comparison** — Hold the records, layout, output and reader constant. Report compile, emit and read timings separately. State how many bytes are used and how many are allocated.

Prefer explicit assembler and emitter names for reproducible examples. For edits to saved data, inspect existing names first. A backup imported through Load merges into current state, so test exact restoration in isolation.
