.class public Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;
.super Ljava/lang/Object;
.source "VideoSinkAdapter.java"

# interfaces
.implements Lcom/ss/bytertc/engine/video/IVideoSink;


# instance fields
.field private mBridgedOldSink:Lcom/ss/bytertc/engine/mediaio/IVideoSink;

.field private mDirectPush:Z

.field private mInitialized:Z

.field private mSink:Lcom/ss/bytertc/engine/video/IVideoSink;

.field private mStarted:Z

.field private mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/mediaio/IVideoSink;Lcom/ss/bytertc/engine/adapter/VideoSinkTask;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mSink:Lcom/ss/bytertc/engine/video/IVideoSink;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mInitialized:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mStarted:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mDirectPush:Z

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mBridgedOldSink:Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    iput-object p2, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/video/IVideoSink;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mInitialized:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mStarted:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mDirectPush:Z

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mSink:Lcom/ss/bytertc/engine/video/IVideoSink;

    return-void
.end method

.method public constructor <init>(Lcom/ss/bytertc/engine/video/IVideoSink;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mInitialized:Z

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mStarted:Z

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mSink:Lcom/ss/bytertc/engine/video/IVideoSink;

    iput-boolean p2, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mDirectPush:Z

    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;)Lcom/ss/bytertc/engine/mediaio/IVideoSink;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mBridgedOldSink:Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    return-object p0
.end method


# virtual methods
.method public getRenderElapse()I
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mSink:Lcom/ss/bytertc/engine/video/IVideoSink;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/video/IVideoSink;->getRenderElapse()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mSink:Lcom/ss/bytertc/engine/video/IVideoSink;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/video/IVideoSink;->onFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mBridgedOldSink:Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->consumeVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    :cond_1
    :goto_0
    return-void
.end method

.method onVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->onFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    return-void
.end method

.method public release()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mBridgedOldSink:Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->mVideoSinkTask:Lcom/ss/bytertc/engine/adapter/VideoSinkTask;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;

    invoke-direct {v1, p0}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;-><init>(Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;)V

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/adapter/VideoSinkTask;->post(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
