.class public Lcom/moba/widget/ImageUtils;
.super Ljava/lang/Object;
.source "ImageUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/widget/ImageUtils$Size;
    }
.end annotation


# static fields
.field private static final BYTES_PER_PIXEL:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static calculateInSampleSize(Lcom/moba/widget/ImageUtils$Size;Lcom/moba/widget/ImageUtils$Size;)I
    .locals 4

    invoke-virtual {p0}, Lcom/moba/widget/ImageUtils$Size;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/moba/widget/ImageUtils$Size;->getWidth()I

    move-result p0

    const/4 v1, 0x1

    :goto_0
    div-int v2, v0, v1

    invoke-virtual {p1}, Lcom/moba/widget/ImageUtils$Size;->getHeight()I

    move-result v3

    if-le v2, v3, :cond_0

    div-int v2, p0, v1

    invoke-virtual {p1}, Lcom/moba/widget/ImageUtils$Size;->getWidth()I

    move-result v3

    if-le v2, v3, :cond_0

    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return v1
.end method

.method public static decodeSampledBitmapFromResource(Landroid/content/res/Resources;III)Landroid/graphics/Bitmap;
    .locals 4

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    new-instance v3, Lcom/moba/widget/ImageUtils$Size;

    invoke-direct {v3, v1, v2}, Lcom/moba/widget/ImageUtils$Size;-><init>(II)V

    new-instance v1, Lcom/moba/widget/ImageUtils$Size;

    invoke-direct {v1, p2, p3}, Lcom/moba/widget/ImageUtils$Size;-><init>(II)V

    invoke-static {v3, v1}, Lcom/moba/widget/ImageUtils;->calculateInSampleSize(Lcom/moba/widget/ImageUtils$Size;Lcom/moba/widget/ImageUtils$Size;)I

    move-result p2

    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 p2, 0x0

    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getMaxPossibleImageSize(DII)Lcom/moba/widget/ImageUtils$Size;
    .locals 4

    div-int/lit8 p2, p2, 0x4

    div-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x4

    int-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    double-to-int p2, p2

    const/4 p3, 0x1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, p0, v0

    if-lez v2, :cond_0

    move v2, p2

    goto :goto_0

    :cond_0
    int-to-double v2, p2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v3, v2

    invoke-static {p3, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_0
    cmpl-double v3, p0, v0

    if-lez v3, :cond_1

    int-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p1, p0

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p2

    :cond_1
    new-instance p0, Lcom/moba/widget/ImageUtils$Size;

    invoke-direct {p0, v2, p2}, Lcom/moba/widget/ImageUtils$Size;-><init>(II)V

    return-object p0
.end method

.method public static getMaxWidgetMemoryAllowedSizeInBytes(Landroid/content/Context;)I
    .locals 2

    new-instance v0, Lcom/moba/widget/ImageUtils$Size;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {v0, v1, p0}, Lcom/moba/widget/ImageUtils$Size;-><init>(II)V

    invoke-virtual {v0}, Lcom/moba/widget/ImageUtils$Size;->getWidth()I

    move-result p0

    mul-int/lit8 p0, p0, 0x6

    invoke-virtual {v0}, Lcom/moba/widget/ImageUtils$Size;->getHeight()I

    move-result v0

    mul-int p0, p0, v0

    return p0
.end method

.method public static resizeBitmap(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
