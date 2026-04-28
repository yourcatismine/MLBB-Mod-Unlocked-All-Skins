.class public Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;
.super Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;
.source "MPSUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AACAudioDescriptor"
.end annotation


# instance fields
.field private channel:I

.field private flags:I

.field private profile:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;-><init>()V

    return-void
.end method


# virtual methods
.method public getChannel()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;->channel:I

    return v0
.end method

.method public getFlags()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;->flags:I

    return v0
.end method

.method public getProfile()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;->profile:I

    return v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-super {p0, p1}, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;->parse(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;->profile:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;->channel:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lorg/jcodec/containers/mps/MPSUtils$AACAudioDescriptor;->flags:I

    return-void
.end method
