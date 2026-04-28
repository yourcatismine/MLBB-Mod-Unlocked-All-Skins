.class public interface abstract Lorg/webrtc/VideoFrame$NV12Buffer;
.super Ljava/lang/Object;
.source "VideoFrame.java"

# interfaces
.implements Lorg/webrtc/VideoFrame$Buffer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NV12Buffer"
.end annotation


# virtual methods
.method public abstract getBufferType()I
.end method

.method public abstract getDataUV()Ljava/nio/ByteBuffer;
.end method

.method public abstract getDataY()Ljava/nio/ByteBuffer;
.end method

.method public abstract getStrideUV()I
.end method

.method public abstract getStrideY()I
.end method
