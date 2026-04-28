.class public Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;
.super Ljava/lang/Object;
.source "Yuv444jToYuv420pHiBD.java"

# interfaces
.implements Lorg/jcodec/scale/highbd/TransformHiBD;


# static fields
.field public static Y_COEFF:I = 0x1c00


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private copyAvg([I[III)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    shr-int/lit8 v4, p4, 0x1

    if-ge v1, v4, :cond_1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, p3, :cond_0

    aget v5, p1, v2

    add-int/lit8 v5, v5, -0x80

    sget v6, Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;->Y_COEFF:I

    mul-int v5, v5, v6

    shr-int/lit8 v5, v5, 0xd

    add-int/lit16 v5, v5, 0x80

    add-int/lit8 v7, v2, 0x1

    aget v7, p1, v7

    add-int/lit8 v7, v7, -0x80

    mul-int v7, v7, v6

    shr-int/lit8 v7, v7, 0xd

    add-int/lit16 v7, v7, 0x80

    add-int v8, v2, p3

    aget v9, p1, v8

    add-int/lit8 v9, v9, -0x80

    mul-int v9, v9, v6

    shr-int/lit8 v9, v9, 0xd

    add-int/lit16 v9, v9, 0x80

    add-int/lit8 v8, v8, 0x1

    aget v8, p1, v8

    add-int/lit8 v8, v8, -0x80

    mul-int v8, v8, v6

    shr-int/lit8 v6, v8, 0xd

    add-int/lit16 v6, v6, 0x80

    add-int/2addr v5, v7

    add-int/2addr v5, v9

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x2

    shr-int/lit8 v5, v5, 0x2

    aput v5, p2, v3

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_0
    add-int/2addr v2, p3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/PictureHiBD;Lorg/jcodec/common/model/PictureHiBD;)V
    .locals 6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v1

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneHeight(I)I

    move-result v5

    mul-int v4, v4, v5

    if-ge v3, v4, :cond_0

    aget v4, v1, v3

    sget v5, Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;->Y_COEFF:I

    mul-int v4, v4, v5

    shr-int/lit8 v4, v4, 0xd

    add-int/lit8 v4, v4, 0x10

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v1

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v2

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneWidth(I)I

    move-result v3

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneHeight(I)I

    move-result v0

    invoke-direct {p0, v1, v2, v3, v0}, Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;->copyAvg([I[III)V

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object v1

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneData(I)[I

    move-result-object p2

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneWidth(I)I

    move-result v2

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/PictureHiBD;->getPlaneHeight(I)I

    move-result p1

    invoke-direct {p0, v1, p2, v2, p1}, Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;->copyAvg([I[III)V

    return-void
.end method
