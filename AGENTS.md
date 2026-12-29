# PrePack repository instructions

These instructions apply to edits in this repository. For building libraries or authoring a reader, start with [LLM.md](LLM.md). Its first example converts two records into known bytes. The [function reference](LLM.md#all-42-functions) lists the public surface, return arity and mutation rules.

## Before editing

1. Identify the deliverable. A saved layout, a package, Luau emitted by the plugin and a patch to PrePack.luau have different consumers. For a user asking for a layout, prefer a small API script or partial package. Change the plugin when its behavior needs to change.
2. Read the relevant function in the working copy. The guide pins a reference revision. Prefer local changes when the working copy differs. Search by symbol before using a line number.
3. Write down the invariant you need to preserve. For a reader this might be “record 2 begins at byte 4”. For registry changes it might be “reopening Studio restores the same writer under its original spelling”.
4. Use a disposable library for mutation tests. A deletion can survive shutdown even when you never call Save yourself.

## Where to make a change

| Change | Check these paths together |
| --- | --- |
| Built-in writer | Live callback, name lookup, hints, count, stock defaults, bit-group display and matching reader. Look for Datatypes_Func_List and the exact type string. |
| Assembly | Assemblers, the selected assembler key, default editable source and API Compile. Confirm the assembler returns used length separately. |
| Emission | Emitters, name lookup, selection, editable source and API Emit. Check both escaping and the destination variable name. |
| Binary field metadata | encodeLayout, getLayout, the editor's field construction, assemblers, byte display, binary save, import and startup decode. |
| Saved code | RegisterCodeSave, editor compile path, saved source table, compiled rows, name lookup and deletion of live editor instances. |
| API surface | Public API table, declaration helpers, editor mutations, package field mapping, startup replay and cleanup. Update the [interface](LLM.md#copyable-luau-interface) and its matching method description together. |
| Library transfer | exportPackage, load, section source mapping, UI import/export and plugin settings. Check each path independently. |
| Plugin lifecycle | Initialization, selected keys, auto-save scheduling, unloading and ownership of the global. |

The file contains **source embedded inside strings** as well as the active built-ins. An embedded example named Test can resemble the active assembler. Trace the function actually reached by Compile before changing either. A built-in change and a user-defined source migration are separate decisions. Preserve user overrides unless migration is explicitly part of the request.

## Implementation conventions

- Preserve the existing Luau directives, copyright and license. Match local formatting. Keep API functions callable with a dot. Preserve argument order, multiple returns and the existing aliases.
- Reuse the established registration path so code text, compiled data, layout buffers, alias tables, UI counts, hints, managed definitions and deletion markers stay consistent.
- Store stable source text for replay. Keep returned closures independent of the temporary module after it is destroyed. Keep editor reads and writes on the existing ScriptEditorService paths.
- Preserve dense numeric iteration in record order. Avoid re-decoding a named layout for every record. Prefer fixed offsets when the schema actually fixes them. Count bytes copied, writer allocations and buffer capacity before claiming a speedup.
- Keep temporary buffers and field descriptors distinct. A callback returning extra capacity appends extra bytes. An assembler can return extra capacity because it separately reports its used length.
- Keep validation close to package loading and schema authoring. Avoid duplicating the same checks in every generated record read. If a change alters missing-writer behavior or overflow semantics, document the compatibility impact.
- Keep changes scoped. Avoid editor-wide restyling, unrelated renames, registration wrappers, extra global aliases and repository-wide formatting churn.

## Test matrix

Use the smallest applicable rows. The Command Bar should use the existing `_G.PrePack`. A second running copy can replace the global and invalidate lifecycle results.

| Changed area | Minimum evidence |
| --- | --- |
| Fixed layout | Two distinct rows, missing numeric default, signed negative and known little-endian multi-byte value. Check exact bytes and final used length. |
| Bit packing | First and last bit of a word, first flag of the next word, a non-flag separator and the second row's reset. Check explicit false against a nonempty default. |
| Strings | Empty, ordinary ASCII, embedded zero, multibyte text and the prefix boundary. Check the next field after a clamped value. |
| Emitter | Round-trip only the supplied prefix. Include a quote, backslash, LF, invalid UTF-8, empty payload and unused trailing capacity. |
| Registry | New name, case-insensitive conflict, explicit overwrite, missing getter, built-in override, removal, restoration and sorted listing. |
| Import | An omitted field, default skips, explicit false, invalid staged source, incoming selection, existing name in Deleted, unknown keys and a partial package. |
| Persistence | Fresh install, Save, Studio restart, reload of custom declarations, deleted built-in, selected names and a second save. Compare the actual live registry after restart. |
| UI and unload | Change a selected entry, delete it, reopen the editor, reload the plugin and inspect the current API owner. |

For a new field or assembler, supply a byte fixture and its reader in the same patch. When old payloads already exist, identify which version decodes them. Layout names alone are not encoded in the bytes. Append-only changes to fixed rows also change the stride.

## Documentation maintenance

- The 42 functions are defined in the API table near the end of PrePack.luau. Count the aliases as public keys. Verify each documented method exists in the current table. Never infer a plural Update method from a plural Register method.
- Run the small examples in [LLM.md](LLM.md) that cover the change. Inspect the saved code cache and selected defaults before and after a mutation.
- Keep Studio-only observations separate from CLI checks. A local Luau runner can exercise encoding math. It cannot verify Studio permissions, editor synchronization, widget rendering or plugin settings persistence by itself.
- At handoff, identify changed files, affected saved data, the commands or fixtures actually run and any remaining Studio checks. Keep timing claims tied to measurements.
