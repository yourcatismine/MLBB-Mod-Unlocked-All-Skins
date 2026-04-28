.class public Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;
.super Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;
.source "MPSUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioStreamDescriptor"
.end annotation


# instance fields
.field private freeFormatFlag:I

.field private id:I

.field private layer:I

.field private variableRateAudioIndicator:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;-><init>()V

    return-void
.end method


# virtual methods
.method public getFreeFormatFlag()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->freeFormatFlag:I

    return v0
.end method

.method public getId()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->id:I

    return v0
.end method

.method public getLayer()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->layer:I

    return v0
.end method

.method public getVariableRateAudioIndicator()I
    .locals 1

    iget v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->variableRateAudioIndicator:I

    return v0
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-super {p0, p1}, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;->parse(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    shr-int/lit8 v0, p1, 0x7

    and-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->freeFormatFlag:I

    shr-int/lit8 v0, p1, 0x6

    and-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->id:I

    shr-int/lit8 v0, p1, 0x5

    and-int/lit8 v0, v0, 0x3

    iput v0, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->layer:I

    shr-int/lit8 p1, p1, 0x3

    and-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mps/MPSUtils$AudioStreamDescriptor;->variableRateAudioIndicator:I

    return-void
.end method
