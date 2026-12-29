# PrePack API for Luau and AI assistants

Use this guide when generating **Studio build code** or a **game-side reader**. The Studio plugin owns the registries and runs the build. The game reads the bytes you ship. A reader needs the layout convention and payload, with no dependency on `_G.PrePack`.

Reviewed against [PrePack.luau at 49007b57](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L10251-L10308). The installed library can override built-ins. Inspect it before relying on a name or encoding.

## Find the right call

| Goal | Start here |
| --- | --- |
| Turn two rows into bytes and read them back | [First build](#first-build) |
| Look up arguments, return values and aliases | [All 42 functions](#all-42-functions) |
| Choose a field type and calculate offsets | [Binary formats](#binary-formats) |
| Build without touching saved layouts | [Raw layouts](#raw-layouts) |
| Use saved data or a script as input | [Code and layouts](#code-and-layouts) |
| Add a field, a whole-record encoder or a text format | [Extension contracts](#extension-contracts) |
| Install a library or move one between machines | [Packages and persistence](#packages-and-persistence) |
| Diagnose bad bytes or missing entries | [Troubleshooting](#troubleshooting) |
| Change the plugin implementation | [AGENTS.md](AGENTS.md) |

## First build

Open Studio in Edit mode with PrePack enabled. Run this in the Command Bar in a context that can see the plugin API. Each example is independent unless stated otherwise. Use **dot calls**. A colon passes the API table as the first argument.

### Inspect the session

```lua
local api=_G.PrePack
if not api then
    warn("PrePack is unavailable in this Studio context")
    return
end
local assembler,emitter=api.GetSelection()
print("Selection",assembler,emitter)
print("Code",table.concat(api.ListCodes(),", "))
print("Layouts",table.concat(api.ListLayouts(),", "))
print("Data types",table.concat(api.ListDataTypes(),", "))
print("Assemblers",table.concat(api.ListAssemblers(),", "))
print("Emitters",table.concat(api.ListEmitters(),", "))
```

The plugin assigns `_G.PrePack` after it initializes its registries and replays saved declarations. On unload it clears the binding if it still owns it. Reacquire it after a reload. This revision exposes no wait queue, readiness event or in-game decoder.

### Pack two records and verify the bytes

This example creates one temporary named layout. It checks the name first because registration skips conflicts by default. Use it in a scratch library. An interrupted run can leave the layout behind.

```lua
local api=_G.PrePack
local name="PP_Guide_TeamLevel_v1"
assert(api.GetLayout(name)==nil,"Choose an unused layout name")
api.RegisterLayout(name,{
    {Key="Team",DataType="U8"},
    {Key="Level",DataType="U8",DefaultValue="1"}
})
local rows={{Level=3,Team=9},{Team=7}}
local data,used=api.Compile(rows,name,"Integrated")
assert(used==4)
assert(buffer.readstring(data,0,used)==string.char(9,3,7,1))
local snippet=api.Emit(data,used,"Hex")
print(snippet)
api.DeleteLayout(name)
```

The first byte is 9 because the layout asks for Team first. The second row omits Level, so the U8 writer converts the string `"1"` to a number. The payload is `09 03 07 01`. No row count or field names precede it.

**Keep both return values.** The built-in assembler initially allocates 5,000 bytes. This example uses four. Passing `buffer.len(data)` to the emitter would serialize thousands of unused bytes. To pass just the payload to a consumer that requires an exact-size buffer, copy it once at the boundary.

```lua
local function exactCopy(data:buffer,used:number):buffer
    local out=buffer.create(used)
    buffer.copy(out,0,data,0,used)
    return out
end
```

For this particular layout a game-side reader can address either record directly. Luau arrays start at 1 and buffer offsets start at 0.

```lua
local function readTeamLevel(data:buffer,i:number):(number,number)
    local base=(i-1)*2
    return buffer.readu8(data,base),buffer.readu8(data,base+1)
end

local data=buffer.fromstring(string.char(9,3,7,1))
local team,level=readTeamLevel(data,2)
assert(team==7 and level==1)
```

### What the plugin emits

The stock Hex emitter returns this Luau fragment for the four-byte example.

```lua
local buff = buffer.create(4)
buffer.writestring(buff,0,
    "\x09\x03\x07\x01"
)
```

To make a ModuleScript, append `return buff` to that fragment. Keep it in the same scope. To generate the module text in Studio, use `local moduleText=api.Emit(data,used,"Hex").."\nreturn buff\n"`. A custom emitter may already return a complete module. Inspect its output first.

## All 42 functions

The signatures below describe callable values on `_G.PrePack`. Names before the parentheses are literal. `?` means optional or possibly nil. `()` on the right means **no return values**. An argument named `source` contains executable Luau or a source container, never a local filesystem path. See the [API table](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L10251-L10299).

### Shared types

```lua
type Source=string|LuaSourceContainer
type Row={[string]:any}
type Rows={Row}
type Field={Key:string,DataType:string,DefaultValue:string?}
type DeclarationLayout={Field}
type Layout={[number]:buffer}
type Writer=(data:any,default:string?,buff:buffer?,pos:number?,rep:number?,old:string?)->buffer
type Assembler=(data:{any},layout:Layout,writers:{[string]:Writer})->(buffer,number)
type Emitter=(data:buffer,length:number)->string
type ByteConsumption=(layout:Layout,labels:{[number]:TextLabel})->()
type Section="DataTypes"|"Assemblers"|"Emitters"|"ByteConsumption"
type Package={[string]:any}
```

These are documentation types. You can copy them into your own Luau module. The plugin exposes functions through a global table. It does not install these type names in your script. The data argument is typed broadly in the implementation because custom assemblers can accept other shapes. The examples use a dense array of dictionaries for Integrated.

### Copyable Luau interface

For typed access, place the shared types above and the following declaration in the same scope. In Studio you can then use `local api:PrePack=_G.PrePack` after checking availability. A type assertion describes the surface to the checker. It does not install a missing plugin. Package is intentionally open here. See [the structured package type](#package-shape) for building new inputs.

<details>
<summary>Expand the complete API type</summary>

```lua
type PrePack={
    Compile:(data:{any}|string,layout:Layout|string,assembler:string?)->(buffer,number),
    Emit:(data:buffer,length:number,emitter:string?)->string,
    GetSelection:()->(string,string),
    SetAssembler:(name:string)->(),
    SetEmitter:(name:string)->(),
    ListCodes:()->{string},
    ListLayouts:()->{string},
    ListDataTypes:()->{string},
    ListAssemblers:()->{string},
    ListEmitters:()->{string},
    GetCode:(name:string)->string?,
    GetCodeData:(name:string)->{any}?,
    GetLayout:(name:string)->DeclarationLayout?,
    GetDataType:(name:string)->(Writer?,string?,string?),
    GetAssembler:(name:string)->Assembler?,
    GetEmitter:(name:string)->Emitter?,
    RegisterCode:(name:string,source:Source,skip:boolean?)->(),
    UpdateCode:(name:string,source:Source)->(),
    RegisterLayout:(name:string,fields:DeclarationLayout,skip:boolean?)->(),
    UpdateLayout:(name:string,fields:DeclarationLayout)->(),
    RegisterDataType:(name:string,source:Source,skip:boolean?)->(),
    UpdateDataType:(name:string,source:Source)->(),
    RegisterAssembler:(name:string,source:Source,skip:boolean?)->(),
    UpdateAssembler:(name:string,source:Source)->(),
    RegisterEmitter:(name:string,source:Source,skip:boolean?)->(),
    UpdateEmitter:(name:string,source:Source)->(),
    RegisterDataTypes:(source:Source,skip:boolean?)->(),
    RegisterAssemblers:(source:Source,skip:boolean?)->(),
    RegisterEmitters:(source:Source,skip:boolean?)->(),
    DeleteCode:(name:string)->boolean,
    DeleteLayout:(name:string)->boolean,
    DeleteDataType:(name:string)->boolean,
    DeleteAssembler:(name:string)->boolean,
    DeleteEmitter:(name:string)->boolean,
    GetSource:(section:Section)->string,
    SetSource:(section:Section,input:Source)->(),
    UpdateSource:(section:Section,input:Source)->(),
    Load:(input:Source|Package,skipConflicts:boolean?)->(),
    Merge:(input:Source|Package,skipConflicts:boolean?)->(),
    Export:()->Package,
    ExportJSON:()->string,
    Save:()->(),
}
```

</details>

### Compile and emit

| Call | Returns | Behavior |
| --- | --- | --- |
| `Compile(data:{any}\|string,layout:Layout\|string,assembler:string?)` | `(buffer,number)` | Resolves each string as a saved name. Passes rows, encoded fields and the live writer registry to the chosen assembler. Returns its two results directly. |
| `Emit(data:buffer,length:number,emitter:string?)` | `string` | Passes the buffer and supplied byte count to the selected emitter. The caller supplies the valid length. |
| `GetSelection()` | `(string,string)` | Current assembler, then current emitter. Either name can be empty after deletion. |
| `SetAssembler(name:string)` | `()` | Resolves the name and changes the session default for subsequent builds. Raises if missing. |
| `SetEmitter(name:string)` | `()` | Resolves the name and changes the session default for subsequent emissions. Raises if missing. |

Passing an explicit assembler or emitter leaves the selection alone. If a saved name cannot be found, Compile raises `Code not found`, `Layout not found` or `Assembler not found`. Emit raises `Emitter not found`. A source string such as `"return {{X=2}}"` passed directly to Compile is looked up as a **code name**.

### Discover and read

| Call | Returns | How to use the result |
| --- | --- | --- |
| `ListCodes()` | `{string}` | Names of saved code sources. |
| `ListLayouts()` | `{string}` | Names of saved binary layouts. |
| `ListDataTypes()` | `{string}` | Registered field encoders. Use these exact spellings in fields. |
| `ListAssemblers()` | `{string}` | Registered record compilers. |
| `ListEmitters()` | `{string}` | Registered output generators. |
| `GetCode(name:string)` | `string?` | Saved Luau text. |
| `GetCodeData(name:string)` | `{any}?` | Live compiled table. Treat it as borrowed. Mutating it changes subsequent builds without updating saved source. |
| `GetLayout(name:string)` | `DeclarationLayout?` | Freshly decoded field tables. Edit the copy and call UpdateLayout to commit. |
| `GetDataType(name:string)` | `(Writer?,string?,string?)` | Callback, byte hint, layout hint. Missing entry returns three nils. |
| `GetAssembler(name:string)` | `Assembler?` | Current callable, including any override. |
| `GetEmitter(name:string)` | `Emitter?` | Current callable, including any override. |

Every List call builds a fresh sorted array. A missing named getter returns nil. Names are compared with `string.lower` for API lookup. Updated entries retain the existing key spelling. A field's `Key` indexes a record directly. Integrated looks up `writers[field.DataType]` directly too. Thus `GetDataType("u8")` can succeed while a field with `DataType="u8"` writes zero bytes. Store `"U8"`.

### Add or update one entry

| Register | Update | What the caller supplies |
| --- | --- | --- |
| `RegisterCode(name:string,source:Source,skip:boolean?)` | `UpdateCode(name:string,source:Source)` | Source returning the rows table. |
| `RegisterLayout(name:string,fields:DeclarationLayout,skip:boolean?)` | `UpdateLayout(name:string,fields:DeclarationLayout)` | Ordered field declarations. |
| `RegisterDataType(name:string,source:Source,skip:boolean?)` | `UpdateDataType(name:string,source:Source)` | Source returning one positional table `{writer,byteHint,layoutHint}`. |
| `RegisterAssembler(name:string,source:Source,skip:boolean?)` | `UpdateAssembler(name:string,source:Source)` | Source returning one assembler function. |
| `RegisterEmitter(name:string,source:Source,skip:boolean?)` | `UpdateEmitter(name:string,source:Source)` | Source returning one emitter function. |

All ten calls return `()`. Omitted skip or `true` keeps existing entries. Explicit `false` overwrites. Update is an **upsert**. A misspelled Update name creates another entry. To require an existing entry, check its getter first. The API has no conflict count. Verify the stored result when it matters.

### Add multiple definitions

| Call | Returns | Source must return |
| --- | --- | --- |
| `RegisterDataTypes(source:Source,skip:boolean?)` | `()` | A map of names to writer tuples. |
| `RegisterAssemblers(source:Source,skip:boolean?)` | `()` | A map of names to assembler functions. |
| `RegisterEmitters(source:Source,skip:boolean?)` | `()` | A map of names to emitter functions. |

The plural calls merge by name. The singular calls wrap the returned value under the supplied name. Passing a whole map to a singular function creates an extra table level and fails validation. Within a registry source, two keys differing only in case are rejected. A skipped declaration may still execute while the registry map is being built.

### Remove entries

| Call | Returns | Effect on dependents |
| --- | --- | --- |
| `DeleteCode(name:string)` | `boolean` | Removes saved text, compiled data, its list row and any tracked live edit script for that entry. |
| `DeleteLayout(name:string)` | `boolean` | Removes the registered field buffers and clears the active layout editor if selected. |
| `DeleteDataType(name:string)` | `boolean` | Removes the writer and hints. Layouts still contain the old type string. |
| `DeleteAssembler(name:string)` | `boolean` | Clears the selected assembler key to `""` if it was active. |
| `DeleteEmitter(name:string)` | `boolean` | Clears the selected emitter key to `""` if it was active. |

Each returns true for an entry removed and false for an absent name. Deleting a declaration records its name for replay, even for a built-in. Registering an accepted entry clears its deletion marker under the canonical key. After deleting a selected entry, choose a replacement before relying on defaults.

### Read or replace an editable source section

| Call | Returns | Behavior |
| --- | --- | --- |
| `GetSource(section:Section)` | `string` | Returns the entire section's stored Luau, including any generated merge or deletion wrappers. |
| `SetSource(section:Section,input:Source)` | `()` | Compiles a replacement section and replaces managed definitions. |
| `UpdateSource(section:Section,input:Source)` | `()` | Same function as SetSource. |

Exact section keys are `"DataTypes"`, `"Assemblers"`, `"Emitters"` and `"ByteConsumption"`. The first three expect a named map like their plural registration calls. ByteConsumption expects one UI callback. There is no per-entry source getter for an individual writer, assembler or emitter.

Replacement removes earlier managed entries omitted from the new map. Eligible overridden built-ins can return to their original definition. Explicitly deleted built-ins stay deleted until reintroduced. A still-available selection is preserved. Use singular Update for a one-name correction. Source compilation precedes the section check in SetSource, so validate the section name before supplying code.

### Transfer and save

| Call | Returns | Behavior |
| --- | --- | --- |
| `Load(input:Source\|Package,skipConflicts:boolean?)` | `()` | Merges supplied sections, selections and deletions as described [below](#packages-and-persistence). |
| `Merge(input:Source\|Package,skipConflicts:boolean?)` | `()` | Exact alias of Load. |
| `Export()` | `Package` | Builds a package table containing saved code, decoded layouts, declaration sources, selections, deletions and UI metadata. |
| `ExportJSON()` | `string` | JSON-encodes that table. |
| `Save()` | `()` | Writes the current plugin settings. It takes no filename or package argument. |

## Code and layouts

### Choose an input path

| Information you have | Correct path |
| --- | --- |
| A table of records in memory | Pass it directly to Compile. |
| Luau text returning a table | RegisterCode, then Compile by the registered name. |
| An open source container with pending editor changes | RegisterCode with the instance. PrePack reads its editor text. |
| A declaration array such as `{{Key="HP",DataType="U16"}}` | RegisterLayout, then Compile with the name. |
| A decoded GetLayout result that you want to alter | Edit the copy, then UpdateLayout. Use another name for a new version. |
| An array of encoded field buffers | Pass those buffers to Compile directly. See [Raw layouts](#raw-layouts). |
| A whole package as a table, JSON string or Luau module | Load or Merge. |
| A function already in memory | Call it directly for a test. Registration expects source that reconstructs it on reload. |

### Register saved code and a layout together

Code Save source is a module body that returns data. A dense sequence gives reproducible record order. The API checks that the result is a table. It does not check every row against the layout.

```lua
local api=_G.PrePack
local name="PP_Guide_Items_v1"
assert(api.GetCode(name)==nil and api.GetLayout(name)==nil)
api.Load({
    Code={[name]=[[
        return {
            {Id=513,Name="A"},
            {Id=2,Name="BC"}
        }
    ]]},
    BinaryLayout={[name]={
        {Key="Id",DataType="U16"},
        {Key="Name",DataType="U8 String"}
    }}
})
local data,used=api.Compile(name,name,"Integrated")
assert(used==9)
assert(buffer.readstring(data,0,used)==string.char(1,2,1,65,2,0,2,66,67))
local fields=api.GetLayout(name)
assert(fields and fields[1].DefaultValue=="")
fields[1].DefaultValue="5"
assert(api.GetLayout(name)[1].DefaultValue=="")
api.UpdateLayout(name,fields)
local other,n=api.Compile({{Name="Z"}},name,"Integrated")
assert(n==4 and buffer.readu16(other,0)==5)
api.DeleteCode(name)
api.DeleteLayout(name)
```

The two registries permit the same name. The assembler reads the first row as `01 02 | 01 41` and the second as `02 00 | 02 42 43`. The second row begins at byte 4. Even with the same field definitions these rows occupy different lengths.

A reader for this format advances past the prefix and the exact number of bytes it announces. This example uses the payload from the code above.

```lua
local function readItem(data:buffer,pos:number):(number,string,number)
    local id=buffer.readu16(data,pos)
    local count=buffer.readu8(data,pos+2)
    return id,buffer.readstring(data,pos+3,count),pos+3+count
end

local data=buffer.fromstring(string.char(1,2,1,65,2,0,2,66,67))
local first,a,nextPos=readItem(data,0)
local second,b,finish=readItem(data,nextPos)
assert(first==513 and a=="A" and nextPos==4)
assert(second==2 and b=="BC" and finish==buffer.len(data))
```

For random access into variable-size records, generate an offset index during the build. For a fixed stride with millions of records, arithmetic indexing avoids a second index. Choose the representation that matches the actual reader.

### Source, cached rows and snapshots

A Source string is written into a temporary ModuleScript and required. A source container supplies the current editor text. PrePack destroys the temporary module after the require attempt. Treat top-level code as executable in Studio. Keep declaration modules self-contained and deterministic. A merge or restart can run their top-level code again.

GetCode returns the saved string. GetCodeData exposes the table returned by that source. Compile by name reuses that table. This matters when generating a variant.

```lua
local function withFirstLevel(rows,level)
    local copy=table.clone(rows)
    copy[1]=table.clone(rows[1])
    copy[1].Level=level
    return copy
end

local original={{Level=2}}
local variant=withFirstLevel(original,7)
assert(original[1].Level==2 and variant[1].Level==7)
```

Clone only the parts you edit. A top-level clone alone shares all inner rows. To persist a change, update the code source. A mutation of a borrowed table can disappear when the plugin rebuilds that source.

### Layout rules

- Use a dense array of fields in write order. At most 255 fields fit in a saved layout.
- Entry names, field keys and data type names each occupy 1–255 **bytes**. Use `#name` to measure encoded bytes.
- DefaultValue is a string up to 255 bytes. Omission decodes as `""`. A numeric fallback of zero is written as `DefaultValue="0"`.
- Registration checks structure and lengths. It does not resolve the writer, reject repeated field keys or prove the row values fit. Repeated keys intentionally read the same record key more than once.
- Dense rows and fields make the numeric sequence predictable. A dictionary keyed by external IDs gives no stable row-order contract. Choose a deterministic order when generating rows.

## Binary formats

The following behavior belongs to [the stock field callbacks](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L1074-L1207) and [Integrated](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L4356-L4404). Replacing either can change the output without changing a layout's name.

| Exact DataType | Writer | Bytes | Missing value |
| --- | --- | ---: | --- |
| `U8` | `buffer.writeu8` | 1 | Numeric default or 0 |
| `I8` | `buffer.writei8` | 1 | Numeric default or 0 |
| `U16` | `buffer.writeu16` | 2 | Numeric default or 0 |
| `I16` | `buffer.writei16` | 2 | Numeric default or 0 |
| `U32` | `buffer.writeu32` | 4 | Numeric default or 0 |
| `I32` | `buffer.writei32` | 4 | Numeric default or 0 |
| `F32` | `buffer.writef32` | 4 | Numeric default or 0 |
| `F64` | `buffer.writef64` | 8 | Numeric default or 0 |
| `U8 String` | U8 byte count, then raw bytes | 1 + up to 255 | Default or empty |
| `U16 String` | U16 byte count, then raw bytes | 2 + up to 65,535 | Default or empty |
| `U32 String` | U32 byte count, then raw bytes | 4 + payload | Default or empty |
| `U8 BitPack` | Groups of up to 8 consecutive flags | 1 per group | Nonempty default is true |
| `U16 BitPack` | Groups of up to 16 consecutive flags | 2 per group | Nonempty default is true |
| `U32 BitPack` | Groups of up to 32 consecutive flags | 4 per group | Nonempty default is true |

**Numbers.** Multi-byte values use Luau buffer byte order, least significant byte first. For example, U16 513 is `01 02`. Use unsigned types for nonnegative integers and signed types for negative values. Integrated passes numbers to buffer writes without range checks. Choose a width that covers the source domain. For numeric defaults the callback uses `data or tonumber(default) or 0`. An explicit numeric zero remains zero.

**Strings.** A length counts bytes. The writer converts the selected value with tostring and clamps the byte count to the prefix's maximum. A U8 String containing 256 ASCII bytes stores 255. A cutoff can split a UTF-8 sequence. No terminator is appended. Larger prefixes remain subject to available buffer capacity.

**Flags.** Supply booleans. When a value is nil even `DefaultValue="false"` and `DefaultValue="0"` mean **true** because each is nonempty. Use `""` for false. An explicit false stays false. A new run starts at bit zero. Consecutive flags of exactly the same type share a word, least significant bit first. A different type, another row or a full word starts a new group.

### Test a bit boundary

```lua
local api=_G.PrePack
local name="PP_Guide_Flags_v1"
assert(api.GetLayout(name)==nil)
local fields={}
for i=1,9 do
    fields[i]={Key="F"..i,DataType="U8 BitPack"}
end
fields[10]={Key="Tag",DataType="U8"}
fields[11]={Key="Last",DataType="U8 BitPack",DefaultValue="0"}
api.RegisterLayout(name,fields)
local data,used=api.Compile({
    {F1=true,F8=true,F9=true,Tag=42},
    {F2=true,Tag=3,Last=false}
},name,"Integrated")
assert(used==8)
assert(buffer.readstring(data,0,used)==string.char(129,1,42,1,2,0,3,0))
api.DeleteLayout(name)
```

| Offset within row | Stored value in row 1 | Reason |
| ---: | ---: | --- |
| 0 | 129 | F1 and F8 set bits 0 and 7. |
| 1 | 1 | F9 starts a second byte. |
| 2 | 42 | Tag breaks the run. |
| 3 | 1 | Last starts a new run and inherits a nonempty default. |

For one-based flag number `j` in a U8 run, read byte `base+(j-1)//8` and test `bit32.extract(word,(j-1)%8)==1`. A U16 run uses `base+2*((j-1)//16)` with readu16 and modulo 16. U32 uses four bytes and modulo 32. A U32 run of just two flags still consumes four bytes.

### Integrated execution order

1. Allocate a working buffer and start the used length at zero. Iterate rows in input order.
2. Reset the previous type and repeat index for each row. Decode the field descriptor. Read the exact record key.
3. Set repeat to zero after a type change. Otherwise increment it. The writer receives the entire run index, so bit writers take their own modulo.
4. Resolve the exact writer key. A missing type warns and returns an empty buffer. The following field moves left. For a fixed reader this corrupts subsequent offsets. Verify the registry before compiling unfamiliar layouts.
5. Call the writer. It can modify prior bytes, then return a buffer of bytes to append. Integrated copies the entire returned buffer, growing its working allocation as necessary. It advances by the returned buffer's length.
6. Return the backing buffer and the number of bytes written. There is no stock row delimiter, alignment padding, schema version or automatic count.

### Pick an emitter

| Built-in | Output |
| --- | --- |
| `Hex` | One Luau hexadecimal escape per byte inside a buffer construction snippet. Useful for reviewing exact bytes. |
| `UTF-8` | Keeps readable valid characters, escapes quotes, backslashes and control bytes, and breaks source lines after encoded newlines using Luau's whitespace escape. |
| `UTF-8_OneLine` | Keeps escaped newline bytes inside the string without the extra source line break. The snippet around the literal still spans lines. |

All three stock emitters construct a local variable named `buff`. The output is text. To get a plain hexadecimal string such as `09030701`, use the [custom emitter](#custom-emitter) below. To transfer the raw bytes, consume the first `used` bytes directly.

## Raw layouts

PrePack uses three representations. Confusing them is the easiest way to generate a broken build.

| Representation | Produced by | Consumed by |
| --- | --- | --- |
| `{{Key="HP",DataType="U16"}}` | Human, GetLayout, Export().BinaryLayout[name] | RegisterLayout, UpdateLayout, Load under BinaryLayout |
| `{buffer,...}` where each buffer describes a field | Internal layout encoder or the helper below | Compile's second argument, assemblers, ByteConsumption |
| A single buffer plus used byte count | Compile | Emit or a matching reader |

### Descriptor offsets

For byte lengths `a=#Key`, `t=#DataType`, `d=#DefaultValue`, the descriptor has `2+a+t+d` bytes. The default consumes the rest of that buffer. There is no extra default-length byte **inside this descriptor**.

| Byte offset | Width | Meaning |
| ---: | ---: | --- |
| 0 | 1 | Key byte count a |
| 1 | a | Key bytes |
| 1+a | 1 | Data type byte count t |
| 2+a | t | Data type name bytes |
| 2+a+t | d | Default text bytes |

For `{Key="HP",DataType="U16",DefaultValue="7"}` the metadata is `02 48 50 03 55 31 36 37`. A missing HP field in a row encodes as just `07 00`. The length-prefixed metadata never enters the stock record payload.

### Compile an anonymous layout

This standalone example avoids registration, deletion and selection changes. Use this approach when generating a one-off fixture. For recurring builds, encode the fields once outside the repeated compile path or use a saved layout name.

```lua
local api=_G.PrePack
local function field(key:string,kind:string,default:string?):buffer
    local value=default or ""
    local a,t=#key,#kind
    assert(a>=1 and a<=255 and t>=1 and t<=255 and #value<=255)
    local b=buffer.create(2+a+t+#value)
    buffer.writeu8(b,0,a)
    buffer.writestring(b,1,key)
    buffer.writeu8(b,1+a,t)
    buffer.writestring(b,2+a,kind)
    buffer.writestring(b,2+a+t,value)
    return b
end

local layout={field("HP","U16","7"),field("Id","U8")}
local data,used=api.Compile({{Id=4},{HP=513,Id=5}},layout,"Integrated")
assert(used==6)
assert(buffer.readstring(data,0,used)==string.char(7,0,4,1,2,5))
```

Compile forwards a raw layout as supplied. Passing `api.GetLayout(name)` directly gives the assembler tables where buffer.readu8 expects a buffer. Use `api.Compile(rows,name,"Integrated")` for a registered layout.

## Extension contracts

Each registered source must reconstruct its result on its own. Locals from a Command Bar session do not automatically become upvalues of a newly required module. Put helper constants inside the source, preferably outside the returned hot function. Submitting an existing function object to RegisterEmitter is a type error.

| What varies | Choose | Example |
| --- | --- | --- |
| One field's encoding | Data type | Store a normalized amount in one byte. |
| Record order, a file header, an offsets table or cross-field logic | Assembler | Prefix the row count and delegate the body. |
| Text produced from finished bytes | Emitter | Generate a test fixture or a Luau module. |
| The editor's per-field consumption display | ByteConsumption | Show which packed flags share a word. |

### Custom data type

A singular declaration returns **one table**. Positions 2 and 3 supply the editor hints. Hints are converted to strings and default to `"?"`. A hint of `"2"` does not allocate two bytes. Only the returned buffer controls how far Integrated advances.

| Writer argument | What Integrated passes |
| --- | --- |
| 1. data | The field's raw value, possibly nil. |
| 2. default | The stored default string, often empty. |
| 3. buff | The current destination buffer. Keep its lifetime limited to this invocation. Growth can replace it. |
| 4. pos | Absolute byte offset where the next returned bytes will be appended. |
| 5. rep | Count of immediately preceding fields in this run of identical type, starting at 0. |
| 6. old | Previous field's exact data type name, nil at the start of a row. |

Return a buffer. Its entire capacity is appended. For a simple field return an exact-size buffer. To set a bit in an existing word, modify the previously written word and return a zero-length buffer. Returning the destination would append its entire contents again.

The following encoding maps 0 to 0, 0.5 to 128 and 1 to 255. The game reads it with `buffer.readu8(data,pos)/255`. Quantization loses precision. Use this only when that loss is acceptable.

```lua
local api=_G.PrePack
local kind="PP_Guide_UNorm8"
local layout="PP_Guide_Opacity_v1"
assert(api.GetDataType(kind)==nil and api.GetLayout(layout)==nil)
api.RegisterDataType(kind,[[
    return {
        function(value,default)
            local x=value or tonumber(default) or 0
            local b=buffer.create(1)
            buffer.writeu8(b,0,math.round(math.clamp(x,0,1)*255))
            return b
        end,
        "1",
        "[U8 / 255]"
    }
]])
local writer,bytes,hint=api.GetDataType(kind)
assert(writer and bytes=="1" and hint=="[U8 / 255]")
api.RegisterLayout(layout,{{Key="Alpha",DataType=kind,DefaultValue="0.5"}})
local data,used=api.Compile({{Alpha=0},{},{Alpha=1}},layout,"Integrated")
assert(used==3 and buffer.readstring(data,0,used)==string.char(0,128,255))
api.DeleteLayout(layout)
api.DeleteDataType(kind)
```

### Custom assembler

An assembler owns the output format. It receives the raw record table, the encoded layout and a map of field functions. It may delegate to another assembler or bypass fields entirely. If you call writers yourself, supply the position, repeat index and destination when your layout permits packed fields. The writer registry is shared with the plugin. Treat it as read-only.

This assembler prepends a U16 row count. Its source is self-contained and looks up Integrated when called. The explicit name avoids dispatching back to the selected assembler recursively. The two-byte prefix bounds the example to 65,535 rows.

```lua
local api=_G.PrePack
local asm="PP_Guide_Count16"
local layout="PP_Guide_CountBody"
assert(api.GetAssembler(asm)==nil and api.GetLayout(layout)==nil)
api.RegisterAssembler(asm,[[
    return function(rows,fields,writers)
        assert(#rows<=65535)
        local integrated=_G.PrePack.GetAssembler("Integrated")
        local body,used=integrated(rows,fields,writers)
        local result=buffer.create(2+used)
        buffer.writeu16(result,0,#rows)
        buffer.copy(result,2,body,0,used)
        return result,2+used
    end
]])
api.RegisterLayout(layout,{{Key="Id",DataType="U8"}})
local data,used=api.Compile({{Id=11},{Id=12}},layout,asm)
assert(used==4 and buffer.readstring(data,0,used)==string.char(2,0,11,12))
api.DeleteLayout(layout)
api.DeleteAssembler(asm)
```

This teaching example copies the body once. A dedicated assembler can reserve the first two bytes before writing if that copy matters. For a one-byte body, record i now starts at `2+(i-1)`. Changing the reader's starting offset is part of the format change.

### Custom emitter

An emitter sees bytes and their valid length. It receives neither rows nor field names. This one produces lowercase hexadecimal text for comparing builds.

```lua
local api=_G.PrePack
local name="PP_Guide_HexText"
assert(api.GetEmitter(name)==nil)
api.RegisterEmitter(name,[[
    return function(data,length)
        local parts=table.create(length)
        for i=0,length-1 do
            parts[i+1]=string.format("%02x",buffer.readu8(data,i))
        end
        return table.concat(parts)
    end
]])
local data=buffer.fromstring(string.char(0,15,255,99))
assert(api.Emit(data,3,name)=="000fff")
assert(api.Emit(data,0,name)=="")
api.DeleteEmitter(name)
```

Byte 99 is outside the requested range and disappears from the text. This is a useful test for any emitter that might accidentally iterate to buffer.len.

### Register a map in one operation

A bulk source returns one map. Define shared constants at the top of that source. A source returning `{A=fn,B=fn}` belongs in RegisterEmitters or RegisterAssemblers depending on the function signature. A data type map instead uses `{A={writer,"1","[U8]"}}`.

```lua
local api=_G.PrePack
assert(api.GetEmitter("PP_Guide_Length")==nil)
assert(api.GetEmitter("PP_Guide_Raw")==nil)
api.RegisterEmitters([[
    return {
        PP_Guide_Length=function(_,used) return tostring(used) end,
        PP_Guide_Raw=function(data,used) return buffer.readstring(data,0,used) end
    }
]])
local data=buffer.fromstring("abc")
assert(api.Emit(data,2,"PP_Guide_Length")=="2")
assert(api.Emit(data,2,"PP_Guide_Raw")=="ab")
api.DeleteEmitter("PP_Guide_Length")
api.DeleteEmitter("PP_Guide_Raw")
```

Deleting each custom extension removes its live name but leaves deletion records and generated source wrappers. For a completely read-only test, use the anonymous layout example and avoid all Register, Update, Delete and Set calls.

### ByteConsumption

This one section describes what the layout editor displays when fields change order. Its function receives the field buffers and matching TextLabels. It returns no values. A callback can update a label's Text. It has no access to actual record values through these arguments. A variable-length string therefore needs a formula or hint.

```lua
local source=[[
    return function(layout,labels)
        for i,field in layout do
            local p=1+buffer.readu8(field,0)
            local kind=buffer.readstring(field,p+1,buffer.readu8(field,p))
            if kind=="PP_Guide_UNorm8" then
                labels[i].Text="1"
            end
        end
    end
]]
assert(type(source)=="string")
```

This is an illustration of the callback body only. Calling `api.SetSource("ByteConsumption",source)` replaces the **whole** handler. Keep the existing bit-pack logic when extending it. For a constant-size field, the byte hint at tuple index 2 is normally sufficient. Look at [the stock UI callback](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L3029-L3057) before replacing it.

## Packages and persistence

### Source sections and package keys

The same feature uses different names in different calls. Use this mapping when generating a package. The section names and package keys are case-sensitive.

| Section used by GetSource / SetSource | Key in Load / Export | Return value of its source |
| --- | --- | --- |
| `DataTypes` | `DataTypesSource` | `{[name]={writer,byteHint,layoutHint}}` |
| `Assemblers` | `AssemblersSource` | `{[name]=assembler}` |
| `Emitters` | `Emitters` | `{[name]=emitter}` |
| `ByteConsumption` | `ByteConsumption_Source` | One label-update function |

For example, `api.GetSource("Emitters")` reads all editable emitter source. `api.GetEmitter("Hex")` gets the live Hex function. A partial package uses `Emitters`, **without** a Source suffix. A misspelled key such as `EmittersSource` is ignored.

### Package shape

All top-level fields below are optional on input. The following type describes useful inputs to Load. Export returns source strings even if Load received a source container. Empty JSON maps can be represented as empty arrays by an encoder. Prefer omitting unused sections from a hand-written package.

```lua
type PackageSource=string|LuaSourceContainer
type PackageField={Key:string,DataType:string,DefaultValue:string?}
type Deletions={
    DataTypes:{[string]:boolean}?,
    Assemblers:{[string]:boolean}?,
    Emitters:{[string]:boolean}?
}
type PrePackInput={
    Code:{[string]:PackageSource}?,
    BinaryLayout:{[string]:{PackageField}}?,
    DataTypesSource:PackageSource?,
    AssemblersSource:PackageSource?,
    Emitters:PackageSource?,
    ByteConsumption_Source:PackageSource?,
    Assembler_Key:string?,
    Emitter_Key:string?,
    Deleted:Deletions?
}
```

| Field | Load behavior |
| --- | --- |
| `Code` | Name to executable row source. A registered code conflict is skipped before evaluating that particular source when skip is enabled. |
| `BinaryLayout` | Name to field declarations. Fields are encoded during import. |
| `DataTypesSource`, `AssemblersSource`, `Emitters` | Each supplied module runs to produce a registry map. Entries merge by name. |
| `ByteConsumption_Source` | Replaces the callback if supplied, even with skip enabled. |
| `Assembler_Key`, `Emitter_Key` | Assigned directly when supplied, including an empty string. This path bypasses the Set functions' validation. |
| `Deleted` | Processed last. Each present name key is a deletion, even if its associated value is false. Omit a name to leave it alone. |
| UI metadata | Export includes slider, autosave, sound and icon preferences. The API Load implementation ignores those keys. |

The exact UI metadata keys in this snapshot are `Slider`, `AutoSaveDelay`, `AUTOSAVE`, `SoundVolume`, `VolumeEnabled`, `Icons`. AutoSaveDelay stores the delay minus one. Use [the export and load implementation](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L10135-L10204) to check later revisions.

### How input is interpreted

1. A table is consumed directly as the package.
2. A source container is read from the editor and evaluated as Luau returning the package.
3. A string is tried as JSON. When decoding fails, PrePack treats the string as executable module source. Valid JSON representing a scalar fails the table check.
4. Code, registry modules and the byte consumption function inside the package can execute even when the envelope was valid JSON. Review those sources before import. To inspect unknown JSON without invoking PrePack, use HttpService:JSONDecode on its own and review the decoded fields.

Package execution can yield while Studio updates and requires a temporary module. Calls return no success flag. Wrap an expected failure in pcall when reporting it to a tool. A successful pcall only establishes that the call finished. A skipped entry also finishes successfully.

### What skipConflicts actually does

| Incoming item already exists | Omitted / true | false |
| --- | --- | --- |
| Code or layout | Keep existing | Replace matching entry |
| Data type, assembler or emitter | Keep existing function | Replace matching function |
| Key absent from destination | Add | Add |
| Selection keys and ByteConsumption source | Apply supplied values | Apply supplied values |
| Deleted names | Delete last | Delete last |
| Unmentioned entries | Keep | Keep |

Load and Merge share the same implementation. Even `Load(package,false)` leaves unrelated entries in place. A stored deletion can remove something just imported. When installing an additive library, construct a package containing exactly the intended declarations. Omit Deleted, selection keys and ByteConsumption unless those changes are deliberate.

### Test a merge without touching global selection

```lua
local api=_G.PrePack
local name="PP_Guide_Merge_v1"
assert(api.GetCode(name)==nil)
api.RegisterCode(name,"return {{Id=1}}")
local patch={Code={[name]="return {{Id=2}}"}}
api.Merge(patch)
assert(api.GetCodeData(name)[1].Id==1)
api.Load(patch,false)
assert(api.GetCodeData(name)[1].Id==2)
api.UpdateCode(name,"return {{Id=3}}")
assert(api.GetCodeData(name)[1].Id==3)
assert(api.DeleteCode(name))
assert(api.GetCode(name)==nil and not api.DeleteCode(name))
```

### Share a single data set

This helper builds a small portable package from a saved code name and a saved layout. It leaves the consumer's selection and other declarations intact. It assumes the recipient already has the required writers.

```lua
local function makeSubset(api,codeName,layoutName)
    local source=assert(api.GetCode(codeName),"Missing code")
    local fields=assert(api.GetLayout(layoutName),"Missing layout")
    for _,field in fields do
        assert(api.GetDataType(field.DataType),"Missing writer: "..field.DataType)
    end
    return {
        Code={[codeName]=source},
        BinaryLayout={[layoutName]=fields}
    }
end
```

To transfer the result, encode it with `game:GetService("HttpService"):JSONEncode(package)`. The recipient calls `api.Merge(json,true)`. For an exact-case check, compare each DataType to the original strings in ListDataTypes. If the recipient requires a custom declaration, include its reviewed named source map under the correct package key. Exporting the entire editable section may also ship unrelated definitions.

### Save, replay and deletion

Export returns a table with cloned code strings, freshly decoded layouts, stored section sources, selections and copies of the deletion maps. It omits compiled row objects, function closures and final payloads. ExportJSON encodes the package. Neither call writes a file or saves the plugin.

Save serializes the current library into the plugin's own settings. In this revision the primary setting contains a compressed Base64-encoded binary save. A companion setting stores API version and deleted declarations. Scheduled autosave and plugin unload also use the save path. A successful Register or Load affects live state immediately. Call Save when the user wants it persisted immediately.

On startup saved declaration sources can be evaluated again after stock registries are created. Deleted names are replayed after registration. Keep generated declarations free of top-level side effects. Individual updates can wrap prior section source and filter accepted names. Deletion can add a filtering wrapper. GetSource may contain several generations of wrappers even if only one entry is visible. For repeatable library builds, prefer a single coherent bulk source over a loop that rewrites the same declaration on every startup.

**An exported package is a merge input, not an exact rollback.** Loading an earlier snapshot can leave later additions behind. Review its deletion maps and compare inventories before and after. A full replacement of a section can remove unrelated custom entries. Use named patches for small changes.

### Error boundaries

Load stages row code, packed fields, declaration maps and the UI callback before committing ordinary entries. It then commits code and layouts, merges registry entries, assigns the UI callback and selection keys, and processes Deleted. The staging step catches many mistakes early. Top-level module side effects, late malformed deletion data and callback errors do not have a general rollback mechanism.

```lua
local api=_G.PrePack
local name="PP_Guide_Invalid_v1"
assert(api.GetLayout(name)==nil)
local ok,problem=pcall(api.RegisterLayout,name,{
    {Key="Level",DataType="U8",DefaultValue=42}
})
assert(not ok and api.GetLayout(name)==nil)
print(problem)
```

Check predictable input errors at the authoring boundary. You can keep a generated fixed-offset reader straight-line when its payload has already been verified.

## Troubleshooting

| Symptom | Likely cause | Check or fix |
| --- | --- | --- |
| Attempt to index nil at the first API call | Plugin has not published the API in this execution context, or it was unloaded. | Rerun the inspection example in the active Studio session. Reacquire the global. |
| The plugin receives a table instead of a name | A colon call inserted self. | Use `api.GetCode(name)`. |
| Code not found | Compile was given source text, a nonexistent name or an entry with no compiled data. | Compare ListCodes, GetCode and GetCodeData. Build directly from rows to isolate the code cache. |
| Expected buffer, got table | Field declarations went straight to Integrated. | Pass the saved name or encoded field buffers. |
| Type exists in GetDataType but my record shrank | The layout has a case mismatch, or the active assembler has different logic. | Check actual field spelling against ListDataTypes and verify the selected assembler. |
| First record reads correctly, second does not | Wrong stride, variable-length string, bit run or custom header. | Verify exactly where the first row ends. Compare that cursor to the next row's expected offset. |
| All missing flags are true | The default text contains a nonempty string. | Store an empty default for false. Check the field casing against the raw row. |
| Output contains thousands of zeros | Working capacity was passed to Emit. | Preserve Compile's second result. |
| Hex output is Luau instead of plain hex | Stock Hex generates a buffer initialization snippet. | Use a custom emitter for text-only hex. |
| Import appears successful but my old code remained | Default skip preserved an existing name. | Compare GetCode against expected source before choosing UpdateCode. |
| Skipping conflicts changed my selection | Imported selection keys apply separately. | Build a package omitting the selection keys. |
| Custom writer has nil position or repetition | Called a packed writer manually with only two arguments. | Use Integrated or provide the full six-argument contract. |
| A saved extension works until reload | Source depends on external session state or the declaration is recorded as deleted. | Check GetSource, Export().Deleted and the saved source's return shape. |
| JSON import runs code | JSON stores declaration and row source text. | Decode and inspect the package independently before calling Load. |
| An API call succeeded but an editor still shows old data | Updates can mutate the registries without recreating an already open editor. | Verify via GetCode, GetLayout or Compile, then refresh the editor. Check unsaved edits before saving it over the new entry. |

### Read-only preflight for a named layout

This check compares the exact type names Integrated will use. Run it when adopting an unfamiliar layout. Keep it outside the per-record loop.

```lua
local function missingTypes(api,name)
    local fields=assert(api.GetLayout(name),"Layout not found")
    local names={}
    for _,kind in api.ListDataTypes() do names[kind]=true end
    local missing={}
    for i,field in fields do
        if not names[field.DataType] then
            table.insert(missing,string.format("%d %s -> %s",i,field.Key,field.DataType))
        end
    end
    return missing
end
```

### Verify a build before handing it off

Start with a fixture small enough to compute by hand. Compare its exact bytes. Run the actual reader on it. Check the last consumed offset against the number that Compile returned. Finally, execute the generated module in an appropriate test context and compare the reconstructed bytes to that same fixture.

For example, these checks exercise all three stock emitters without writing scripts or executing their output. Each name is passed explicitly.

```lua
local api=_G.PrePack
local data=buffer.fromstring(string.char(65,10,0,255,88))
for _,name in {"Hex","UTF-8","UTF-8_OneLine"} do
    local snippet=api.Emit(data,4,name)
    assert(string.find(snippet,"buffer.create(4)",1,true))
    assert(string.find(snippet,"\\xFF",1,true))
end
```

The last X byte is intentionally outside the four-byte payload. A stronger integration test runs each snippet with an appended return and compares the output with `41 0A 00 FF`. Include a zero-length fixture, ASCII quotes and backslashes, valid multibyte text and malformed UTF-8 when changing an emitter.

## Source map

These links point to the revision used for this guide. When the working copy changes, check the current source by symbol.

| Topic | Primary source |
| --- | --- |
| Fresh code and layout examples, initial source strings | [Default library](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L629-L890) |
| Numeric, packed and string callbacks | [Writers and hints](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L1068-L1264) |
| Binary to Luau text | [Built-in emitters](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L4198-L4352) |
| Record traversal, repeat count, byte append | [Integrated assembler](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L4356-L4409) |
| Settings writes | [SavePluginData](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L9838-L9992) |
| Names, temporary source compilation, aliases and deletions | [Registry internals](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L9996-L10108) |
| Field encoding, declaration decoding, imports and exports | [Layout and package functions](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L10109-L10204) |
| Source replacement and entry removal | [Mutations](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L10205-L10250) |
| All 42 exposed functions and plugin lifecycle | [Public API and unload](https://github.com/YarikSuperpro/PrePack/blob/49007b5785bcf62a21bf280c8e4e38fff0eec842/PrePack.luau#L10251-L10326) |
