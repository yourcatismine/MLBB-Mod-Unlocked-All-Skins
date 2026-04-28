.class final Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;
.super Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;
.source "TimestampUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/jcodec/codecs/mpeg12/TimestampUtil;->main1([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$precision:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    iput p2, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;->val$precision:I

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected withTimestamp(JZ)J
    .locals 2

    long-to-double p1, p1

    iget p3, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;->val$precision:I

    int-to-double v0, p3

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    iget p3, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$3;->val$precision:I

    int-to-long v0, p3

    mul-long p1, p1, v0

    return-wide p1
.end method
