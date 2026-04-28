.class abstract Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;
.super Lorg/jcodec/codecs/mpeg12/FixTimestamp;
.source "TimestampUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpeg12/TimestampUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "BaseCommand"
.end annotation


# instance fields
.field private streamSelector:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/FixTimestamp;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->streamSelector:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected doWithTimestamp(IJZ)J
    .locals 2

    const-string v0, "all"

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->streamSelector:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string/jumbo v0, "video"

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->streamSelector:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->isVideo(I)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    const-string v0, "audio"

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->streamSelector:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->isAudio(I)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return-wide p2

    :cond_2
    :goto_0
    invoke-virtual {p0, p2, p3, p4}, Lorg/jcodec/codecs/mpeg12/TimestampUtil$BaseCommand;->withTimestamp(JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method protected abstract withTimestamp(JZ)J
.end method
