.class public Lorg/jcodec/codecs/aac/AACUtils$AACMetadata;
.super Ljava/lang/Object;
.source "AACUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/aac/AACUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AACMetadata"
.end annotation


# instance fields
.field private format:Lorg/jcodec/common/AudioFormat;

.field private labels:[Lorg/jcodec/common/model/ChannelLabel;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/AudioFormat;[Lorg/jcodec/common/model/ChannelLabel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/aac/AACUtils$AACMetadata;->format:Lorg/jcodec/common/AudioFormat;

    iput-object p2, p0, Lorg/jcodec/codecs/aac/AACUtils$AACMetadata;->labels:[Lorg/jcodec/common/model/ChannelLabel;

    return-void
.end method


# virtual methods
.method public getFormat()Lorg/jcodec/common/AudioFormat;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/aac/AACUtils$AACMetadata;->format:Lorg/jcodec/common/AudioFormat;

    return-object v0
.end method

.method public getLabels()[Lorg/jcodec/common/model/ChannelLabel;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/aac/AACUtils$AACMetadata;->labels:[Lorg/jcodec/common/model/ChannelLabel;

    return-object v0
.end method
