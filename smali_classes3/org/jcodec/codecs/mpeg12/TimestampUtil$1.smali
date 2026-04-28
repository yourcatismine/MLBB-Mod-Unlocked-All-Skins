.class final Lorg/jcodec/codecs/mpeg12/TimestampUtil$1;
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
.field final synthetic val$shift:J


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .locals 0

    iput-wide p2, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$1;->val$shift:J

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected withTimestamp(JZ)J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$1;->val$shift:J

    add-long/2addr p1, v0

    const-wide/16 v0, 0x0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method
