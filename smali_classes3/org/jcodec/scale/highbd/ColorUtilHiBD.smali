.class public Lorg/jcodec/scale/highbd/ColorUtilHiBD;
.super Ljava/lang/Object;
.source "ColorUtilHiBD.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;
    }
.end annotation


# static fields
.field private static map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/jcodec/common/model/ColorSpace;",
            "Ljava/util/Map<",
            "Lorg/jcodec/common/model/ColorSpace;",
            "Lorg/jcodec/scale/highbd/TransformHiBD;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/RgbToYuv420pHiBD;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/RgbToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/RgbToYuv420jHiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/RgbToYuv420jHiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/RgbToYuv422pHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/RgbToYuv422pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422_10:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/RgbToYuv422pHiBD;

    const/4 v4, 0x2

    invoke-direct {v2, v4, v3}, Lorg/jcodec/scale/highbd/RgbToYuv422pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv420pToRgbHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv420pToRgbHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422_10:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;

    invoke-direct {v2, v3, v4}, Lorg/jcodec/scale/highbd/Yuv420pToYuv422pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToRgbHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv422pToRgbHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToYuv420pHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv422pToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToYuv420jHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv422pToYuv420jHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422_10:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToRgbHiBD;

    invoke-direct {v2, v4, v3}, Lorg/jcodec/scale/highbd/Yuv422pToRgbHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToYuv420pHiBD;

    invoke-direct {v2, v3, v4}, Lorg/jcodec/scale/highbd/Yuv422pToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToYuv420jHiBD;

    invoke-direct {v2, v3, v4}, Lorg/jcodec/scale/highbd/Yuv422pToYuv420jHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV422_10:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444pToRgb;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv444pToRgb;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444pToYuv420pHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv444pToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV444_10:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444pToRgb;

    invoke-direct {v2, v4, v3}, Lorg/jcodec/scale/highbd/Yuv444pToRgb;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444pToYuv420pHiBD;

    invoke-direct {v2, v3, v4}, Lorg/jcodec/scale/highbd/Yuv444pToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV444_10:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/Yuv420jToRgbHiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv420jToYuv420HiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/Yuv420jToYuv420HiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV422J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422jToRgbHiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/Yuv422jToRgbHiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422jToYuv420pHiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/Yuv422jToYuv420pHiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv422pToYuv420pHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv422pToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV422J:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV444J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/ColorUtilHiBD$Idential;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444jToRgbHiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/Yuv444jToRgbHiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;

    invoke-direct {v2}, Lorg/jcodec/scale/highbd/Yuv444jToYuv420pHiBD;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    new-instance v2, Lorg/jcodec/scale/highbd/Yuv444pToYuv420pHiBD;

    invoke-direct {v2, v3, v3}, Lorg/jcodec/scale/highbd/Yuv444pToYuv420pHiBD;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV444J:Lorg/jcodec/common/model/ColorSpace;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/highbd/TransformHiBD;
    .locals 1

    sget-object v0, Lorg/jcodec/scale/highbd/ColorUtilHiBD;->map:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/scale/highbd/TransformHiBD;

    :goto_0
    return-object p0
.end method
