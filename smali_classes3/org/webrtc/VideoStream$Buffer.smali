.class public interface abstract Lorg/webrtc/VideoStream$Buffer;
.super Ljava/lang/Object;
.source "VideoStream.java"

# interfaces
.implements Lorg/webrtc/RefCounted;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Buffer"
.end annotation


# virtual methods
.method public abstract getData()Ljava/nio/ByteBuffer;
.end method

.method public abstract getDataSize()I
.end method

.method public abstract release()V
.end method

.method public abstract retain()V
.end method
