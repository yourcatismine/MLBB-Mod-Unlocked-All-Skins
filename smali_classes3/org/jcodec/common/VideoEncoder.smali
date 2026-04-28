.class public abstract Lorg/jcodec/common/VideoEncoder;
.super Ljava/lang/Object;
.source "VideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
.end method

.method public abstract estimateBufferSize(Lorg/jcodec/common/model/Picture;)I
.end method

.method public abstract getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;
.end method
