.class public abstract Lcom/ss/bytertc/engine/video/VideoFrame;
.super Ljava/lang/Object;
.source "VideoFrame.java"


# instance fields
.field private final refCount:Lcom/ss/bytertc/engine/mediaio/RefObject;

.field private userReleaseCallback:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->userReleaseCallback:Ljava/lang/Runnable;

    new-instance v0, Lcom/ss/bytertc/engine/mediaio/RefObject;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoFrame$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ss/bytertc/engine/video/VideoFrame$$ExternalSyntheticLambda0;-><init>(Lcom/ss/bytertc/engine/video/VideoFrame;)V

    invoke-direct {v0, v1}, Lcom/ss/bytertc/engine/mediaio/RefObject;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->refCount:Lcom/ss/bytertc/engine/mediaio/RefObject;

    return-void
.end method


# virtual methods
.method public abstract getColorSpace()Lcom/ss/bytertc/engine/data/ColorSpace;
.end method

.method public abstract getEGLContext()Landroid/opengl/EGLContext;
.end method

.method public abstract getExternalDataInfo()Ljava/nio/ByteBuffer;
.end method

.method public abstract getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;
.end method

.method public abstract getHeight()I
.end method

.method public abstract getNumberOfPlanes()I
.end method

.method public abstract getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;
.end method

.method public abstract getPlaneData(I)Ljava/nio/ByteBuffer;
.end method

.method public abstract getPlaneLineSize(I)I
.end method

.method public abstract getRotation()Lcom/ss/bytertc/engine/data/VideoRotation;
.end method

.method public abstract getSupplementaryInfo()Ljava/nio/ByteBuffer;
.end method

.method public abstract getTextureID()I
.end method

.method public abstract getTextureMatrix()[F
.end method

.method public abstract getTimeStampUs()J
.end method

.method public abstract getWidth()I
.end method

.method public declared-synchronized hasReleaseCallback()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->userReleaseCallback:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method synthetic lambda$new$0$com-ss-bytertc-engine-video-VideoFrame()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->userReleaseCallback:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->refCount:Lcom/ss/bytertc/engine/mediaio/RefObject;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/mediaio/RefObject;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized retain()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->refCount:Lcom/ss/bytertc/engine/mediaio/RefObject;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/mediaio/RefObject;->retain()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized setReleaseCallback(Ljava/lang/Runnable;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/video/VideoFrame;->userReleaseCallback:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
