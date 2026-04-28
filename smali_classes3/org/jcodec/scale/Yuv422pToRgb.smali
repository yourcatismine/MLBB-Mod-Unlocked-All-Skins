.class public Lorg/jcodec/scale/Yuv422pToRgb;
.super Ljava/lang/Object;
.source "Yuv422pToRgb.java"

# interfaces
.implements Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final YUV444toRGB888(BBB[BI)V
    .locals 2

    add-int/lit8 p0, p0, 0x70

    mul-int/lit16 p0, p0, 0x12a

    mul-int/lit16 v0, p2, 0x199

    add-int/2addr v0, p0

    add-int/lit16 v0, v0, 0x80

    shr-int/lit8 v0, v0, 0x8

    mul-int/lit8 v1, p1, 0x64

    sub-int v1, p0, v1

    mul-int/lit16 p2, p2, 0xd0

    sub-int/2addr v1, p2

    add-int/lit16 v1, v1, 0x80

    shr-int/lit8 p2, v1, 0x8

    mul-int/lit16 p1, p1, 0x204

    add-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x80

    shr-int/lit8 p0, p0, 0x8

    const/4 p1, 0x0

    const/16 v1, 0xff

    invoke-static {v0, p1, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    add-int/lit8 v0, v0, -0x80

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 v0, p4, 0x1

    invoke-static {p2, p1, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p2

    add-int/lit8 p2, p2, -0x80

    int-to-byte p2, p2

    aput-byte p2, p3, v0

    add-int/lit8 p4, p4, 0x2

    invoke-static {p0, p1, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    add-int/lit8 p0, p0, -0x80

    int-to-byte p0, p0

    aput-byte p0, p3, p4

    return-void
.end method


# virtual methods
.method public transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 12

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p1

    invoke-virtual {p2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v7

    if-ge v4, v7, :cond_1

    const/4 v7, 0x0

    :goto_1
    invoke-virtual {p2}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v8

    if-ge v7, v8, :cond_0

    aget-byte v8, v1, v5

    aget-byte v9, v2, v6

    aget-byte v10, p1, v6

    mul-int/lit8 v11, v5, 0x3

    invoke-static {v8, v9, v10, v3, v11}, Lorg/jcodec/scale/Yuv422pToRgb;->YUV444toRGB888(BBB[BI)V

    add-int/lit8 v8, v5, 0x1

    aget-byte v9, v1, v8

    aget-byte v10, v2, v6

    aget-byte v11, p1, v6

    mul-int/lit8 v8, v8, 0x3

    invoke-static {v9, v10, v11, v3, v8}, Lorg/jcodec/scale/Yuv422pToRgb;->YUV444toRGB888(BBB[BI)V

    add-int/lit8 v5, v5, 0x2

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v7, v7, 0x2

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
