.class public Lorg/jcodec/scale/BitmapUtil;
.super Ljava/lang/Object;
.source "BitmapUtil.java"


# static fields
.field private static inst:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lorg/jcodec/scale/BitmapUtil;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private buffer:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/jcodec/scale/BitmapUtil;->inst:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromBitmap(Landroid/graphics/Bitmap;)Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-static {}, Lorg/jcodec/scale/BitmapUtil;->inst()Lorg/jcodec/scale/BitmapUtil;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/jcodec/scale/BitmapUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;)Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static fromBitmap(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V
    .locals 1

    invoke-static {}, Lorg/jcodec/scale/BitmapUtil;->inst()Lorg/jcodec/scale/BitmapUtil;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/jcodec/scale/BitmapUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V

    return-void
.end method

.method private getBuffer(II)[I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/scale/BitmapUtil;->buffer:[I

    if-eqz v0, :cond_0

    array-length v0, v0

    mul-int v1, p1, p2

    if-eq v0, v1, :cond_1

    :cond_0
    mul-int p1, p1, p2

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/jcodec/scale/BitmapUtil;->buffer:[I

    :cond_1
    iget-object p1, p0, Lorg/jcodec/scale/BitmapUtil;->buffer:[I

    return-object p1
.end method

.method private static inst()Lorg/jcodec/scale/BitmapUtil;
    .locals 2

    sget-object v0, Lorg/jcodec/scale/BitmapUtil;->inst:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/scale/BitmapUtil;

    if-nez v0, :cond_0

    new-instance v0, Lorg/jcodec/scale/BitmapUtil;

    invoke-direct {v0}, Lorg/jcodec/scale/BitmapUtil;-><init>()V

    sget-object v1, Lorg/jcodec/scale/BitmapUtil;->inst:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    return-object v0
.end method

.method public static toBitmap(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;
    .locals 1

    invoke-static {}, Lorg/jcodec/scale/BitmapUtil;->inst()Lorg/jcodec/scale/BitmapUtil;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/jcodec/scale/BitmapUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static toBitmap(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V
    .locals 1

    invoke-static {}, Lorg/jcodec/scale/BitmapUtil;->inst()Lorg/jcodec/scale/BitmapUtil;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/jcodec/scale/BitmapUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public fromBitmapImpl(Landroid/graphics/Bitmap;)Lorg/jcodec/common/model/Picture;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/jcodec/scale/BitmapUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V

    return-object v0
.end method

.method public fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V
    .locals 11

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/jcodec/scale/BitmapUtil;->getBuffer(II)[I

    move-result-object v1

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    move-object v3, p1

    move-object v4, v1

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-ge v2, v5, :cond_1

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    if-ge v5, v6, :cond_0

    aget v6, v1, v3

    shr-int/lit8 v7, v6, 0x10

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v7, v7, -0x80

    int-to-byte v7, v7

    aput-byte v7, p2, v4

    add-int/lit8 v7, v4, 0x1

    shr-int/lit8 v8, v6, 0x8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v8, v8, -0x80

    int-to-byte v8, v8

    aput-byte v8, p2, v7

    add-int/lit8 v7, v4, 0x2

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v6, v6, -0x80

    int-to-byte v6, v6

    aput-byte v6, p2, v7

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x3

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public toBitmapImpl(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/jcodec/scale/BitmapUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public toBitmapImpl(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V
    .locals 9

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lorg/jcodec/scale/BitmapUtil;->getBuffer(II)[I

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v6

    if-ge v3, v6, :cond_1

    const/4 v6, 0x0

    :goto_1
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v7

    if-ge v6, v7, :cond_0

    add-int/lit8 v7, v5, 0x2

    aget-byte v7, v1, v7

    add-int/lit16 v7, v7, 0x80

    shl-int/lit8 v7, v7, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v7, v8

    add-int/lit8 v8, v5, 0x1

    aget-byte v8, v1, v8

    add-int/lit16 v8, v8, 0x80

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v7, v8

    aget-byte v8, v1, v5

    add-int/lit16 v8, v8, 0x80

    or-int/2addr v7, v8

    aput v7, v2, v4

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x3

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v7

    sub-int/2addr v6, v7

    add-int/2addr v5, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Ljava/nio/IntBuffer;->wrap([I)Ljava/nio/IntBuffer;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    return-void
.end method
