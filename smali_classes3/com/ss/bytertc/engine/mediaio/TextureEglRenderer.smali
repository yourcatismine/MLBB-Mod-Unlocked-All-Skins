.class public Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;
.super Lorg/webrtc/EglRenderer;
.source "TextureEglRenderer.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "TextureEglRenderer"


# instance fields
.field private final mHasBindAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mSurfaceLifecycleCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

.field private mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private final mSurfaceTextureListenerLock:Ljava/lang/Object;

.field private volatile mTextureViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/TextureView;",
            ">;"
        }
    .end annotation
.end field

.field private final mainHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0, p1}, Lorg/webrtc/EglRenderer;-><init>(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListenerLock:Ljava/lang/Object;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mainHandler:Landroid/os/Handler;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasBindAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance p1, Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mTextureViewRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic lambda$postOnMainThreadAndLock$2(Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 4

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :try_start_0
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private postOnMainThreadAndLock(Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)Z
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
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


# virtual methods
.method public bind(Landroid/view/TextureView;Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasBindAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TextureEglRenderer"

    const-string v1, "bind"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mTextureViewRef:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceLifecycleCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    new-instance p2, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p1}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda3;-><init>(Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;Landroid/view/TextureView;)V

    invoke-direct {p0, p2}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->runOnUIThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Called bind functions multiple times!!!!!!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "TextureEglRenderer has not init!!!!!!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public init(Lorg/webrtc/EglBase$Context;[ILorg/webrtc/RendererCommon$GlDrawer;)V
    .locals 3

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TextureEglRenderer"

    const-string v1, "init"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3}, Lorg/webrtc/EglRenderer;->init(Lorg/webrtc/EglBase$Context;[ILorg/webrtc/RendererCommon$GlDrawer;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "TextureEglRenderer has already init!!!!!!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic lambda$bind$0$com-ss-bytertc-engine-mediaio-TextureEglRenderer(Landroid/view/TextureView;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->createEglSurface(Landroid/graphics/SurfaceTexture;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceLifecycleCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;->onCreated()V

    :cond_0
    invoke-virtual {p1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    return-void
.end method

.method synthetic lambda$onFrame$1$com-ss-bytertc-engine-mediaio-TextureEglRenderer(Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;)V
    .locals 0

    invoke-super {p0, p1}, Lorg/webrtc/EglRenderer;->onFrame(Lorg/webrtc/VideoFrame;)V

    invoke-virtual {p2}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->release()V

    return-void
.end method

.method public onFrame(Lorg/webrtc/VideoFrame;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasBindAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mTextureViewRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mTextureViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    if-eqz p1, :cond_3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/TextureView;->isShown()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v1

    instance-of v1, v1, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    if-eqz v1, :cond_2

    instance-of v0, v0, Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->retain()V

    new-instance v1, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, v0}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda2;-><init>(Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;Lorg/webrtc/VideoFrame;Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;)V

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->getLatch()Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->postOnMainThreadAndLock(Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v0}, Lcom/ss/bytertc/engine/mediaio/CountDownLatchI420Buffer;->release()V

    goto :goto_0

    :cond_2
    invoke-super {p0, p1}, Lorg/webrtc/EglRenderer;->onFrame(Lorg/webrtc/VideoFrame;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    invoke-static {}, Lorg/webrtc/ThreadUtils;->checkIsOnMainThread()V

    const-string v0, "TextureEglRenderer"

    const-string v1, "onSurfaceTextureAvailable"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->createEglSurface(Landroid/graphics/SurfaceTexture;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceLifecycleCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;->onCreated()V

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v1, :cond_1

    invoke-interface {v1, p1, p2, p3}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 3

    invoke-static {}, Lorg/webrtc/ThreadUtils;->checkIsOnMainThread()V

    const-string v0, "TextureEglRenderer"

    const-string v1, "onSurfaceTextureDestroyed"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v2, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p0, v2}, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->releaseEglSurface(Ljava/lang/Runnable;)V

    invoke-static {v0}, Lorg/webrtc/ThreadUtils;->awaitUninterruptibly(Ljava/util/concurrent/CountDownLatch;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceLifecycleCallback:Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/ui/VideoFrameRender$SurfaceLifecycleCallback;->onDestroy()V

    :cond_0
    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v2, :cond_1

    invoke-interface {v2, p1}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    :cond_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    const-string v0, "TextureEglRenderer"

    const-string v1, "onSurfaceTextureSizeChanged"

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v1, :cond_0

    invoke-interface {v1, p1, p2, p3}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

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

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz v1, :cond_0

    invoke-interface {v1, p1}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V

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

.method public release()V
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasInitAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TextureEglRenderer"

    const-string v3, "release"

    invoke-static {v0, v3}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lorg/webrtc/EglRenderer;->release()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mHasBindAtomic:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mTextureViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mTextureViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    :cond_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "TextureEglRenderer has not init or already released!!!!!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListenerLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lcom/ss/bytertc/engine/mediaio/TextureEglRenderer;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
