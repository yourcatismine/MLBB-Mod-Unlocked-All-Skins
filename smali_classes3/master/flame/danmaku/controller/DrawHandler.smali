.class public Lmaster/flame/danmaku/controller/DrawHandler;
.super Landroid/os/Handler;
.source "DrawHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmaster/flame/danmaku/controller/DrawHandler$Callback;,
        Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;
    }
.end annotation


# static fields
.field private static final CLEAR_DANMAKUS_ON_SCREEN:I = 0xd

.field private static final FORCE_RENDER:I = 0xe

.field private static final HIDE_DANMAKUS:I = 0x9

.field private static final INDEFINITE_TIME:J = 0x989680L

.field private static final MAX_RECORD_SIZE:I = 0x1f4

.field private static final NOTIFY_DISP_SIZE_CHANGED:I = 0xa

.field private static final NOTIFY_RENDERING:I = 0xb

.field private static final PAUSE:I = 0x7

.field public static final PREPARE:I = 0x5

.field private static final QUIT:I = 0x6

.field public static final RESUME:I = 0x3

.field public static final SEEK_POS:I = 0x4

.field private static final SHOW_DANMAKUS:I = 0x8

.field public static final START:I = 0x1

.field public static final UPDATE:I = 0x2

.field private static final UPDATE_WHEN_PAUSED:I = 0xc


# instance fields
.field public drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

.field private mCallback:Lmaster/flame/danmaku/controller/DrawHandler$Callback;

.field private mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

.field private mCordonTime:J

.field private mCordonTime2:J

.field private mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

.field private mDanmakusVisible:Z

.field private mDesireSeekingTime:J

.field private mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

.field private mDrawTimes:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mFrameCallback:Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;

.field private mFrameUpdateRate:J

.field private mIdleSleep:Z

.field private mInSeekingAction:Z

.field private mInSyncAction:Z

.field private mInWaitingState:Z

.field private mLastDeltaTime:J

.field private mNonBlockModeEnable:Z

.field private mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

.field private mReady:Z

.field private mRemainingTime:J

.field private final mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

.field private mThread:Lmaster/flame/danmaku/controller/UpdateThread;

.field private mThresholdTime:J

.field private mTimeBase:J

.field private mUpdateInSeparateThread:Z

.field private pausedPosition:J

.field private quitFlag:Z

.field private timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Lmaster/flame/danmaku/controller/IDanmakuViewController;Z)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    new-instance v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    const-wide/16 v0, 0x1e

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime:J

    const-wide/16 v0, 0x3c

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime2:J

    const-wide/16 v0, 0x10

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    invoke-static {}, Ltv/cjump/jni/DeviceUtils;->isProblemBoxDevice()Z

    move-result v0

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mIdleSleep:Z

    invoke-direct {p0, p2}, Lmaster/flame/danmaku/controller/DrawHandler;->bindView(Lmaster/flame/danmaku/controller/IDanmakuViewController;)V

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->showDanmakus(Ljava/lang/Long;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->hideDanmakus(Z)J

    :goto_0
    iput-boolean p3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    return-void
.end method

.method static synthetic access$0(Lmaster/flame/danmaku/controller/DrawHandler;J)V
    .locals 0

    iput-wide p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    return-void
.end method

.method static synthetic access$1(Lmaster/flame/danmaku/controller/DrawHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mReady:Z

    return-void
.end method

.method static synthetic access$10(Lmaster/flame/danmaku/controller/DrawHandler;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$11(Lmaster/flame/danmaku/controller/DrawHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    return p0
.end method

.method static synthetic access$12(Lmaster/flame/danmaku/controller/DrawHandler;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lmaster/flame/danmaku/controller/DrawHandler;->waitRendering(J)V

    return-void
.end method

.method static synthetic access$13(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    return-object p0
.end method

.method static synthetic access$14(Lmaster/flame/danmaku/controller/DrawHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mIdleSleep:Z

    return p0
.end method

.method static synthetic access$15(Lmaster/flame/danmaku/controller/DrawHandler;)V
    .locals 0

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->notifyRendering()V

    return-void
.end method

.method static synthetic access$16(Lmaster/flame/danmaku/controller/DrawHandler;)V
    .locals 0

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->initRenderingConfigs()V

    return-void
.end method

.method static synthetic access$17(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    return-object p0
.end method

.method static synthetic access$18(Lmaster/flame/danmaku/controller/DrawHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    return p0
.end method

.method static synthetic access$19(Lmaster/flame/danmaku/controller/DrawHandler;)V
    .locals 0

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->redrawIfNeeded()V

    return-void
.end method

.method static synthetic access$2(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/DrawHandler$Callback;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCallback:Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    return-object p0
.end method

.method static synthetic access$3(Lmaster/flame/danmaku/controller/DrawHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    return p0
.end method

.method static synthetic access$4(Lmaster/flame/danmaku/controller/DrawHandler;)J
    .locals 2

    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    return-wide v0
.end method

.method static synthetic access$5(Lmaster/flame/danmaku/controller/DrawHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mNonBlockModeEnable:Z

    return p0
.end method

.method static synthetic access$6(Lmaster/flame/danmaku/controller/DrawHandler;J)J
    .locals 0

    invoke-direct {p0, p1, p2}, Lmaster/flame/danmaku/controller/DrawHandler;->syncTimer(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$7(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/controller/IDanmakuViewController;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    return-object p0
.end method

.method static synthetic access$8(Lmaster/flame/danmaku/controller/DrawHandler;)J
    .locals 2

    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime2:J

    return-wide v0
.end method

.method static synthetic access$9(Lmaster/flame/danmaku/controller/DrawHandler;)Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    return-object p0
.end method

.method private bindView(Lmaster/flame/danmaku/controller/IDanmakuViewController;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    return-void
.end method

.method private createDrawTask(ZLmaster/flame/danmaku/danmaku/model/DanmakuTimer;Landroid/content/Context;IIZLmaster/flame/danmaku/controller/IDrawTask$TaskListener;)Lmaster/flame/danmaku/controller/IDrawTask;
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->getDisplayer()Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-virtual {v0, p4, p5}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->setSize(II)V

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget-object p4, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    iget p5, p3, Landroid/util/DisplayMetrics;->density:F

    iget v0, p3, Landroid/util/DisplayMetrics;->densityDpi:I

    iget p3, p3, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-virtual {p4, p5, v0, p3}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->setDensities(FIF)V

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    iget-object p4, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget p4, p4, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->scaleTextSize:F

    invoke-virtual {p3, p4}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->resetSlopPixel(F)V

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-virtual {p3, p6}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->setHardwareAccelerated(Z)V

    if-eqz p1, :cond_0

    new-instance p1, Lmaster/flame/danmaku/controller/CacheManagingDrawTask;

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-direct {p1, p2, p3, p7}, Lmaster/flame/danmaku/controller/CacheManagingDrawTask;-><init>(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;)V

    goto :goto_0

    :cond_0
    new-instance p1, Lmaster/flame/danmaku/controller/DrawTask;

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-direct {p1, p2, p3, p7}, Lmaster/flame/danmaku/controller/DrawTask;-><init>(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;)V

    :goto_0
    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    invoke-interface {p1, p2}, Lmaster/flame/danmaku/controller/IDrawTask;->setParser(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;)V

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDrawTask;->prepare()V

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const/16 p3, 0xa

    invoke-virtual {p0, p3, p2}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    return-object p1
.end method

.method private declared-synchronized getAverageRenderingTime()J
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v1, 0x0

    if-gtz v0, :cond_0

    monitor-exit p0

    return-wide v1

    :cond_0
    :try_start_1
    iget-object v3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    iget-object v4, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->peekLast()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v3, :cond_2

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v1, v3

    int-to-long v3, v0

    div-long/2addr v1, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-wide v1

    :cond_2
    :goto_0
    monitor-exit p0

    return-wide v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private initRenderingConfigs()V
    .locals 8

    const-wide/16 v0, 0x10

    long-to-float v2, v0

    const/high16 v3, 0x40200000    # 2.5f

    mul-float v2, v2, v3

    float-to-long v4, v2

    const-wide/16 v6, 0x21

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime:J

    long-to-float v2, v4

    mul-float v2, v2, v3

    float-to-long v2, v2

    iput-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime2:J

    const-wide/16 v2, 0xf

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    const-wide/16 v2, 0x3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mThresholdTime:J

    return-void
.end method

.method private notifyRendering()V
    .locals 2

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDrawTask;->requestClear()V

    :cond_1
    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mUpdateInSeparateThread:Z

    if-eqz v0, :cond_2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    monitor-enter v0

    :try_start_1
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :cond_2
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    return-void
.end method

.method private prepare(Ljava/lang/Runnable;)V
    .locals 9

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-nez v0, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->isDanmakuDrawingCacheEnabled()Z

    move-result v2

    iget-object v3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->getViewWidth()I

    move-result v5

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->getViewHeight()I

    move-result v6

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->isHardwareAccelerated()Z

    move-result v7

    new-instance v8, Lmaster/flame/danmaku/controller/DrawHandler$3;

    invoke-direct {v8, p0, p1}, Lmaster/flame/danmaku/controller/DrawHandler$3;-><init>(Lmaster/flame/danmaku/controller/DrawHandler;Ljava/lang/Runnable;)V

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lmaster/flame/danmaku/controller/DrawHandler;->createDrawTask(ZLmaster/flame/danmaku/danmaku/model/DanmakuTimer;Landroid/content/Context;IIZLmaster/flame/danmaku/controller/IDrawTask$TaskListener;)Lmaster/flame/danmaku/controller/IDrawTask;

    move-result-object p1

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method private declared-synchronized quitUpdateThread()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mThread:Lmaster/flame/danmaku/controller/UpdateThread;

    const/4 v1, 0x0

    iput-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mThread:Lmaster/flame/danmaku/controller/UpdateThread;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Lmaster/flame/danmaku/controller/UpdateThread;->quit()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-wide/16 v1, 0x7d0

    :try_start_3
    invoke-virtual {v0, v1, v2}, Lmaster/flame/danmaku/controller/UpdateThread;->join(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_4
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized recordRenderingTime()V
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0x1f4

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;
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

.method private redrawIfNeeded()V
    .locals 3

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method private final syncTimer(J)J
    .locals 11

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSeekingAction:Z

    const-wide/16 v1, 0x0

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSyncAction:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSyncAction:Z

    iget-wide v3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    sub-long/2addr p1, v3

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mNonBlockModeEnable:Z

    if-eqz v0, :cond_1

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCallback:Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    if-eqz p1, :cond_8

    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-interface {p1, p2}, Lmaster/flame/danmaku/controller/DrawHandler$Callback;->updateTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->lastInterval()J

    move-result-wide v1

    goto/16 :goto_2

    :cond_1
    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-boolean v0, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    if-eqz v0, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v3, v0, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    sub-long/2addr p1, v3

    iget-wide v3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->getAverageRenderingTime()J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    const-wide/16 v5, 0x7d0

    cmp-long v0, p1, v5

    if-gtz v0, :cond_5

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-wide v5, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->consumingTime:J

    iget-wide v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime:J

    cmp-long v0, v5, v7

    if-gtz v0, :cond_5

    cmp-long v0, v3, v7

    if-lez v0, :cond_3

    goto :goto_0

    :cond_3
    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    div-long v5, p1, v0

    add-long/2addr v3, v5

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mLastDeltaTime:J

    sub-long v4, v0, v2

    const-wide/16 v6, 0x3

    cmp-long v8, v4, v6

    if-lez v8, :cond_4

    const-wide/16 v6, 0x8

    cmp-long v8, v4, v6

    if-gez v8, :cond_4

    iget-wide v4, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    cmp-long v6, v2, v4

    if-ltz v6, :cond_4

    iget-wide v4, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime:J

    cmp-long v6, v2, v4

    if-gtz v6, :cond_4

    move-wide v0, v2

    :cond_4
    sub-long/2addr p1, v0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mLastDeltaTime:J

    move-wide v9, p1

    move-wide p1, v0

    move-wide v1, v9

    :cond_5
    :goto_0
    iput-wide v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRemainingTime:J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {v0, p1, p2}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->add(J)J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCallback:Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler$Callback;->updateTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V

    :cond_6
    move-wide v1, p1

    goto :goto_2

    :cond_7
    :goto_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {v0, p1, p2}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    iput-wide v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRemainingTime:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCallback:Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    if-eqz p1, :cond_8

    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-interface {p1, p2}, Lmaster/flame/danmaku/controller/DrawHandler$Callback;->updateTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V

    :cond_8
    :goto_2
    const/4 p1, 0x0

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSyncAction:Z

    :cond_9
    :goto_3
    return-wide v1
.end method

.method private syncTimerIfNeeded()V
    .locals 2

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->syncTimer(J)J

    :cond_0
    return-void
.end method

.method private updateInChoreographer()V
    .locals 6

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameCallback:Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->syncTimer(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    cmp-long v5, v0, v2

    if-gez v5, :cond_1

    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    return-void

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->drawDanmakus()J

    move-result-wide v0

    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime2:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {v2, v0, v1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->add(J)J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    :cond_2
    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    if-nez v0, :cond_3

    const-wide/32 v0, 0x989680

    invoke-direct {p0, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->waitRendering(J)V

    return-void

    :cond_3
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-boolean v0, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mIdleSleep:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-wide v0, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v2, v2, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-lez v4, :cond_4

    const-wide/16 v2, 0xa

    sub-long/2addr v0, v2

    invoke-direct {p0, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->waitRendering(J)V

    :cond_4
    return-void
.end method

.method private updateInCurrentThread()V
    .locals 8

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->syncTimer(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x2

    cmp-long v5, v0, v2

    if-gez v5, :cond_1

    iget-boolean v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mNonBlockModeEnable:Z

    if-nez v2, :cond_1

    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const-wide/16 v2, 0x3c

    sub-long/2addr v2, v0

    invoke-virtual {p0, v4, v2, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->drawDanmakus()J

    move-result-wide v0

    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCordonTime2:J

    cmp-long v5, v0, v2

    if-lez v5, :cond_2

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {v2, v0, v1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->add(J)J

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    :cond_2
    iget-boolean v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    if-nez v2, :cond_3

    const-wide/32 v0, 0x989680

    invoke-direct {p0, v0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->waitRendering(J)V

    return-void

    :cond_3
    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-boolean v2, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    if-eqz v2, :cond_4

    iget-boolean v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mIdleSleep:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-wide v2, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    iget-object v5, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v5, v5, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    sub-long/2addr v2, v5

    const-wide/16 v5, 0x1f4

    cmp-long v7, v2, v5

    if-lez v7, :cond_4

    const-wide/16 v0, 0xa

    sub-long/2addr v2, v0

    invoke-direct {p0, v2, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->waitRendering(J)V

    return-void

    :cond_4
    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameUpdateRate:J

    cmp-long v5, v0, v2

    if-gez v5, :cond_5

    sub-long/2addr v2, v0

    invoke-virtual {p0, v4, v2, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    :cond_5
    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private updateInNewThread()V
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mThread:Lmaster/flame/danmaku/controller/UpdateThread;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lmaster/flame/danmaku/controller/DrawHandler$2;

    const-string v1, "DFM Update"

    invoke-direct {v0, p0, v1}, Lmaster/flame/danmaku/controller/DrawHandler$2;-><init>(Lmaster/flame/danmaku/controller/DrawHandler;Ljava/lang/String;)V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mThread:Lmaster/flame/danmaku/controller/UpdateThread;

    invoke-virtual {v0}, Lmaster/flame/danmaku/controller/UpdateThread;->start()V

    return-void
.end method

.method private waitRendering(J)V
    .locals 5

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->isStop()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSeekingAction:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->sysTime:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mUpdateInSeparateThread:Z

    const-wide/32 v1, 0x989680

    const/16 v3, 0xb

    if-eqz v0, :cond_3

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mThread:Lmaster/flame/danmaku/controller/UpdateThread;

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v4, p1, v1

    if-nez v4, :cond_2

    :try_start_1
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-virtual {p1}, Ljava/lang/Object;->wait()V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-virtual {v1, p1, p2}, Ljava/lang/Object;->wait(J)V

    :goto_0
    invoke-virtual {p0, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    :cond_3
    const/4 v0, 0x2

    cmp-long v4, p1, v1

    if-nez v4, :cond_4

    invoke-virtual {p0, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v3, p1, p2}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_5
    :goto_1
    return-void
.end method


# virtual methods
.method public addDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    iput-object v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->flags:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/IDrawTask;->addDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    const/16 p1, 0xb

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method public clearDanmakusOnScreen()V
    .locals 1

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;
    .locals 14

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-nez v0, :cond_0

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    return-object p1

    :cond_0
    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->danmakuSync:Lmaster/flame/danmaku/danmaku/model/AbsDanmakuSync;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDanmakuSync;->isSyncPlayingState()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDanmakuSync;->getSyncState()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v4, v2, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDanmakuSync;->getUptimeMillis()J

    move-result-wide v10

    sub-long v12, v10, v4

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDanmakuSync;->getThresholdTimeMills()J

    move-result-wide v6

    cmp-long v0, v2, v6

    if-lez v0, :cond_4

    if-eqz v1, :cond_2

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->resume()V

    :cond_2
    iget-object v3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    move-wide v6, v10

    move-wide v8, v12

    invoke-interface/range {v3 .. v9}, Lmaster/flame/danmaku/controller/IDrawTask;->requestSync(JJJ)V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {v0, v10, v11}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    sub-long/2addr v0, v12

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRemainingTime:J

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    if-ne v2, v0, :cond_4

    if-eqz v1, :cond_4

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->pause()V

    :cond_4
    :goto_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-virtual {v0, p1}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->setExtraData(Ljava/lang/Object;)V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/IDrawTask;->draw(Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    move-result-object v0

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->set(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;)V

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->recordRenderingTime()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    return-object p1
.end method

.method public enableNonBlockMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mNonBlockModeEnable:Z

    return-void
.end method

.method public forceRender()V
    .locals 1

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public getConfig()Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    return-object v0
.end method

.method public getCurrentTime()J
    .locals 4

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mReady:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSeekingAction:Z

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDesireSeekingTime:J

    return-wide v0

    :cond_1
    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInWaitingState:Z

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    :goto_0
    sub-long/2addr v0, v2

    return-wide v0

    :cond_3
    :goto_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v0, v0, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRemainingTime:J

    goto :goto_0
.end method

.method public getCurrentVisibleDanmakus()Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 3

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->getCurrentTime()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lmaster/flame/danmaku/controller/IDrawTask;->getVisibleDanmakusOnTime(J)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDisplayer()Lmaster/flame/danmaku/danmaku/model/IDisplayer;
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    return-object v0
.end method

.method public getVisibility()Z
    .locals 1

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 11

    iget v0, p1, Landroid/os/Message;->what:I

    const-wide/16 v1, 0x64

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDrawTask;->requestRender()V

    goto/16 :goto_4

    :pswitch_1
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz p1, :cond_16

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->getCurrentTime()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lmaster/flame/danmaku/controller/IDrawTask;->clearDanmakusOnScreen(J)V

    goto/16 :goto_4

    :pswitch_2
    iget-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz p1, :cond_16

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    if-eqz p1, :cond_16

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDrawTask;->requestClear()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->drawDanmakus()J

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->notifyRendering()V

    goto/16 :goto_4

    :pswitch_3
    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->notifyRendering()V

    goto/16 :goto_4

    :pswitch_4
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->notifyDispSizeChanged(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_16

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateMeasureFlag()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateVisibleFlag()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDrawTask;->requestClearRetainer()V

    goto/16 :goto_4

    :pswitch_5
    iput-boolean v5, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->clear()V

    :cond_0
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDrawTask;->requestClear()V

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDrawTask;->requestHide()V

    :cond_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDrawTask;->quit()V

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_4

    :pswitch_6
    iput-boolean v6, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    iget-object v7, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Long;

    iget-object v8, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v8, :cond_4

    if-nez v7, :cond_3

    iget-object v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->getCurrentTime()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    iget-object v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {v7}, Lmaster/flame/danmaku/controller/IDrawTask;->requestClear()V

    goto :goto_0

    :cond_3
    invoke-interface {v8}, Lmaster/flame/danmaku/controller/IDrawTask;->start()V

    iget-object v8, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-interface {v8, v9, v10}, Lmaster/flame/danmaku/controller/IDrawTask;->seek(J)V

    iget-object v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {v7}, Lmaster/flame/danmaku/controller/IDrawTask;->requestClear()V

    const/4 v7, 0x1

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v7, 0x0

    :goto_1
    iget-boolean v8, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    if-eqz v8, :cond_5

    iget-object v8, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    if-eqz v8, :cond_5

    invoke-interface {v8}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->drawDanmakus()J

    :cond_5
    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->notifyRendering()V

    if-nez v7, :cond_11

    goto/16 :goto_4

    :cond_6
    :pswitch_7
    invoke-virtual {p0, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz p1, :cond_7

    invoke-interface {p1, v4}, Lmaster/flame/danmaku/controller/IDrawTask;->onPlayStateChanged(I)V

    :cond_7
    :pswitch_8
    const/4 p1, 0x6

    if-ne v0, p1, :cond_8

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_8
    iput-boolean v6, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->syncTimerIfNeeded()V

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v1, v1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iput-wide v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    iget-boolean v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mUpdateInSeparateThread:Z

    if-eqz v1, :cond_9

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->notifyRendering()V

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->quitUpdateThread()V

    :cond_9
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameCallback:Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;

    if-eqz v1, :cond_a

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameCallback:Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;

    invoke-virtual {v1, v2}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_a
    if-ne v0, p1, :cond_16

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz p1, :cond_b

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDrawTask;->quit()V

    :cond_b
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->release()V

    :cond_c
    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq p1, v0, :cond_16

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->quit()V

    goto/16 :goto_4

    :pswitch_9
    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    if-eqz p1, :cond_e

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuViewController;

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDanmakuViewController;->isViewReady()Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2

    :cond_d
    new-instance p1, Lmaster/flame/danmaku/controller/DrawHandler$1;

    invoke-direct {p1, p0}, Lmaster/flame/danmaku/controller/DrawHandler$1;-><init>(Lmaster/flame/danmaku/controller/DrawHandler;)V

    invoke-direct {p0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->prepare(Ljava/lang/Runnable;)V

    goto/16 :goto_4

    :cond_e
    :goto_2
    const/4 p1, 0x5

    invoke-virtual {p0, p1, v1, v2}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_4

    :pswitch_a
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-byte p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->updateMethod:B

    if-nez p1, :cond_f

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->updateInChoreographer()V

    goto/16 :goto_4

    :cond_f
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-byte p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->updateMethod:B

    if-ne p1, v6, :cond_10

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->updateInNewThread()V

    goto/16 :goto_4

    :cond_10
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-byte p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->updateMethod:B

    if-ne p1, v4, :cond_16

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->updateInCurrentThread()V

    goto/16 :goto_4

    :cond_11
    :pswitch_b
    iget-object v7, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Long;

    if-eqz v7, :cond_12

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    goto :goto_3

    :cond_12
    const-wide/16 v7, 0x0

    iput-wide v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    :goto_3
    :pswitch_c
    const/4 v7, 0x4

    if-ne v0, v7, :cond_14

    iput-boolean v6, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->quitUpdateThread()V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v9, v0, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    sub-long/2addr v7, v9

    iget-wide v9, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    sub-long/2addr v9, v7

    iput-wide v9, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateMeasureFlag()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_13

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-interface {v0, v7, v8}, Lmaster/flame/danmaku/controller/IDrawTask;->seek(J)V

    :cond_13
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iput-wide v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    :cond_14
    :pswitch_d
    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    iput-boolean v5, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    iget-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mReady:Z

    if-eqz p1, :cond_15

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->reset()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDrawTimes:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v7, p0, Lmaster/flame/danmaku/controller/DrawHandler;->pausedPosition:J

    sub-long/2addr v0, v7

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mTimeBase:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p1, v7, v8}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    invoke-virtual {p0, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v4}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    invoke-interface {p1}, Lmaster/flame/danmaku/controller/IDrawTask;->start()V

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->notifyRendering()V

    iput-boolean v5, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSeekingAction:Z

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz p1, :cond_16

    invoke-interface {p1, v6}, Lmaster/flame/danmaku/controller/IDrawTask;->onPlayStateChanged(I)V

    goto :goto_4

    :cond_15
    invoke-virtual {p0, v3, v1, v2}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_16
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_d
        :pswitch_c
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public hideDanmakus(Z)J
    .locals 2

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    if-nez v0, :cond_0

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v0, p1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    return-wide v0

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v0, p1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    return-wide v0
.end method

.method public invalidateDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;Z)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-interface {v0, p1, p2}, Lmaster/flame/danmaku/controller/IDrawTask;->invalidateDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;Z)V

    :cond_0
    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->redrawIfNeeded()V

    return-void
.end method

.method public isPrepared()Z
    .locals 1

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mReady:Z

    return v0
.end method

.method public isStop()Z
    .locals 1

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    return v0
.end method

.method public notifyDispSizeChanged(II)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->getWidth()I

    move-result v0

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->getHeight()I

    move-result v0

    if-eq v0, p2, :cond_2

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-virtual {v0, p1, p2}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->setSize(II)V

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p0, p2, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_2
    return-void
.end method

.method public pause()V
    .locals 1

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-direct {p0}, Lmaster/flame/danmaku/controller/DrawHandler;->syncTimerIfNeeded()V

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public prepare()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mReady:Z

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-byte v1, v1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->updateMethod:B

    if-nez v1, :cond_0

    new-instance v1, Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;-><init>(Lmaster/flame/danmaku/controller/DrawHandler;Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;)V

    iput-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mFrameCallback:Lmaster/flame/danmaku/controller/DrawHandler$FrameCallback;

    :cond_0
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-byte v1, v1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->updateMethod:B

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mUpdateInSeparateThread:Z

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public quit()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->quitFlag:Z

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public removeAllDanmakus(Z)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/IDrawTask;->removeAllDanmakus(Z)V

    :cond_0
    return-void
.end method

.method public removeAllLiveDanmakus()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->drawTask:Lmaster/flame/danmaku/controller/IDrawTask;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDrawTask;->removeAllLiveDanmakus()V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public seekTo(Ljava/lang/Long;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mInSeekingAction:Z

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDesireSeekingTime:J

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public setCallback(Lmaster/flame/danmaku/controller/DrawHandler$Callback;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mCallback:Lmaster/flame/danmaku/controller/DrawHandler$Callback;

    return-void
.end method

.method public setConfig(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    return-void
.end method

.method public setIdleSleep(Z)V
    .locals 0

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mIdleSleep:Z

    return-void
.end method

.method public setParser(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->getTimer()Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    move-result-object p1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawHandler;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    :cond_0
    return-void
.end method

.method public showDanmakus(Ljava/lang/Long;)V
    .locals 2

    iget-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawHandler;->mDanmakusVisible:Z

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Lmaster/flame/danmaku/controller/DrawHandler;->removeMessages(I)V

    invoke-virtual {p0, v0, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
