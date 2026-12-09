<p align="center"><img src="docs/poster.png" alt="QM_BaseType" width="100%"></p>

# QM_BaseType

Base types for Delphi: **primitive types, pointer types and packed pixel records**, in one small unit
(`QM_BaseType.pas`). It has no dependencies besides the Delphi RTL (`System.SysUtils`, `System.Classes`).

* Fixed-size primitive types with one naming scheme (`QM_UINT8` ... `QM_FLT64`, `QM_RESULT`, `QM_LBOOL`, ...).
* A pointer type for every type (`PQM_UINT8`, `PQM_RGBA_I16`, ...).
* **40 pixel records**: `GRAY`, `GRAYA`, `RGB` and `RGBA` for **10 sample types** (8 / 16 / 32 / 64-bit signed and unsigned
  integers, 32 / 64-bit floats). Each one is a `packed` variant record with several views of the same memory.
* Small constants and helpers for results and booleans.

---

## Contents

- [Primitive types](#primitive-types)
- [Pixel records](#pixel-records)
- [Constants](#constants)
- [Helper functions](#helper-functions)
- [Example](#example)
- [Installation](#installation)
- [License](#license)

---

## Primitive types

| Type | Delphi type | |
|---|---|---|
| `QM_UINT8` / `QM_UINT16` / `QM_UINT32` / `QM_UINT64` | `UInt8` ... `UInt64` | unsigned integers |
| `QM_SINT8` / `QM_SINT16` / `QM_SINT32` / `QM_SINT64` | `Int8` ... `Int64` | signed integers |
| `QM_ULONG` / `QM_SLONG` | `QM_UINT32` / `QM_SINT32` | |
| `QM_FLT32` / `QM_FLT64` | `Single` / `Double` | also `QM_FLOAT`, `QM_DOUBL`, `QM_SNGFL`, `QM_DBLFL` |
| `QM_ACHAR` / `QM_WCHAR` | `AnsiChar` / `WideChar` | also `QM_CHAR8` / `QM_CHAR16` / `QM_CHAR32` |
| `QM_SIZET` | `NativeInt` | **signed** |
| `QM_SIPTR` / `QM_UIPTR` | `NativeInt` / `NativeUInt` | pointer-sized integers |
| `QM_RESULT` | `QM_SLONG` | `>= 0` success, `< 0` error |
| `QM_LBOOL` | `QM_ULONG` | 32-bit boolean |
| `QM_BOOL8` / `QM_BOOL16` / `QM_BOOL32` / `QM_BOOL64` | unsigned integers | also `QM_CBOOL`, `QM_SBOOL`, `QM_LLBOL`, `QM_QBOOL` |
| `QM_HANDLE32` / `QM_HANDLE64` / `QM_HANDLE` | `QM_UINT32` / `QM_UINT64` / `QM_HANDLE32` | |
| `QM_STATICPTR32` / `QM_STATICPTR64` / `QM_STATICPTR` | `QM_SINT32` / `QM_SINT64` / `QM_STATICPTR64` | |
| `QM_SCHAR`, `QM_UCHAR`, `QM_SSHRT`, `QM_USHRT`, `QM_SLL64`, `QM_ULL64`, `QM_SLLNG`, `QM_ULLNG`, `QM_SIZE_T` | aliases of the types above | |

Every type has a pointer type with a `P` prefix (`PQM_UINT8`, `PQM_FLT64`, `PQM_RESULT`, ...). `PQM_VOID` is `Pointer`
and `PPQM_VOID` is `^Pointer`.

---

## Pixel records

The pixel records are `packed` variant records: the same bytes can be read as coordinates, as colors, as the
next smaller record, or as an array.

| Record | Underlying record | Views |
|---|---|---|
| `QM_GRAY_xx`  | `QM_VEC1D_xx` | `x` / `____array____` |
| `QM_GRAYA_xx` | `QM_VEC2D_xx` | `x, y` / `x_, a` / `Vec1D` / `____array____` |
| `QM_RGB_xx`   | `QM_VEC3D_xx` | `x, y, z` / `r, g, b` / `Vec2D` / `____array____` |
| `QM_RGBA_xx`  | `QM_VEC4D_xx` | `x, y, z, w` / `r, g, b, a` / `Vec3D` / `____array____` |

`xx` is one of the ten sample types:

| `xx` | Sample | Size | | `xx` | Sample | Size |
|---|---|---:|---|---|---|---:|
| `U8`  | `QM_UINT8`  | 1 byte | | `I8`  | `QM_SINT8`  | 1 byte |
| `U16` | `QM_UINT16` | 2 bytes | | `I16` | `QM_SINT16` | 2 bytes |
| `U32` | `QM_UINT32` | 4 bytes | | `I32` | `QM_SINT32` | 4 bytes |
| `U64` | `QM_UINT64` | 8 bytes | | `I64` | `QM_SINT64` | 8 bytes |
| `F32` | `QM_FLT32`  | 4 bytes | | `F64` | `QM_FLT64`  | 8 bytes |

So there are `QM_GRAY_U8`, `QM_GRAYA_I16`, `QM_RGB_F32`, `QM_RGBA_I64`, ... (40 records), each with its pointer
type (`PQM_RGBA_I64`, ...). A record is as large as its samples: `SizeOf(QM_RGBA_I16) = 8`, `SizeOf(QM_RGB_U8) = 3`.

Delphi identifiers are case-insensitive, so the second view of `QM_GRAYA_xx` calls the gray value `x_` (the first
view's `x` is the same memory).

`QM_COLOR_U8`, `QM_COLOR_U16`, `QM_COLOR_U32`, `QM_COLOR_F32` and `QM_COLOR_F64` are aliases of the matching
`QM_RGBA_xx`, and `QM_COLOR` is `QM_RGBA_F32`.

---

## Constants

| Constant | Value |
|---|---|
| `QM_TRUE`, `QM_FALSE` | `1`, `0` (`QM_LBOOL`) |
| `QM_NULL` | `nil` (`Pointer`) |
| `QM_OK` | `0` (`QM_RESULT`) |
| `QM_TRUE8` ... `QM_TRUE64`, `QM_FALSE8` ... `QM_FALSE64` | boolean constants of the 8 / 16 / 32 / 64-bit boolean types |
| `QM_CTRUE`, `QM_STRUE`, `QM_LTRUE`, `QM_LLTRUE`, `QM_QTRUE` (and `...FALSE`) | boolean constants of `QM_CBOOL`, `QM_SBOOL`, `QM_LBOOL`, `QM_LLBOL`, `QM_QBOOL` |
| `QM_NULLHANDLE32`, `QM_NULLHANDLE64`, `QM_NULLHANDLE` | `0` |

---

## Helper functions

| Function | |
|---|---|
| `QM_SUCCEEDED(R)` | `True` when `R >= 0` |
| `QM_FAILED(R)` | `True` when `R < 0` |
| `QM_ToBool(X)` | `QM_LBOOL` from a `Boolean` or a `QM_ULONG` (any non-zero value is `QM_TRUE`) |
| `QM_BoolIs(X)` | `Boolean` from a `QM_LBOOL` |

---

## Example

```pascal
uses
    QM_BaseType;

var
    Px      : QM_RGBA_U8;
    Gray    : QM_GRAYA_I16;
    Pixels  : array of QM_RGBA_F32;
    P       : PQM_RGBA_F32;
    R       : QM_RESULT;
begin
    { colors and coordinates are two views of the same bytes }
    Px.r := 255;  Px.g := 128;  Px.b := 0;  Px.a := 255;
    Gray.x := -1000;  Gray.a := 32767;

    { a pixel buffer and a typed pointer into it }
    SetLength(Pixels, 640 * 480);
    P := @Pixels[0];
    P^.r := 1.0;

    R := QM_OK;

    if QM_FAILED(R) then
        Exit;

    if QM_BoolIs(QM_ToBool(True)) then
        R := QM_OK;
end;
```

---

## Installation

Add `QM_BaseType.pas` to your project (or put it on the unit search path) and add `QM_BaseType` to your `uses` clause.
The unit uses unit scope names (`System.SysUtils`, `System.Classes`), so Delphi XE2 or newer is required.

---

## License

This project is licensed under the Apache License 2.0.
See the [LICENSE](LICENSE) file for details.

Author: Mohammad Qadiany
