.class Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;
.super Ljava/lang/Object;
.source "VideoFrameConverter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "I420BufferWrapper"
.end annotation


# instance fields
.field private i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

.field private needManualRelease:Z


# direct methods
.method public constructor <init>(Lorg/webrtc/VideoFrame;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    instance-of v0, v0, Lorg/webrtc/JavaI420Buffer;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    check-cast p1, Lorg/webrtc/JavaI420Buffer;

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->needManualRelease:Z

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->needManualRelease:Z

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object p1

    invoke-interface {p1}, Lorg/webrtc/VideoFrame$Buffer;->release()V

    :goto_0
    return-void
.end method


# virtual methods
.method public getBuffer()Lorg/webrtc/VideoFrame$I420Buffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

    return-object v0
.end method

.method public release()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->i420Buffer:Lorg/webrtc/VideoFrame$I420Buffer;

    instance-of v1, v0, Lorg/webrtc/JavaI420Buffer;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter$I420BufferWrapper;->needManualRelease:Z

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->release()V

    :cond_0
    return-void
.end method
