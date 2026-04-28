.class public Lcom/ss/bytertc/engine/ui/VideoFrameRender;
.super Ljava/lang/Object;
.source "VideoFrameRender.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Lorg/webrtc/RendererCommon$RendererEvents;
.implements Lorg/webrtc/EglRenderer$FirstVideoFrameRenderListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;,
        Lcom/ss/bytertc/engine/ui/VideoFrameRender$FirstVideoFrameRenderListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "VideoFrameRender"


# instance fields
.field private enableFixedSize:Z

.field private final frameConverter:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;

.field private volatile mEglRenderer:Lorg/webrtc/EglRenderer;

.field private final mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mFirstFrameListenerLock:Ljava/lang/Object;

.field private final mFirstVideoFrameListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ss/bytertc/engine/ui/VideoFrameRender$FirstVideoFrameRenderListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mHasReceivedFirstFrame:Z

.field private final mHasRenderViewAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mReceiveFirstTimeStamp:J

.field private final mRenderLock:Ljava/lang/Object;

.field private final mRenderName:Ljava/lang/String;

.field private volatile mSurface:Landroid/view/Surface;

.field private final mSurfaceLifecycleCallbackCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

.field private volatile mSurfaceView:Landroid/view/SurfaceView;

.field private final mTextureProcessLock:Ljava/lang/Object;

.field private mTextureProcessLooper:Landroid/os/Looper;

.field private volatile mTextureView:Landroid/view/TextureView;

.field private rotatedFrameHeight:I

.field private rotatedFrameWidth:I

.field private surfaceHeight:I

.field private surfaceWidth:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mReceiveFirstTimeStamp:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasReceivedFirstFrame:Z

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasRenderViewAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLock:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstFrameListenerLock:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstVideoFrameListeners:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderName:Ljava/lang/String;

    new-instance p1, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;-><init>(Z)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->frameConverter:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;

    new-instance p1, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;

    invoke-direct {p1, p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$1;-><init>(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceLifecycleCallbackCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/ui/VideoFrameRender;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private createYUV([BII)Lorg/webrtc/VideoFrame$Buffer;
    .locals 11

    if-eqz p1, :cond_1

    array-length v0, p1

    if-eqz v0, :cond_1

    add-int/lit8 v0, p3, 0x1

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v1, p2, 0x1

    div-int/lit8 v9, v1, 0x2

    mul-int v1, p2, p3

    mul-int v0, v0, v9

    invoke-static {v1}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeAllocateBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeAllocateBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-static {v0}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeAllocateBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    const/4 v2, 0x0

    invoke-virtual {v4, p1, v2, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v6, p1, v1, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/2addr v1, v0

    invoke-virtual {v8, p1, v1, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    instance-of p1, p1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    if-eqz p1, :cond_0

    new-instance v10, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda3;

    invoke-direct {v10, v4, v6, v8}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda3;-><init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    move v2, p2

    move v3, p3

    move v5, p2

    move v7, v9

    invoke-static/range {v2 .. v10}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v10, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda4;

    invoke-direct {v10, v4, v6, v8}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda4;-><init>(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    move v2, p2

    move v3, p3

    move v5, p2

    move v7, v9

    invoke-static/range {v2 .. v10}, Lorg/webrtc/JavaI420Buffer;->wrap(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/lang/Runnable;)Lorg/webrtc/JavaI420Buffer;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private initSurfaceView()V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    instance-of v1, v1, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    check-cast v1, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

    iget-object v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;->bind(Landroid/view/SurfaceView;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1, p0}, Landroid/view/SurfaceView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_2
    :goto_0
    return-void
.end method

.method private initTextureView()V
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    instance-of v1, v1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    check-cast v1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    iget-object v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    iget-object v3, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceLifecycleCallbackCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    invoke-virtual {v1, v2, v3}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->bind(Landroid/view/TextureView;Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;)V

    iget-object v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->isShown()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->setLayoutAspectRatio(F)V

    :cond_1
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1, p0}, Landroid/view/TextureView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic lambda$createYUV$3(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeReleaseBuffer(Ljava/nio/ByteBuffer;)V

    invoke-static {p1}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeReleaseBuffer(Ljava/nio/ByteBuffer;)V

    invoke-static {p2}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeReleaseBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method static synthetic lambda$createYUV$4(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeReleaseBuffer(Ljava/nio/ByteBuffer;)V

    invoke-static {p1}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeReleaseBuffer(Ljava/nio/ByteBuffer;)V

    invoke-static {p2}, Lcom/ss/bytertc/engine/utils/ByteBufferUtils;->nativeReleaseBuffer(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method static synthetic lambda$renderTextureFrame$2()V
    .locals 0

    return-void
.end method

.method private notifyFristRenderCallback()V
    .locals 5

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstFrameListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstVideoFrameListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mReceiveFirstTimeStamp:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstVideoFrameListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ss/bytertc/engine/ui/VideoFrameRender$FirstVideoFrameRenderListener;

    invoke-interface {v3, v2}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$FirstVideoFrameRenderListener;->onFirstVideoFrameRender(I)V

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method private onVideoFrame(Lorg/webrtc/VideoFrame;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasReceivedFirstFrame:Z

    if-nez v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mReceiveFirstTimeStamp:J

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasReceivedFirstFrame:Z

    :cond_1
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {v1, p1}, Lorg/webrtc/EglRenderer;->onFrame(Lorg/webrtc/VideoFrame;)V

    monitor-exit v0

    return-void

    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private postOrRun(Ljava/lang/Runnable;)V
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private renderI420Frame(Ljava/nio/ByteBuffer;IIIJ)V
    .locals 2

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->frameConverter:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    instance-of v1, v1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertToJavaI420Buffer(Ljava/nio/ByteBuffer;IIZ)Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertToJavaI420Buffer(Ljava/nio/ByteBuffer;IIZ)Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    new-instance p2, Lorg/webrtc/VideoFrame;

    invoke-direct {p2, p1, p4, p5, p6}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->onVideoFrame(Lorg/webrtc/VideoFrame;)V

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->release()V

    :cond_1
    return-void
.end method

.method private renderI420Frame([BIIIJ)V
    .locals 2

    if-eqz p1, :cond_1

    array-length v0, p1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->frameConverter:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    instance-of v1, v1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertToJavaI420Buffer([BIIZ)Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertToJavaI420Buffer([BIIZ)Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    new-instance p2, Lorg/webrtc/VideoFrame;

    invoke-direct {p2, p1, p4, p5, p6}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->onVideoFrame(Lorg/webrtc/VideoFrame;)V

    invoke-virtual {p2}, Lorg/webrtc/VideoFrame;->release()V

    :cond_1
    return-void
.end method

.method private renderTextureFrame(ILorg/webrtc/VideoFrame$TextureBuffer$Type;IIIJ[FLandroid/os/Looper;)V
    .locals 10

    invoke-static/range {p8 .. p8}, Lorg/webrtc/RendererCommon;->convertMatrixToAndroidGraphicsMatrix([F)Landroid/graphics/Matrix;

    move-result-object v5

    new-instance v9, Lorg/webrtc/TextureBufferImpl;

    new-instance v6, Landroid/os/Handler;

    move-object/from16 v0, p9

    invoke-direct {v6, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v7, Lorg/webrtc/YuvConverter;

    invoke-direct {v7}, Lorg/webrtc/YuvConverter;-><init>()V

    new-instance v8, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda0;-><init>()V

    move-object v0, v9

    move v1, p3

    move v2, p4

    move-object v3, p2

    move v4, p1

    invoke-direct/range {v0 .. v8}, Lorg/webrtc/TextureBufferImpl;-><init>(IILorg/webrtc/VideoFrame$TextureBuffer$Type;ILandroid/graphics/Matrix;Landroid/os/Handler;Lorg/webrtc/YuvConverter;Ljava/lang/Runnable;)V

    new-instance v0, Lorg/webrtc/VideoFrame;

    move v1, p5

    move-wide/from16 v2, p6

    invoke-direct {v0, v9, p5, v2, v3}, Lorg/webrtc/VideoFrame;-><init>(Lorg/webrtc/VideoFrame$Buffer;IJ)V

    move-object v1, p0

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->onVideoFrame(Lorg/webrtc/VideoFrame;)V

    invoke-virtual {v0}, Lorg/webrtc/VideoFrame;->release()V

    return-void
.end method

.method private runOnUIThread(Ljava/lang/Runnable;)V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private updateSurfaceSize()V
    .locals 5

    invoke-static {}, Lorg/webrtc/ThreadUtils;->checkIsOnMainThread()V

    iget-boolean v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->enableFixedSize:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameWidth:I

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameHeight:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameWidth:I

    int-to-float v2, v1

    iget v3, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameHeight:I

    int-to-float v4, v3

    div-float/2addr v2, v4

    cmpl-float v2, v2, v0

    if-lez v2, :cond_0

    int-to-float v1, v3

    mul-float v1, v1, v0

    float-to-int v1, v1

    goto :goto_0

    :cond_0
    int-to-float v2, v1

    div-float/2addr v2, v0

    float-to-int v3, v2

    :goto_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHeight()I

    move-result v1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "updateSurfaceSize. Layout size: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v3}, Landroid/view/SurfaceView;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v4}, Landroid/view/SurfaceView;->getHeight()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", frame size: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameWidth:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameHeight:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", requested surface size: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", old surface size: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceWidth:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VideoFrameRender"

    invoke-static {v3, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceWidth:I

    if-ne v0, v2, :cond_1

    iget v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceHeight:I

    if-eq v1, v2, :cond_3

    :cond_1
    iput v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceWidth:I

    iput v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceHeight:I

    iget-object v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v2}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceHeight:I

    iput v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->surfaceWidth:I

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->setSizeFromLayout()V

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public consumeByteArrayFrame([BLjava/nio/ByteBuffer;IIIIJ)V
    .locals 7

    sget-object p2, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value()I

    move-result p2

    if-eq p3, p2, :cond_0

    return-void

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v2, p4

    move v3, p5

    move v4, p6

    move-wide v5, p7

    invoke-direct/range {v0 .. v6}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->renderI420Frame([BIIIJ)V

    return-void
.end method

.method public consumeByteBufferFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIIJ)V
    .locals 7

    sget-object p2, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value()I

    move-result p2

    if-eq p3, p2, :cond_0

    return-void

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move v2, p4

    move v3, p5

    move v4, p6

    move-wide v5, p7

    invoke-direct/range {v0 .. v6}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->renderI420Frame(Ljava/nio/ByteBuffer;IIIJ)V

    return-void
.end method

.method public consumeTextureFrame(ILjava/nio/ByteBuffer;IIIIJ[F)V
    .locals 13

    move-object v11, p0

    sget-object v0, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->value()I

    move-result v0

    move/from16 v1, p3

    if-eq v1, v0, :cond_0

    return-void

    :cond_0
    iget-object v12, v11, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLock:Ljava/lang/Object;

    monitor-enter v12

    :try_start_0
    iget-object v0, v11, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLooper:Landroid/os/Looper;

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, v11, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLooper:Landroid/os/Looper;

    :cond_1
    sget-object v3, Lorg/webrtc/VideoFrame$TextureBuffer$Type;->RGB:Lorg/webrtc/VideoFrame$TextureBuffer$Type;

    iget-object v10, v11, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLooper:Landroid/os/Looper;

    move-object v1, p0

    move v2, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-wide/from16 v7, p7

    move-object/from16 v9, p9

    invoke-direct/range {v1 .. v10}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->renderTextureFrame(ILorg/webrtc/VideoFrame$TextureBuffer$Type;IIIJ[FLandroid/os/Looper;)V

    monitor-exit v12

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public consumeVideoFrame(Lcom/ss/bytertc/engine/video/VideoFrame;)V
    .locals 2

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getFrameType()Lcom/ss/bytertc/engine/data/VideoFrameType;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoFrameType;->kVideoFrameTypeGLTexture:Lcom/ss/bytertc/engine/data/VideoFrameType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLooper:Landroid/os/Looper;

    invoke-static {p1, v0}, Lcom/ss/bytertc/engine/video/converter/WebRTCConverter;->convertByteTexFrame2WebrtcTexFrame(Lcom/ss/bytertc/engine/video/VideoFrame;Landroid/os/Looper;)Lorg/webrtc/VideoFrame;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/ss/bytertc/engine/video/VideoFrame;->getPixelFormat()Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    move-result-object v0

    sget-object v1, Lcom/ss/bytertc/engine/data/VideoPixelFormat;->kVideoPixelFormatI420:Lcom/ss/bytertc/engine/data/VideoPixelFormat;

    if-ne v0, v1, :cond_1

    invoke-static {p1}, Lcom/ss/bytertc/engine/video/converter/WebRTCConverter;->convertByteI420Frame2WebrtcI420Frame(Lcom/ss/bytertc/engine/video/VideoFrame;)Lorg/webrtc/VideoFrame;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->onVideoFrame(Lorg/webrtc/VideoFrame;)V

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->release()V

    :cond_2
    return-void
.end method

.method public consumeYUVByteArrayFrame([B[B[BIIIIIIJLjava/nio/ByteBuffer;)V
    .locals 17

    move-object/from16 v7, p0

    iget-object v8, v7, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->frameConverter:Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move/from16 v12, p4

    move/from16 v13, p5

    move/from16 v14, p6

    move/from16 v15, p7

    move/from16 v16, p8

    invoke-virtual/range {v8 .. v16}, Lcom/ss/bytertc/engine/adapter/VideoFrameConverter;->convertRawYUV2ByteArray([B[B[BIIIII)Ljava/nio/ByteBuffer;

    move-result-object v1

    move-object/from16 v0, p0

    move/from16 v2, p7

    move/from16 v3, p8

    move/from16 v4, p9

    move-wide/from16 v5, p10

    invoke-direct/range {v0 .. v6}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->renderI420Frame(Ljava/nio/ByteBuffer;IIIJ)V

    return-void
.end method

.method public disableFpsReduction()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {v1}, Lorg/webrtc/EglRenderer;->disableFpsReduction()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public init(Lorg/webrtc/EglBase$Context;)V
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurface:Landroid/view/Surface;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    iput v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameWidth:I

    iput v2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameHeight:I

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    instance-of v1, v1, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

    if-eqz v1, :cond_1

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/ui/VideoFrameRender;Lorg/webrtc/EglBase$Context;)V

    invoke-static {v1, v2}, Lorg/webrtc/ThreadUtils;->invokeAtFrontUninterruptibly(Landroid/os/Handler;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    sget-object v2, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    new-instance v3, Lorg/webrtc/GlRectDrawer;

    invoke-direct {v3}, Lorg/webrtc/GlRectDrawer;-><init>()V

    invoke-virtual {v1, p1, v2, v3}, Lorg/webrtc/EglRenderer;->init(Lorg/webrtc/EglBase$Context;[ILorg/webrtc/RendererCommon$GlDrawer;)V

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Already initialized"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic lambda$init$0$com-ss-bytertc-engine-ui-VideoFrameRender(Lorg/webrtc/EglBase$Context;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    sget-object v1, Lorg/webrtc/EglBase;->CONFIG_PLAIN:[I

    new-instance v2, Lorg/webrtc/GlRectDrawer;

    invoke-direct {v2}, Lorg/webrtc/GlRectDrawer;-><init>()V

    invoke-virtual {v0, p1, v1, v2}, Lorg/webrtc/EglRenderer;->init(Lorg/webrtc/EglBase$Context;[ILorg/webrtc/RendererCommon$GlDrawer;)V

    return-void
.end method

.method synthetic lambda$onFrameResolutionChanged$1$com-ss-bytertc-engine-ui-VideoFrameRender(II)V
    .locals 0

    iput p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameWidth:I

    iput p2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->rotatedFrameHeight:I

    return-void
.end method

.method public onDispose()V
    .locals 5

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {v1}, Lorg/webrtc/EglRenderer;->release()V

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    move-object v4, v3

    check-cast v4, Landroid/view/Surface;

    invoke-virtual {v1, v3}, Lorg/webrtc/EglRenderer;->createEglSurface(Landroid/view/Surface;)V

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v1, p0}, Landroid/view/SurfaceView;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1, v3}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v1, p0}, Landroid/view/TextureView;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstFrameListenerLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstVideoFrameListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Try to dispose an not initialized VideoFrameRender"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onFirstFrameRendered()V
    .locals 0

    return-void
.end method

.method public onFirstVideoFrameRender()V
    .locals 0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->notifyFristRenderCallback()V

    return-void
.end method

.method public onFrameResolutionChanged(III)V
    .locals 2

    const/16 v0, 0xb4

    if-eqz p3, :cond_1

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, p2

    goto :goto_1

    :cond_1
    :goto_0
    move v1, p1

    :goto_1
    if-eqz p3, :cond_2

    if-ne p3, v0, :cond_3

    :cond_2
    move p1, p2

    :cond_3
    new-instance p2, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, v1, p1}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$$ExternalSyntheticLambda1;-><init>(Lcom/ss/bytertc/engine/ui/VideoFrameRender;II)V

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->postOrRun(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    invoke-static {}, Lorg/webrtc/ThreadUtils;->checkIsOnMainThread()V

    iget-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object p6, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-eqz p6, :cond_0

    iget-object p6, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    sub-int/2addr p4, p2

    int-to-float p2, p4

    sub-int/2addr p5, p3

    int-to-float p3, p5

    div-float/2addr p2, p3

    invoke-virtual {p6, p2}, Lorg/webrtc/EglRenderer;->setLayoutAspectRatio(F)V

    :cond_0
    iget-object p2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz p2, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->updateSurfaceSize()V

    :cond_1
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public onStart()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasRenderViewAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->initTextureView()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->initSurfaceView()V

    :cond_2
    :goto_0
    return-void
.end method

.method public release()V
    .locals 0

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->onDispose()V

    return-void
.end method

.method public setEnableHardwareScaler(Z)V
    .locals 0

    invoke-static {}, Lorg/webrtc/ThreadUtils;->checkIsOnMainThread()V

    iput-boolean p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->enableFixedSize:Z

    iget-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->updateSurfaceSize()V

    :cond_0
    return-void
.end method

.method public setFpsReduction(F)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {v1, p1}, Lorg/webrtc/EglRenderer;->setFpsReduction(F)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setFristVideoFrameRenderListener(Lcom/ss/bytertc/engine/ui/VideoFrameRender$FirstVideoFrameRenderListener;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstFrameListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mFirstVideoFrameListeners:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setMirror(Z)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {v1, p1}, Lorg/webrtc/EglRenderer;->setMirror(Z)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setProcessTextureLopper(Landroid/os/Looper;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureProcessLooper:Landroid/os/Looper;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setRenderView(Landroid/view/Surface;)V
    .locals 5

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasRenderViewAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurface:Landroid/view/Surface;

    new-instance v3, Lorg/webrtc/EglRenderer;

    iget-object v4, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderName:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/webrtc/EglRenderer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lorg/webrtc/EglRenderer;->createEglSurface(Landroid/view/Surface;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public setRenderView(Landroid/view/SurfaceView;Landroid/view/SurfaceHolder$Callback;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasRenderViewAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceView:Landroid/view/SurfaceView;

    iget-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    new-instance v0, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderName:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;->setSurfaceHolderCallback(Landroid/view/SurfaceHolder$Callback;)V

    iget-object p2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mSurfaceLifecycleCallbackCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    invoke-virtual {v0, p2}, Lcom/ss/bytertc/engine/mediaio/SurfaceEglRender;->setSurfaceLifecycleLisenter(Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    iget-object p2, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {p2, p0}, Lorg/webrtc/EglRenderer;->addFristFrameListener(Lorg/webrtc/EglRenderer$FirstVideoFrameRenderListener;)V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_1
    :goto_0
    return-void
.end method

.method public setRenderView(Landroid/view/TextureView;Landroid/view/TextureView$SurfaceTextureListener;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglSurfaceCreatedAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mHasRenderViewAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mTextureView:Landroid/view/TextureView;

    new-instance p1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderName:Ljava/lang/String;

    invoke-direct {p1, v1}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    iget-object p1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {p1, p0}, Lorg/webrtc/EglRenderer;->addFristFrameListener(Lorg/webrtc/EglRenderer$FirstVideoFrameRenderListener;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public setScalingType(Lorg/webrtc/RendererCommon$ScalingType;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mRenderLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ss/bytertc/engine/ui/VideoFrameRender;->mEglRenderer:Lorg/webrtc/EglRenderer;

    invoke-virtual {v1, p1}, Lorg/webrtc/EglRenderer;->setRenderModel(Lorg/webrtc/RendererCommon$ScalingType;)V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
