.class public final Lorg/jcodec/common/model/ColorSpace;
.super Ljava/lang/Object;
.source "ColorSpace.java"


# static fields
.field public static final ANY:Lorg/jcodec/common/model/ColorSpace;

.field public static final ANY_INTERLEAVED:Lorg/jcodec/common/model/ColorSpace;

.field public static final ANY_PLANAR:Lorg/jcodec/common/model/ColorSpace;

.field public static final BGR:Lorg/jcodec/common/model/ColorSpace;

.field public static final GREY:Lorg/jcodec/common/model/ColorSpace;

.field public static final MAX_PLANES:I = 0x4

.field public static final MONO:Lorg/jcodec/common/model/ColorSpace;

.field public static final RGB:Lorg/jcodec/common/model/ColorSpace;

.field public static final SAME:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV420:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV420J:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV422:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV422J:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV422_10:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV444:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV444J:Lorg/jcodec/common/model/ColorSpace;

.field public static final YUV444_10:Lorg/jcodec/common/model/ColorSpace;

.field private static final _000:[I

.field private static final _011:[I

.field private static final _012:[I


# instance fields
.field private _name:Ljava/lang/String;

.field public bitsPerPixel:I

.field public compHeight:[I

.field public compPlane:[I

.field public compWidth:[I

.field public nComp:I

.field public planar:Z


# direct methods
.method static constructor <clinit>()V
    .locals 18

    const/4 v0, 0x3

    new-array v8, v0, [I

    fill-array-data v8, :array_0

    sput-object v8, Lorg/jcodec/common/model/ColorSpace;->_000:[I

    new-array v9, v0, [I

    fill-array-data v9, :array_1

    sput-object v9, Lorg/jcodec/common/model/ColorSpace;->_011:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lorg/jcodec/common/model/ColorSpace;->_012:[I

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "BGR"

    const/4 v3, 0x3

    const/4 v7, 0x0

    move-object v1, v10

    move-object v4, v8

    move-object v5, v8

    move-object v6, v8

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->BGR:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "RGB"

    move-object v1, v10

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV420"

    const/4 v7, 0x1

    move-object v1, v10

    move-object v4, v0

    move-object v5, v9

    move-object v6, v9

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV420J"

    move-object v1, v10

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV422"

    move-object v1, v10

    move-object v6, v8

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV422J"

    move-object v1, v10

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV422J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV444"

    move-object v1, v10

    move-object v5, v8

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV444J"

    move-object v1, v10

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV444J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v10, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV422_10"

    move-object v1, v10

    move-object v5, v9

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v10, Lorg/jcodec/common/model/ColorSpace;->YUV422_10:Lorg/jcodec/common/model/ColorSpace;

    new-instance v1, Lorg/jcodec/common/model/ColorSpace;

    const-string v12, "GREY"

    const/4 v13, 0x1

    const/4 v2, 0x1

    new-array v14, v2, [I

    const/4 v3, 0x0

    aput v3, v14, v3

    new-array v15, v2, [I

    aput v3, v15, v3

    new-array v2, v2, [I

    aput v3, v2, v3

    const/16 v17, 0x1

    move-object v11, v1

    move-object/from16 v16, v2

    invoke-direct/range {v11 .. v17}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v1, Lorg/jcodec/common/model/ColorSpace;->GREY:Lorg/jcodec/common/model/ColorSpace;

    new-instance v9, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "MONO"

    const/4 v3, 0x1

    move-object v1, v9

    move-object v4, v8

    move-object v5, v8

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v9, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    new-instance v9, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "YUV444_10"

    const/4 v3, 0x3

    move-object v1, v9

    move-object v4, v0

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v9, Lorg/jcodec/common/model/ColorSpace;->YUV444_10:Lorg/jcodec/common/model/ColorSpace;

    new-instance v0, Lorg/jcodec/common/model/ColorSpace;

    const-string v11, "ANY"

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    move-object v10, v0

    invoke-direct/range {v10 .. v16}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v0, Lorg/jcodec/common/model/ColorSpace;->ANY:Lorg/jcodec/common/model/ColorSpace;

    new-instance v0, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "ANY_PLANAR"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v0, Lorg/jcodec/common/model/ColorSpace;->ANY_PLANAR:Lorg/jcodec/common/model/ColorSpace;

    new-instance v0, Lorg/jcodec/common/model/ColorSpace;

    const-string v9, "ANY_INTERLEAVED"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v0, Lorg/jcodec/common/model/ColorSpace;->ANY_INTERLEAVED:Lorg/jcodec/common/model/ColorSpace;

    new-instance v0, Lorg/jcodec/common/model/ColorSpace;

    const-string v2, "SAME"

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/common/model/ColorSpace;-><init>(Ljava/lang/String;I[I[I[IZ)V

    sput-object v0, Lorg/jcodec/common/model/ColorSpace;->SAME:Lorg/jcodec/common/model/ColorSpace;

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data
.end method

.method private constructor <init>(Ljava/lang/String;I[I[I[IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/model/ColorSpace;->_name:Ljava/lang/String;

    iput p2, p0, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    iput-object p3, p0, Lorg/jcodec/common/model/ColorSpace;->compPlane:[I

    iput-object p4, p0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    iput-object p5, p0, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    iput-boolean p6, p0, Lorg/jcodec/common/model/ColorSpace;->planar:Z

    invoke-virtual {p0}, Lorg/jcodec/common/model/ColorSpace;->calcBitsPerPixel()V

    return-void
.end method


# virtual methods
.method public calcBitsPerPixel()V
    .locals 4

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/model/ColorSpace;->bitsPerPixel:I

    :goto_0
    iget v1, p0, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v0, v1, :cond_0

    iget v1, p0, Lorg/jcodec/common/model/ColorSpace;->bitsPerPixel:I

    iget-object v2, p0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v2, v2, v0

    const/16 v3, 0x8

    shr-int v2, v3, v2

    iget-object v3, p0, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v3, v3, v0

    shr-int/2addr v2, v3

    add-int/2addr v1, v2

    iput v1, p0, Lorg/jcodec/common/model/ColorSpace;->bitsPerPixel:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public compSize(Lorg/jcodec/common/model/Size;I)Lorg/jcodec/common/model/Size;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v0, v0, p2

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v0, v0, p2

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    new-instance v0, Lorg/jcodec/common/model/Size;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v2, v2, p2

    shr-int/2addr v1, v2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    iget-object v2, p0, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget p2, v2, p2

    shr-int/2addr p1, p2

    invoke-direct {v0, v1, p1}, Lorg/jcodec/common/model/Size;-><init>(II)V

    return-object v0
.end method

.method public getHeightMask()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/ColorSpace;->compHeight:[I

    aget v0, v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    xor-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getWidthMask()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/model/ColorSpace;->compWidth:[I

    aget v0, v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    xor-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public matches(Lorg/jcodec/common/model/ColorSpace;)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->ANY:Lorg/jcodec/common/model/ColorSpace;

    if-eq p1, v1, :cond_4

    if-ne p0, v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->ANY_INTERLEAVED:Lorg/jcodec/common/model/ColorSpace;

    if-eq p1, v1, :cond_2

    if-eq p0, v1, :cond_2

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->ANY_PLANAR:Lorg/jcodec/common/model/ColorSpace;

    if-eq p1, v1, :cond_2

    if-ne p0, v1, :cond_3

    :cond_2
    iget-boolean p1, p1, Lorg/jcodec/common/model/ColorSpace;->planar:Z

    iget-boolean v1, p0, Lorg/jcodec/common/model/ColorSpace;->planar:Z

    if-ne p1, v1, :cond_3

    return v0

    :cond_3
    const/4 p1, 0x0

    return p1

    :cond_4
    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/ColorSpace;->_name:Ljava/lang/String;

    return-object v0
.end method
