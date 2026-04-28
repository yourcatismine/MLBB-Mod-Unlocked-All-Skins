.class public Lorg/jcodec/common/AndroidUtil;
.super Ljava/lang/Object;
.source "AndroidUtil.java"


# static fields
.field private static inst:Lorg/jcodec/common/AndroidUtil;


# instance fields
.field private bitmapUtil:Lorg/jcodec/scale/BitmapUtil;


# direct methods
.method public constructor <init>(Lorg/jcodec/scale/BitmapUtil;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/AndroidUtil;->bitmapUtil:Lorg/jcodec/scale/BitmapUtil;

    return-void
.end method

.method public static fromBitmap(Landroid/graphics/Bitmap;Lorg/jcodec/common/VideoEncoder;)Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-static {}, Lorg/jcodec/common/AndroidUtil;->inst()Lorg/jcodec/common/AndroidUtil;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/jcodec/common/AndroidUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/VideoEncoder;)Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static fromBitmap(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;
    .locals 1

    invoke-static {}, Lorg/jcodec/common/AndroidUtil;->inst()Lorg/jcodec/common/AndroidUtil;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/jcodec/common/AndroidUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p0

    return-object p0
.end method

.method public static fromBitmap(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V
    .locals 1

    invoke-static {}, Lorg/jcodec/common/AndroidUtil;->inst()Lorg/jcodec/common/AndroidUtil;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/jcodec/common/AndroidUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V

    return-void
.end method

.method private static inst()Lorg/jcodec/common/AndroidUtil;
    .locals 2

    sget-object v0, Lorg/jcodec/common/AndroidUtil;->inst:Lorg/jcodec/common/AndroidUtil;

    if-nez v0, :cond_0

    new-instance v0, Lorg/jcodec/common/AndroidUtil;

    new-instance v1, Lorg/jcodec/scale/BitmapUtil;

    invoke-direct {v1}, Lorg/jcodec/scale/BitmapUtil;-><init>()V

    invoke-direct {v0, v1}, Lorg/jcodec/common/AndroidUtil;-><init>(Lorg/jcodec/scale/BitmapUtil;)V

    sput-object v0, Lorg/jcodec/common/AndroidUtil;->inst:Lorg/jcodec/common/AndroidUtil;

    :cond_0
    sget-object v0, Lorg/jcodec/common/AndroidUtil;->inst:Lorg/jcodec/common/AndroidUtil;

    return-object v0
.end method

.method public static toBitmap(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;
    .locals 1

    invoke-static {}, Lorg/jcodec/common/AndroidUtil;->inst()Lorg/jcodec/common/AndroidUtil;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/jcodec/common/AndroidUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static toBitmap(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V
    .locals 1

    invoke-static {}, Lorg/jcodec/common/AndroidUtil;->inst()Lorg/jcodec/common/AndroidUtil;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lorg/jcodec/common/AndroidUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/VideoEncoder;)Lorg/jcodec/common/model/Picture;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p2}, Lorg/jcodec/common/VideoEncoder;->getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;

    move-result-object p2

    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p2, v2

    sget-object v4, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v4, v3}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object v4

    if-eqz v4, :cond_1

    move-object v0, v3

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {p2, v1, v0}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/common/AndroidUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V

    return-object p2

    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Could not find a transform to convert to a codec-supported colorspace."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1, p2}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/common/AndroidUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V

    return-object p2
.end method

.method public fromBitmapImpl(Landroid/graphics/Bitmap;Lorg/jcodec/common/model/Picture;)V
    .locals 2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/AndroidUtil;->bitmapUtil:Lorg/jcodec/scale/BitmapUtil;

    invoke-virtual {v0, p1}, Lorg/jcodec/scale/BitmapUtil;->fromBitmapImpl(Landroid/graphics/Bitmap;)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/jcodec/scale/Transform;->transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    return-void

    :cond_0
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported bitmap config: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Out bitmap is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Input pic is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toBitmapImpl(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;
    .locals 5

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v2

    sget-object v3, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lorg/jcodec/common/model/Picture;->createCropped(IILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/jcodec/scale/Transform;->transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    iget-object p1, p0, Lorg/jcodec/common/AndroidUtil;->bitmapUtil:Lorg/jcodec/scale/BitmapUtil;

    invoke-virtual {p1, v1}, Lorg/jcodec/scale/BitmapUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public toBitmapImpl(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V
    .locals 5

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, v1}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v2

    sget-object v3, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCrop()Lorg/jcodec/common/model/Rect;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lorg/jcodec/common/model/Picture;->createCropped(IILorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/Rect;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/jcodec/scale/Transform;->transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    iget-object p1, p0, Lorg/jcodec/common/AndroidUtil;->bitmapUtil:Lorg/jcodec/scale/BitmapUtil;

    invoke-virtual {p1, v1, p2}, Lorg/jcodec/scale/BitmapUtil;->toBitmapImpl(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Out bitmap is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Input pic is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
