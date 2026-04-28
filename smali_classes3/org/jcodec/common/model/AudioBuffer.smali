.class public Lorg/jcodec/common/model/AudioBuffer;
.super Ljava/lang/Object;
.source "AudioBuffer.java"


# instance fields
.field protected data:Ljava/nio/ByteBuffer;

.field protected format:Lorg/jcodec/common/AudioFormat;

.field protected nFrames:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/common/model/AudioBuffer;->data:Ljava/nio/ByteBuffer;

    iput-object p2, p0, Lorg/jcodec/common/model/AudioBuffer;->format:Lorg/jcodec/common/AudioFormat;

    iput p3, p0, Lorg/jcodec/common/model/AudioBuffer;->nFrames:I

    return-void
.end method


# virtual methods
.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/AudioBuffer;->data:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getFormat()Lorg/jcodec/common/AudioFormat;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/model/AudioBuffer;->format:Lorg/jcodec/common/AudioFormat;

    return-object v0
.end method

.method public getNFrames()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/model/AudioBuffer;->nFrames:I

    return v0
.end method
