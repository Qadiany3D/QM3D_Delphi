(*************************************************************)
(*                                                           *)
(*           *** BesmeAllaheArrahmaneArraheam ***            *)
(*                                                           *)
(*  QM_BaseType         ( Delphi Library )                   *)
(*  Part of QM3D        ( QM_3DStudio    )                   *)
(*                                                           *)
(*  File    : qm_basetype.h                                  *)
(*  Author  : Mohammad_Qadiany                               *)
(*  Email   : qadianymohammad@gmail.com                      *)
(*  GitHub  : https://github.com/Qadiany3D                   *)
(*                                                           *)
(*                                                           *)
(*  Version :                                                *)
(*                                                           *)
(*      1405_09_06__22_22 ( Firs Version                   ) *)
(*                                                           *)
(*************************************************************)

unit QM_BaseType;

interface

uses
    System.SysUtils,
    System.Classes;

type
    QM_ACHAR        = AnsiChar          ;
    QM_WCHAR        = WideChar          ;
    QM_UINT8        = UInt8             ;
    QM_UINT16       = UInt16            ;
    QM_UINT32       = UInt32            ;
    QM_UINT64       = UInt64            ;
    QM_SINT8        =  Int8             ;
    QM_SINT16       =  Int16            ;
    QM_SINT32       =  Int32            ;
    QM_SINT64       =  Int64            ;
    QM_SLONG        = QM_SINT32         ;
    QM_ULONG        = QM_UINT32         ;
    QM_LBOOL        = QM_ULONG          ;
    QM_SIZET        = NativeInt         ;
    QM_RESULT       = QM_SLONG          ;
    QM_FLT32        = Single            ;
    QM_FLT64        = Double            ;
    QM_FLOAT        = QM_FLT32          ;
    QM_DOUBL        = QM_FLT64          ;


    (* more types of qm_basetype.h *)
    QM_SIPTR        = NativeInt         ;
    QM_UIPTR        = NativeUInt        ;
    QM_BOOL8        = QM_UINT8          ;
    QM_BOOL16       = QM_UINT16         ;
    QM_BOOL32       = QM_UINT32         ;
    QM_BOOL64       = QM_UINT64         ;
    QM_CHAR8        = QM_UINT8          ;
    QM_CHAR16       = QM_UINT16         ;
    QM_CHAR32       = QM_UINT32         ;
    QM_SCHAR        = QM_SINT8          ;
    QM_UCHAR        = QM_UINT8          ;
    QM_SSHRT        = QM_SINT16         ;
    QM_USHRT        = QM_UINT16         ;
    QM_SLL64        = QM_SINT64         ;
    QM_SLLNG        = QM_SINT64         ;
    QM_ULL64        = QM_UINT64         ;
    QM_ULLNG        = QM_UINT64         ;
    QM_SNGFL        = QM_FLT32          ;
    QM_DBLFL        = QM_FLT64          ;
    QM_SIZE_T       = QM_SIZET          ;
    QM_CBOOL        = QM_BOOL8          ;
    QM_SBOOL        = QM_BOOL16         ;
    QM_LLBOL        = QM_BOOL64         ;
    QM_QBOOL        = QM_ULLNG          ;
    QM_HANDLE32     = QM_UINT32         ;
    QM_HANDLE64     = QM_UINT64         ;
    QM_HANDLE       = QM_HANDLE32       ;
    QM_STATICPTR32  = QM_SINT32         ;
    QM_STATICPTR64  = QM_SINT64         ;
    QM_STATICPTR    = QM_STATICPTR64    ;


    PQM_ACHAR   = PAnsiChar;
 (* ^QM_ACHAR   ; *)

    PQM_WCHAR   = PWideChar;
 (* ^QM_WCHAR   ; *)

    PQM_UINT8   =
    ^QM_UINT8   ;

    PQM_UINT16  =
    ^QM_UINT16  ;

    PQM_UINT32  =
    ^QM_UINT32  ;

    PQM_UINT64  =
    ^QM_UINT64  ;

    PQM_SINT8   =
    ^QM_SINT8   ;

    PQM_SINT16  =
    ^QM_SINT16  ;

    PQM_SINT32  =
    ^QM_SINT32  ;

    PQM_SINT64  =
    ^QM_SINT64  ;

    PQM_SLONG   =
    ^QM_SLONG   ;

    PQM_ULONG   =
    ^QM_ULONG   ;

    PQM_LBOOL   =
    ^QM_LBOOL   ;

    PQM_SIZET   =
    ^QM_SIZET   ;

    PQM_RESULT  =
    ^QM_RESULT  ;

    PQM_FLT32   =
    ^QM_FLT32   ;

    PQM_FLT64   =
    ^QM_FLT64   ;

    PQM_FLOAT   =
    ^QM_FLOAT   ;

    PQM_DOUBL   =
    ^QM_DOUBL   ;

    (* pointers of the types above *)
    PQM_SIPTR        =
    ^QM_SIPTR        ;

    PQM_UIPTR        =
    ^QM_UIPTR        ;

    PQM_BOOL8        =
    ^QM_BOOL8        ;

    PQM_BOOL16       =
    ^QM_BOOL16       ;

    PQM_BOOL32       =
    ^QM_BOOL32       ;

    PQM_BOOL64       =
    ^QM_BOOL64       ;

    PQM_CHAR8        =
    ^QM_CHAR8        ;

    PQM_CHAR16       =
    ^QM_CHAR16       ;

    PQM_CHAR32       =
    ^QM_CHAR32       ;

    PQM_SCHAR        =
    ^QM_SCHAR        ;

    PQM_UCHAR        =
    ^QM_UCHAR        ;

    PQM_SSHRT        =
    ^QM_SSHRT        ;

    PQM_USHRT        =
    ^QM_USHRT        ;

    PQM_SLL64        =
    ^QM_SLL64        ;

    PQM_SLLNG        =
    ^QM_SLLNG        ;

    PQM_ULL64        =
    ^QM_ULL64        ;

    PQM_ULLNG        =
    ^QM_ULLNG        ;

    PQM_SNGFL        =
    ^QM_SNGFL        ;

    PQM_DBLFL        =
    ^QM_DBLFL        ;

    PQM_SIZE_T       =
    ^QM_SIZE_T       ;

    PQM_CBOOL        =
    ^QM_CBOOL        ;

    PQM_SBOOL        =
    ^QM_SBOOL        ;

    PQM_LLBOL        =
    ^QM_LLBOL        ;

    PQM_QBOOL        =
    ^QM_QBOOL        ;

    PQM_HANDLE32     =
    ^QM_HANDLE32     ;

    PQM_HANDLE64     =
    ^QM_HANDLE64     ;

    PQM_HANDLE       =
    ^QM_HANDLE       ;

    PQM_STATICPTR32  =
    ^QM_STATICPTR32  ;

    PQM_STATICPTR64  =
    ^QM_STATICPTR64  ;

    PQM_STATICPTR    =
    ^QM_STATICPTR    ;

    PQM_VOID        = Pointer         ;

    PPQM_VOID       =
    ^PQM_VOID        ;

(*===========================================================*)

    QM_VEC1D_U8 = packed record
        case Integer of
            0: ( x                  : QM_UINT8;     );
            1: ( ____array____      :
                     array[0..0] of   QM_UINT8;     );
    end;

    QM_VEC2D_U8 = packed record
        case Integer of
            0: ( x, y               : QM_UINT8;     );
            1: ( x_, a              : QM_UINT8;     );
            2: ( Vec1D              : QM_VEC1D_U8;  );
            3: ( ____array____      :
                     array[0..1] of   QM_UINT8;     );
    end;

    QM_VEC3D_U8 = packed record
        case Integer of
            0: ( x, y, z            : QM_UINT8;     );
            1: ( r, g, b            : QM_UINT8;     );
            2: ( Vec2D              : QM_VEC2D_U8;  );
            3: ( ____array____      :
                     array[0..2] of   QM_UINT8;     );
    end;
    QM_VEC4D_U8 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_UINT8;     );
            1: ( r, g, b, a         : QM_UINT8;     );
            2: ( Vec3D              : QM_VEC3D_U8;  );
            3: ( ____array____      :
                     array[0..3] of   QM_UINT8;     );
    end;

(*===========================================================*)

    QM_VEC1D_U16 = packed record
        case Integer of
            0: ( x                  : QM_UINT16;    );
            1: ( ____array____      :
                     array[0..0] of   QM_UINT16;    );
    end;

    QM_VEC2D_U16 = packed record
        case Integer of
            0: ( x, y               : QM_UINT16;    );
            1: ( x_, a              : QM_UINT16;    );
            2: ( Vec1D              : QM_VEC1D_U16; );
            3: ( ____array____      :
                     array[0..1] of   QM_UINT16;    );
    end;

    QM_VEC3D_U16 = packed record
        case Integer of
            0: ( x, y, z            : QM_UINT16;    );
            1: ( r, g, b            : QM_UINT16;    );
            2: ( Vec2D              : QM_VEC2D_U16; );
            3: ( ____array____      :
                     array[0..2] of   QM_UINT16;    );
    end;
    QM_VEC4D_U16 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_UINT16;    );
            1: ( r, g, b, a         : QM_UINT16;    );
            2: ( Vec3D              : QM_VEC3D_U16; );
            3: ( ____array____      :
                     array[0..3] of   QM_UINT16;    );
    end;

(*===========================================================*)

    QM_VEC1D_F32 = packed record
        case Integer of
            0: ( x                  : QM_FLT32;     );
            1: ( ____array____      :
                     array[0..0] of   QM_FLT32;     );
    end;

    QM_VEC2D_F32 = packed record
        case Integer of
            0: ( x, y               : QM_FLT32;     );
            1: ( x_, a              : QM_FLT32;     );
            2: ( Vec1D              : QM_VEC1D_F32; );
            3: ( ____array____      :
                     array[0..1] of   QM_FLT32;     );
    end;

    QM_VEC3D_F32 = packed record
        case Integer of
            0: ( x, y, z            : QM_FLT32;     );
            1: ( r, g, b            : QM_FLT32;     );
            2: ( Vec2D              : QM_VEC2D_F32; );
            3: ( ____array____      :
                     array[0..2] of   QM_FLT32;     );
    end;
    QM_VEC4D_F32 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_FLT32;     );
            1: ( r, g, b, a         : QM_FLT32;     );
            2: ( Vec3D              : QM_VEC3D_F32; );
            3: ( ____array____      :
                     array[0..3] of   QM_FLT32;     );
    end;

(*===========================================================*)

    QM_VEC1D_I8 = packed record
        case Integer of
            0: ( x                  : QM_SINT8;     );
            1: ( ____array____      :
                     array[0..0] of   QM_SINT8;     );
    end;

    QM_VEC2D_I8 = packed record
        case Integer of
            0: ( x, y               : QM_SINT8;     );
            1: ( x_, a              : QM_SINT8;     );
            2: ( Vec1D              : QM_VEC1D_I8;  );
            3: ( ____array____      :
                     array[0..1] of   QM_SINT8;     );
    end;

    QM_VEC3D_I8 = packed record
        case Integer of
            0: ( x, y, z            : QM_SINT8;     );
            1: ( r, g, b            : QM_SINT8;     );
            2: ( Vec2D              : QM_VEC2D_I8;  );
            3: ( ____array____      :
                     array[0..2] of   QM_SINT8;     );
    end;

    QM_VEC4D_I8 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_SINT8;     );
            1: ( r, g, b, a         : QM_SINT8;     );
            2: ( Vec3D              : QM_VEC3D_I8;  );
            3: ( ____array____      :
                     array[0..3] of   QM_SINT8;     );
    end;

(*===========================================================*)

    QM_VEC1D_I16 = packed record
        case Integer of
            0: ( x                  : QM_SINT16;    );
            1: ( ____array____      :
                     array[0..0] of   QM_SINT16;    );
    end;

    QM_VEC2D_I16 = packed record
        case Integer of
            0: ( x, y               : QM_SINT16;    );
            1: ( x_, a              : QM_SINT16;    );
            2: ( Vec1D              : QM_VEC1D_I16; );
            3: ( ____array____      :
                     array[0..1] of   QM_SINT16;    );
    end;

    QM_VEC3D_I16 = packed record
        case Integer of
            0: ( x, y, z            : QM_SINT16;    );
            1: ( r, g, b            : QM_SINT16;    );
            2: ( Vec2D              : QM_VEC2D_I16; );
            3: ( ____array____      :
                     array[0..2] of   QM_SINT16;    );
    end;

    QM_VEC4D_I16 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_SINT16;    );
            1: ( r, g, b, a         : QM_SINT16;    );
            2: ( Vec3D              : QM_VEC3D_I16; );
            3: ( ____array____      :
                     array[0..3] of   QM_SINT16;    );
    end;

(*===========================================================*)

    QM_VEC1D_U32 = packed record
        case Integer of
            0: ( x                  : QM_UINT32;    );
            1: ( ____array____      :
                     array[0..0] of   QM_UINT32;    );
    end;

    QM_VEC2D_U32 = packed record
        case Integer of
            0: ( x, y               : QM_UINT32;    );
            1: ( x_, a              : QM_UINT32;    );
            2: ( Vec1D              : QM_VEC1D_U32; );
            3: ( ____array____      :
                     array[0..1] of   QM_UINT32;    );
    end;

    QM_VEC3D_U32 = packed record
        case Integer of
            0: ( x, y, z            : QM_UINT32;    );
            1: ( r, g, b            : QM_UINT32;    );
            2: ( Vec2D              : QM_VEC2D_U32; );
            3: ( ____array____      :
                     array[0..2] of   QM_UINT32;    );
    end;

    QM_VEC4D_U32 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_UINT32;    );
            1: ( r, g, b, a         : QM_UINT32;    );
            2: ( Vec3D              : QM_VEC3D_U32; );
            3: ( ____array____      :
                     array[0..3] of   QM_UINT32;    );
    end;

(*===========================================================*)

    QM_VEC1D_I32 = packed record
        case Integer of
            0: ( x                  : QM_SINT32;    );
            1: ( ____array____      :
                     array[0..0] of   QM_SINT32;    );
    end;

    QM_VEC2D_I32 = packed record
        case Integer of
            0: ( x, y               : QM_SINT32;    );
            1: ( x_, a              : QM_SINT32;    );
            2: ( Vec1D              : QM_VEC1D_I32; );
            3: ( ____array____      :
                     array[0..1] of   QM_SINT32;    );
    end;

    QM_VEC3D_I32 = packed record
        case Integer of
            0: ( x, y, z            : QM_SINT32;    );
            1: ( r, g, b            : QM_SINT32;    );
            2: ( Vec2D              : QM_VEC2D_I32; );
            3: ( ____array____      :
                     array[0..2] of   QM_SINT32;    );
    end;

    QM_VEC4D_I32 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_SINT32;    );
            1: ( r, g, b, a         : QM_SINT32;    );
            2: ( Vec3D              : QM_VEC3D_I32; );
            3: ( ____array____      :
                     array[0..3] of   QM_SINT32;    );
    end;

(*===========================================================*)

    QM_VEC1D_U64 = packed record
        case Integer of
            0: ( x                  : QM_UINT64;    );
            1: ( ____array____      :
                     array[0..0] of   QM_UINT64;    );
    end;

    QM_VEC2D_U64 = packed record
        case Integer of
            0: ( x, y               : QM_UINT64;    );
            1: ( x_, a              : QM_UINT64;    );
            2: ( Vec1D              : QM_VEC1D_U64; );
            3: ( ____array____      :
                     array[0..1] of   QM_UINT64;    );
    end;

    QM_VEC3D_U64 = packed record
        case Integer of
            0: ( x, y, z            : QM_UINT64;    );
            1: ( r, g, b            : QM_UINT64;    );
            2: ( Vec2D              : QM_VEC2D_U64; );
            3: ( ____array____      :
                     array[0..2] of   QM_UINT64;    );
    end;

    QM_VEC4D_U64 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_UINT64;    );
            1: ( r, g, b, a         : QM_UINT64;    );
            2: ( Vec3D              : QM_VEC3D_U64; );
            3: ( ____array____      :
                     array[0..3] of   QM_UINT64;    );
    end;

(*===========================================================*)

    QM_VEC1D_I64 = packed record
        case Integer of
            0: ( x                  : QM_SINT64;    );
            1: ( ____array____      :
                     array[0..0] of   QM_SINT64;    );
    end;

    QM_VEC2D_I64 = packed record
        case Integer of
            0: ( x, y               : QM_SINT64;    );
            1: ( x_, a              : QM_SINT64;    );
            2: ( Vec1D              : QM_VEC1D_I64; );
            3: ( ____array____      :
                     array[0..1] of   QM_SINT64;    );
    end;

    QM_VEC3D_I64 = packed record
        case Integer of
            0: ( x, y, z            : QM_SINT64;    );
            1: ( r, g, b            : QM_SINT64;    );
            2: ( Vec2D              : QM_VEC2D_I64; );
            3: ( ____array____      :
                     array[0..2] of   QM_SINT64;    );
    end;

    QM_VEC4D_I64 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_SINT64;    );
            1: ( r, g, b, a         : QM_SINT64;    );
            2: ( Vec3D              : QM_VEC3D_I64; );
            3: ( ____array____      :
                     array[0..3] of   QM_SINT64;    );
    end;

(*===========================================================*)

    QM_VEC1D_F64 = packed record
        case Integer of
            0: ( x                  : QM_FLT64;     );
            1: ( ____array____      :
                     array[0..0] of   QM_FLT64;     );
    end;

    QM_VEC2D_F64 = packed record
        case Integer of
            0: ( x, y               : QM_FLT64;     );
            1: ( x_, a              : QM_FLT64;     );
            2: ( Vec1D              : QM_VEC1D_F64; );
            3: ( ____array____      :
                     array[0..1] of   QM_FLT64;     );
    end;

    QM_VEC3D_F64 = packed record
        case Integer of
            0: ( x, y, z            : QM_FLT64;     );
            1: ( r, g, b            : QM_FLT64;     );
            2: ( Vec2D              : QM_VEC2D_F64; );
            3: ( ____array____      :
                     array[0..2] of   QM_FLT64;     );
    end;

    QM_VEC4D_F64 = packed record
        case Integer of
            0: ( x, y, z, w         : QM_FLT64;     );
            1: ( r, g, b, a         : QM_FLT64;     );
            2: ( Vec3D              : QM_VEC3D_F64; );
            3: ( ____array____      :
                     array[0..3] of   QM_FLT64;     );
    end;

(*===========================================================*)

    QM_GRAY_U8      = QM_VEC1D_U8   ;
    QM_GRAY_I8      = QM_VEC1D_I8   ;
    QM_GRAY_U16     = QM_VEC1D_U16  ;
    QM_GRAY_I16     = QM_VEC1D_I16  ;
    QM_GRAY_U32     = QM_VEC1D_U32  ;
    QM_GRAY_I32     = QM_VEC1D_I32  ;
    QM_GRAY_U64     = QM_VEC1D_U64  ;
    QM_GRAY_I64     = QM_VEC1D_I64  ;
    QM_GRAY_F32     = QM_VEC1D_F32  ;
    QM_GRAY_F64     = QM_VEC1D_F64  ;

    QM_GRAYA_U8     = QM_VEC2D_U8   ;
    QM_GRAYA_I8     = QM_VEC2D_I8   ;
    QM_GRAYA_U16    = QM_VEC2D_U16  ;
    QM_GRAYA_I16    = QM_VEC2D_I16  ;
    QM_GRAYA_U32    = QM_VEC2D_U32  ;
    QM_GRAYA_I32    = QM_VEC2D_I32  ;
    QM_GRAYA_U64    = QM_VEC2D_U64  ;
    QM_GRAYA_I64    = QM_VEC2D_I64  ;
    QM_GRAYA_F32    = QM_VEC2D_F32  ;
    QM_GRAYA_F64    = QM_VEC2D_F64  ;

    QM_RGB_U8       = QM_VEC3D_U8   ;
    QM_RGB_I8       = QM_VEC3D_I8   ;
    QM_RGB_U16      = QM_VEC3D_U16  ;
    QM_RGB_I16      = QM_VEC3D_I16  ;
    QM_RGB_U32      = QM_VEC3D_U32  ;
    QM_RGB_I32      = QM_VEC3D_I32  ;
    QM_RGB_U64      = QM_VEC3D_U64  ;
    QM_RGB_I64      = QM_VEC3D_I64  ;
    QM_RGB_F32      = QM_VEC3D_F32  ;
    QM_RGB_F64      = QM_VEC3D_F64  ;

    QM_RGBA_U8      = QM_VEC4D_U8   ;
    QM_RGBA_I8      = QM_VEC4D_I8   ;
    QM_RGBA_U16     = QM_VEC4D_U16  ;
    QM_RGBA_I16     = QM_VEC4D_I16  ;
    QM_RGBA_U32     = QM_VEC4D_U32  ;
    QM_RGBA_I32     = QM_VEC4D_I32  ;
    QM_RGBA_U64     = QM_VEC4D_U64  ;
    QM_RGBA_I64     = QM_VEC4D_I64  ;
    QM_RGBA_F32     = QM_VEC4D_F32  ;
    QM_RGBA_F64     = QM_VEC4D_F64  ;


    QM_COLOR_U8     = QM_RGBA_U8    ;
    QM_COLOR_U16    = QM_RGBA_U16   ;
    QM_COLOR_U32    = QM_RGBA_U32   ;
    QM_COLOR_F32    = QM_RGBA_F32   ;
    QM_COLOR_F64    = QM_RGBA_F64   ;
    QM_COLOR        = QM_RGBA_F32   ;


    PQM_VEC1D_U8    = ^QM_VEC1D_U8  ;
    PQM_VEC1D_I8    = ^QM_VEC1D_I8  ;
    PQM_VEC1D_U16   = ^QM_VEC1D_U16 ;
    PQM_VEC1D_I16   = ^QM_VEC1D_I16 ;
    PQM_VEC1D_U32   = ^QM_VEC1D_U32 ;
    PQM_VEC1D_I32   = ^QM_VEC1D_I32 ;
    PQM_VEC1D_U64   = ^QM_VEC1D_U64 ;
    PQM_VEC1D_I64   = ^QM_VEC1D_I64 ;
    PQM_VEC1D_F32   = ^QM_VEC1D_F32 ;
    PQM_VEC1D_F64   = ^QM_VEC1D_F64 ;

    PQM_VEC2D_U8    = ^QM_VEC2D_U8  ;
    PQM_VEC2D_I8    = ^QM_VEC2D_I8  ;
    PQM_VEC2D_U16   = ^QM_VEC2D_U16 ;
    PQM_VEC2D_I16   = ^QM_VEC2D_I16 ;
    PQM_VEC2D_U32   = ^QM_VEC2D_U32 ;
    PQM_VEC2D_I32   = ^QM_VEC2D_I32 ;
    PQM_VEC2D_U64   = ^QM_VEC2D_U64 ;
    PQM_VEC2D_I64   = ^QM_VEC2D_I64 ;
    PQM_VEC2D_F32   = ^QM_VEC2D_F32 ;
    PQM_VEC2D_F64   = ^QM_VEC2D_F64 ;

    PQM_VEC3D_U8    = ^QM_VEC3D_U8  ;
    PQM_VEC3D_I8    = ^QM_VEC3D_I8  ;
    PQM_VEC3D_U16   = ^QM_VEC3D_U16 ;
    PQM_VEC3D_I16   = ^QM_VEC3D_I16 ;
    PQM_VEC3D_U32   = ^QM_VEC3D_U32 ;
    PQM_VEC3D_I32   = ^QM_VEC3D_I32 ;
    PQM_VEC3D_U64   = ^QM_VEC3D_U64 ;
    PQM_VEC3D_I64   = ^QM_VEC3D_I64 ;
    PQM_VEC3D_F32   = ^QM_VEC3D_F32 ;
    PQM_VEC3D_F64   = ^QM_VEC3D_F64 ;

    PQM_VEC4D_U8    = ^QM_VEC4D_U8  ;
    PQM_VEC4D_I8    = ^QM_VEC4D_I8  ;
    PQM_VEC4D_U16   = ^QM_VEC4D_U16 ;
    PQM_VEC4D_I16   = ^QM_VEC4D_I16 ;
    PQM_VEC4D_U32   = ^QM_VEC4D_U32 ;
    PQM_VEC4D_I32   = ^QM_VEC4D_I32 ;
    PQM_VEC4D_U64   = ^QM_VEC4D_U64 ;
    PQM_VEC4D_I64   = ^QM_VEC4D_I64 ;
    PQM_VEC4D_F32   = ^QM_VEC4D_F32 ;
    PQM_VEC4D_F64   = ^QM_VEC4D_F64 ;


    PQM_GRAY_U8     = ^QM_GRAY_U8   ;
    PQM_GRAY_I8     = ^QM_GRAY_I8   ;
    PQM_GRAY_U16    = ^QM_GRAY_U16  ;
    PQM_GRAY_I16    = ^QM_GRAY_I16  ;
    PQM_GRAY_U32    = ^QM_GRAY_U32  ;
    PQM_GRAY_I32    = ^QM_GRAY_I32  ;
    PQM_GRAY_U64    = ^QM_GRAY_U64  ;
    PQM_GRAY_I64    = ^QM_GRAY_I64  ;
    PQM_GRAY_F32    = ^QM_GRAY_F32  ;
    PQM_GRAY_F64    = ^QM_GRAY_F64  ;

    PQM_GRAYA_U8    = ^QM_GRAYA_U8  ;
    PQM_GRAYA_I8    = ^QM_GRAYA_I8  ;
    PQM_GRAYA_U16   = ^QM_GRAYA_U16 ;
    PQM_GRAYA_I16   = ^QM_GRAYA_I16 ;
    PQM_GRAYA_U32   = ^QM_GRAYA_U32 ;
    PQM_GRAYA_I32   = ^QM_GRAYA_I32 ;
    PQM_GRAYA_U64   = ^QM_GRAYA_U64 ;
    PQM_GRAYA_I64   = ^QM_GRAYA_I64 ;
    PQM_GRAYA_F32   = ^QM_GRAYA_F32 ;
    PQM_GRAYA_F64   = ^QM_GRAYA_F64 ;

    PQM_RGB_U8      = ^QM_RGB_U8    ;
    PQM_RGB_I8      = ^QM_RGB_I8    ;
    PQM_RGB_U16     = ^QM_RGB_U16   ;
    PQM_RGB_I16     = ^QM_RGB_I16   ;
    PQM_RGB_U32     = ^QM_RGB_U32   ;
    PQM_RGB_I32     = ^QM_RGB_I32   ;
    PQM_RGB_U64     = ^QM_RGB_U64   ;
    PQM_RGB_I64     = ^QM_RGB_I64   ;
    PQM_RGB_F32     = ^QM_RGB_F32   ;
    PQM_RGB_F64     = ^QM_RGB_F64   ;

    PQM_RGBA_U8     = ^QM_RGBA_U8   ;
    PQM_RGBA_I8     = ^QM_RGBA_I8   ;
    PQM_RGBA_U16    = ^QM_RGBA_U16  ;
    PQM_RGBA_I16    = ^QM_RGBA_I16  ;
    PQM_RGBA_U32    = ^QM_RGBA_U32  ;
    PQM_RGBA_I32    = ^QM_RGBA_I32  ;
    PQM_RGBA_U64    = ^QM_RGBA_U64  ;
    PQM_RGBA_I64    = ^QM_RGBA_I64  ;
    PQM_RGBA_F32    = ^QM_RGBA_F32  ;
    PQM_RGBA_F64    = ^QM_RGBA_F64  ;


    PQM_COLOR_U8    = ^QM_COLOR_U8  ;
    PQM_COLOR_U16   = ^QM_COLOR_U16 ;
    PQM_COLOR_U32   = ^QM_COLOR_U32 ;
    PQM_COLOR_F32   = ^QM_COLOR_F32 ;
    PQM_COLOR_F64   = ^QM_COLOR_F64 ;
    PQM_COLOR       = ^QM_COLOR     ;

(*===========================================================*)

const
    QM_TRUE         : QM_LBOOL      = 1;
    QM_FALSE        : QM_LBOOL      = 0;
    QM_NULL         : Pointer       = nil;
    QM_OK           : QM_RESULT     = 0;

    QM_TRUE8        : QM_BOOL8      = 1;
    QM_TRUE16       : QM_BOOL16     = 1;
    QM_TRUE32       : QM_BOOL32     = 1;
    QM_TRUE64       : QM_BOOL64     = 1;
    QM_FALSE8       : QM_BOOL8      = 0;
    QM_FALSE16      : QM_BOOL16     = 0;
    QM_FALSE32      : QM_BOOL32     = 0;
    QM_FALSE64      : QM_BOOL64     = 0;

    QM_CTRUE        : QM_CBOOL      = 1;
    QM_CFALSE       : QM_CBOOL      = 0;
    QM_STRUE        : QM_SBOOL      = 1;
    QM_SFALSE       : QM_SBOOL      = 0;
    QM_LTRUE        : QM_LBOOL      = 1;
    QM_LFALSE       : QM_LBOOL      = 0;
    QM_LLTRUE       : QM_LLBOL      = 1;
    QM_LLFALSE      : QM_LLBOL      = 0;
    QM_QTRUE        : QM_QBOOL      = 1;
    QM_QFALSE       : QM_QBOOL      = 0;

    QM_NULLHANDLE32 : QM_HANDLE32   = 0;
    QM_NULLHANDLE64 : QM_HANDLE64   = 0;
    QM_NULLHANDLE   : QM_HANDLE     = 0;

function QM_SUCCEEDED(  const R : QM_RESULT ):  Boolean;
function QM_FAILED(     const R : QM_RESULT ):  Boolean;
function QM_ToBool(     const X : QM_ULONG  ):  QM_LBOOL; inline; overload;
function QM_ToBool(     const X : Boolean   ):  QM_LBOOL; inline; overload;
function QM_BoolIs(     const X : QM_LBOOL  ):  Boolean ; inline;

implementation

function QM_SUCCEEDED(  const R: QM_RESULT): Boolean;
begin
    if (R >= 0) then
        Result := True
    else
        Result := False;
end;

function QM_FAILED(     const R: QM_RESULT): Boolean;
begin
    if (R < 0) then
        Result := True
    else
        Result := False;
end;

function QM_ToBool(const X : QM_ULONG):QM_LBOOL; inline; overload;
begin
    if (X = 0) then
        Result := QM_FALSE
    else
        Result := QM_TRUE;
end;

function QM_ToBool(const X : Boolean):QM_LBOOL; inline; overload;
begin
    if (X) then
        Result := QM_TRUE
    else
        Result := QM_FALSE;
end;

function QM_BoolIs(const X: QM_LBOOL):Boolean; inline;
begin
    if (X = QM_FALSE) then
        Result := False
    else
        Result := True;
end;

end.
