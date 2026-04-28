.class public Lmaster/flame/danmaku/controller/DrawTask;
.super Ljava/lang/Object;
.source "DrawTask.java"

# interfaces
.implements Lmaster/flame/danmaku/controller/IDrawTask;


# instance fields
.field protected clearRetainerFlag:Z

.field protected danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

.field private danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

.field private mConfigChangedCallback:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$ConfigChangedCallback;

.field protected final mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

.field protected final mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

.field private mIsHidden:Z

.field private mLastBeginMills:J

.field private mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

.field private mLastEndMills:J

.field private mLiveDanmakus:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

.field protected mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

.field protected mPlayState:I

.field protected mReadyState:Z

.field final mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

.field private final mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

.field private mRequestRender:Z

.field private mRunningDanmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

.field private mStartRenderTime:J

.field mTaskListener:Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;

.field mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;


# direct methods
.method public constructor <init>(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(I)V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mStartRenderTime:J

    new-instance v0, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(I)V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLiveDanmakus:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    new-instance v0, Lmaster/flame/danmaku/controller/DrawTask$1;

    invoke-direct {v0, p0}, Lmaster/flame/danmaku/controller/DrawTask$1;-><init>(Lmaster/flame/danmaku/controller/DrawTask;)V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mConfigChangedCallback:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$ConfigChangedCallback;

    if-eqz p2, :cond_3

    iput-object p2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->getDisplayer()Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    move-result-object v0

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    iput-object p3, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTaskListener:Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;

    new-instance p3, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;

    invoke-direct {p3, p2}, Lmaster/flame/danmaku/danmaku/renderer/android/DanmakuRenderer;-><init>(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    iput-object p3, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    new-instance v0, Lmaster/flame/danmaku/controller/DrawTask$2;

    invoke-direct {v0, p0}, Lmaster/flame/danmaku/controller/DrawTask$2;-><init>(Lmaster/flame/danmaku/controller/DrawTask;)V

    invoke-interface {p3, v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->setOnDanmakuShownListener(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$OnDanmakuShownListener;)V

    invoke-virtual {p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->isPreventOverlappingEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->isMaxLinesLimited()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    invoke-interface {p3, v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->setVerifierEnabled(Z)V

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/controller/DrawTask;->initTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V

    invoke-virtual {p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->isDuplicateMergingEnabled()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string p3, "1017_Filter"

    if-eqz p1, :cond_1

    iget-object p1, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFilters:Lmaster/flame/danmaku/controller/DanmakuFilters;

    invoke-virtual {p1, p3}, Lmaster/flame/danmaku/controller/DanmakuFilters;->registerFilter(Ljava/lang/String;)Lmaster/flame/danmaku/controller/DanmakuFilters$IDanmakuFilter;

    goto :goto_1

    :cond_1
    iget-object p1, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFilters:Lmaster/flame/danmaku/controller/DanmakuFilters;

    invoke-virtual {p1, p3}, Lmaster/flame/danmaku/controller/DanmakuFilters;->unregisterFilter(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private beginTracing(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;Lmaster/flame/danmaku/danmaku/model/IDanmakus;Lmaster/flame/danmaku/danmaku/model/IDanmakus;)V
    .locals 3

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->reset()V

    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    const/4 v0, 0x0

    iput v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->indexInScreen:I

    if-eqz p2, :cond_0

    invoke-interface {p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->size()I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p3, :cond_1

    invoke-interface {p3}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->size()I

    move-result v0

    :cond_1
    add-int/2addr p2, v0

    iput p2, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->totalSizeInScreen:I

    return-void
.end method

.method private endTracing(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;)V
    .locals 4

    iget v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->totalDanmakuCount:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    iget-boolean v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_1

    iput-wide v1, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->beginTime:J

    :cond_1
    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->lastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    const/4 v3, 0x0

    iput-object v3, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->lastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v1

    :cond_2
    iput-wide v1, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->timer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-static {}, Lmaster/flame/danmaku/danmaku/util/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    move-result-wide v0

    iput-wide v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->consumingTime:J

    return-void
.end method


# virtual methods
.method public declared-synchronized addDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-boolean v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isLive:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLiveDanmakus:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-virtual {v0, p1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->addItem(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawTask;->removeUnusedLiveDanmakusIn(I)V

    :cond_1
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->size()I

    move-result v0

    iput v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->index:I

    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v0

    iget-wide v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v1, p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->addItem(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z

    move-result v1

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1

    :cond_2
    iget-boolean v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isLive:Z

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    :goto_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v2, p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->addItem(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z

    move-result v2

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v1, :cond_4

    if-nez v2, :cond_5

    :cond_4
    const-wide/16 v0, 0x0

    :try_start_5
    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    :cond_5
    if-eqz v2, :cond_6

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTaskListener:Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;

    if-eqz v0, :cond_6

    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;->onDanmakuAdd(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    :cond_6
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-eqz v0, :cond_7

    if-eqz p1, :cond_8

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v0

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {v2}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getActualTime()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_8

    :cond_7
    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_8
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public clearDanmakusOnScreen(J)V
    .locals 1

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawTask;->reset()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateVisibleFlag()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateFirstShownFlag()V

    iput-wide p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mStartRenderTime:J

    return-void
.end method

.method public declared-synchronized draw(Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p0, p1, v0}, Lmaster/flame/danmaku/controller/DrawTask;->drawDanmakus(Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected drawDanmakus(Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-boolean v2, v0, Lmaster/flame/danmaku/controller/DrawTask;->clearRetainerFlag:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    invoke-interface {v2}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->clearRetainer()V

    iput-boolean v3, v0, Lmaster/flame/danmaku/controller/DrawTask;->clearRetainerFlag:Z

    :cond_0
    iget-object v2, v0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    const/4 v4, 0x0

    if-eqz v2, :cond_a

    invoke-virtual/range {p1 .. p1}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->getExtraData()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Canvas;

    invoke-static {v2}, Lmaster/flame/danmaku/controller/DrawHelper;->clearCanvas(Landroid/graphics/Canvas;)V

    iget-boolean v2, v0, Lmaster/flame/danmaku/controller/DrawTask;->mIsHidden:Z

    if-eqz v2, :cond_1

    iget-boolean v2, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRequestRender:Z

    if-nez v2, :cond_1

    iget-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    return-object v1

    :cond_1
    iput-boolean v3, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRequestRender:Z

    iget-object v2, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-wide v5, v1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iget-object v7, v0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v7, v7, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v7, v7, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x64

    sub-long/2addr v5, v7

    iget-wide v7, v1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iget-object v9, v0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v9, v9, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v9, v9, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    add-long/2addr v7, v9

    iget-object v9, v0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    iget-wide v10, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    cmp-long v12, v10, v5

    if-gtz v12, :cond_3

    iget-wide v10, v1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iget-wide v12, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    cmp-long v1, v10, v12

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v5, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    move-object v7, v9

    move-wide v13, v12

    move-wide v11, v5

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v1, v5, v6, v7, v8}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->sub(JJ)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object v1

    if-eqz v1, :cond_4

    iput-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    :cond_4
    iput-wide v5, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    iput-wide v7, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    move-wide v11, v5

    move-wide v13, v7

    move-object v7, v1

    :goto_1
    iget-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRunningDanmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-direct {v0, v2, v1, v7}, Lmaster/flame/danmaku/controller/DrawTask;->beginTracing(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;Lmaster/flame/danmaku/danmaku/model/IDanmakus;Lmaster/flame/danmaku/danmaku/model/IDanmakus;)V

    const/4 v5, 0x1

    if-eqz v1, :cond_5

    invoke-interface {v1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    iget-object v6, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iput-boolean v5, v6, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->isRunningDanmakus:Z

    iget-object v15, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    const-wide/16 v18, 0x0

    iget-object v6, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    move-object/from16 v16, p1

    move-object/from16 v17, v1

    move-object/from16 v20, v6

    invoke-interface/range {v15 .. v20}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->draw(Lmaster/flame/danmaku/danmaku/model/IDisplayer;Lmaster/flame/danmaku/danmaku/model/IDanmakus;JLmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;)V

    :cond_5
    iget-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iput-boolean v3, v1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->isRunningDanmakus:Z

    if-eqz v7, :cond_9

    invoke-interface {v7}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v5, v0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    iget-object v6, v0, Lmaster/flame/danmaku/controller/DrawTask;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    iget-wide v8, v0, Lmaster/flame/danmaku/controller/DrawTask;->mStartRenderTime:J

    move-object v10, v2

    invoke-interface/range {v5 .. v10}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->draw(Lmaster/flame/danmaku/danmaku/model/IDisplayer;Lmaster/flame/danmaku/danmaku/model/IDanmakus;JLmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;)V

    invoke-direct {v0, v2}, Lmaster/flame/danmaku/controller/DrawTask;->endTracing(Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;)V

    iget-boolean v1, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    if-eqz v1, :cond_8

    iget-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isTimeOut()Z

    move-result v1

    if-eqz v1, :cond_6

    iput-object v4, v0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    iget-object v1, v0, Lmaster/flame/danmaku/controller/DrawTask;->mTaskListener:Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;->onDanmakusDrawingFinished()V

    :cond_6
    iget-wide v3, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->beginTime:J

    const-wide/16 v5, -0x1

    cmp-long v1, v3, v5

    if-nez v1, :cond_7

    iput-wide v11, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->beginTime:J

    :cond_7
    iget-wide v3, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_8

    iput-wide v13, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    :cond_8
    return-object v2

    :cond_9
    iput-boolean v5, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->nothingRendered:Z

    iput-wide v11, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->beginTime:J

    iput-wide v13, v2, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    return-object v2

    :cond_a
    return-object v4
.end method

.method public getVisibleDanmakusOnTime(J)Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 5

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x64

    sub-long/2addr v0, v2

    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v2, v2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v2, v2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    add-long/2addr p1, v2

    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x3

    if-lt v2, v4, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v2, v0, v1, p1, p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->subnew(JJ)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    new-instance p2, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {p2}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>()V

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lmaster/flame/danmaku/controller/DrawTask$5;

    invoke-direct {v0, p0, p2}, Lmaster/flame/danmaku/controller/DrawTask$5;-><init>(Lmaster/flame/danmaku/controller/DrawTask;Lmaster/flame/danmaku/danmaku/model/IDanmakus;)V

    invoke-interface {p1, v0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V

    :cond_1
    return-object p2

    :catch_0
    nop

    move v2, v3

    goto :goto_0
.end method

.method protected handleOnDanmakuConfigChanged(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;[Ljava/lang/Object;)Z
    .locals 2

    const/4 p1, 0x1

    if-eqz p2, :cond_9

    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->MAXIMUM_NUMS_IN_SCREEN:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->DUPLICATE_MERGING_ENABLED:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    aget-object p2, p3, v1

    check-cast p2, Ljava/lang/Boolean;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    const-string p3, "1017_Filter"

    if-eqz p2, :cond_1

    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p2, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFilters:Lmaster/flame/danmaku/controller/DanmakuFilters;

    invoke-virtual {p2, p3}, Lmaster/flame/danmaku/controller/DanmakuFilters;->registerFilter(Ljava/lang/String;)Lmaster/flame/danmaku/controller/DanmakuFilters$IDanmakuFilter;

    goto/16 :goto_4

    :cond_1
    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p2, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFilters:Lmaster/flame/danmaku/controller/DanmakuFilters;

    invoke-virtual {p2, p3}, Lmaster/flame/danmaku/controller/DanmakuFilters;->unregisterFilter(Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_2
    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->SCALE_TEXTSIZE:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->SCROLL_SPEED_FACTOR:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->DANMAKU_MARGIN:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->MAXIMUN_LINES:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->OVERLAPPING_ENABLE:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    sget-object v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->ALIGN_BOTTOM:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;

    invoke-virtual {v0, p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    aget-object p2, p3, v1

    check-cast p2, Ljava/lang/Boolean;

    if-eqz p2, :cond_5

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    if-eqz p3, :cond_9

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-interface {p3, p2}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->alignBottom(Z)V

    goto :goto_4

    :cond_5
    :goto_0
    const/4 p1, 0x0

    goto :goto_4

    :cond_6
    :goto_1
    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    if-eqz p2, :cond_9

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p3}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->isPreventOverlappingEnabled()Z

    move-result p3

    if-nez p3, :cond_7

    iget-object p3, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p3}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->isMaxLinesLimited()Z

    move-result p3

    if-nez p3, :cond_7

    goto :goto_2

    :cond_7
    const/4 v1, 0x1

    :goto_2
    invoke-interface {p2, v1}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->setVerifierEnabled(Z)V

    goto :goto_4

    :cond_8
    :goto_3
    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawTask;->requestClearRetainer()V

    goto :goto_0

    :cond_9
    :goto_4
    return p1
.end method

.method protected initTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    return-void
.end method

.method public invalidateDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;Z)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->getDisplayer()Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    move-result-object v0

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;->getCacheStuffer()Lmaster/flame/danmaku/danmaku/model/android/BaseCacheStuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lmaster/flame/danmaku/danmaku/model/android/BaseCacheStuffer;->clearCache(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    iget v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->requestFlags:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->requestFlags:I

    if-eqz p2, :cond_0

    const/high16 p2, -0x40800000    # -1.0f

    iput p2, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->paintWidth:F

    iput p2, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->paintHeight:F

    iget p2, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->requestFlags:I

    or-int/lit8 p2, p2, 0x1

    iput p2, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->requestFlags:I

    iget p2, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->measureResetFlag:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->measureResetFlag:I

    :cond_0
    return-void
.end method

.method protected loadDanmakus(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;)V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->setConfig(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    move-result-object p1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mDisp:Lmaster/flame/danmaku/danmaku/model/AbsDisplayer;

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->setDisplayer(Lmaster/flame/danmaku/danmaku/model/IDisplayer;)Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    move-result-object p1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->setTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    move-result-object p1

    new-instance v0, Lmaster/flame/danmaku/controller/DrawTask$6;

    invoke-direct {v0, p0}, Lmaster/flame/danmaku/controller/DrawTask$6;-><init>(Lmaster/flame/danmaku/controller/DrawTask;)V

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->setListener(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser$Listener;)Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    move-result-object p1

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->getDanmakus()Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p1

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->resetAll()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->last()Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_0
    return-void
.end method

.method public varargs onDanmakuConfigChanged(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;[Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lmaster/flame/danmaku/controller/DrawTask;->handleOnDanmakuConfigChanged(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$DanmakuConfigTag;[Ljava/lang/Object;)Z

    move-result p1

    iget-object p2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTaskListener:Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;

    if-eqz p2, :cond_0

    invoke-interface {p2}, Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;->onDanmakuConfigChanged()V

    :cond_0
    return p1
.end method

.method protected onDanmakuRemoved(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 0

    return-void
.end method

.method public onPlayStateChanged(I)V
    .locals 0

    iput p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mPlayState:I

    return-void
.end method

.method public prepare()V
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, v0}, Lmaster/flame/danmaku/controller/DrawTask;->loadDanmakus(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTaskListener:Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDrawTask$TaskListener;->ready()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mReadyState:Z

    :cond_1
    return-void
.end method

.method public quit()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->unregisterAllConfigChangedCallbacks()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->release()V

    :cond_0
    return-void
.end method

.method public declared-synchronized removeAllDanmakus(Z)V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p1, :cond_1

    :try_start_1
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v1, p1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v3, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x64

    sub-long/2addr v1, v3

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v3, p1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v5, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    add-long/2addr v3, v5

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {p1, v1, v2, v3, v4}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->subnew(JJ)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p1

    if-eqz p1, :cond_1

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    :cond_1
    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->clear()V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized removeAllLiveDanmakus()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    new-instance v2, Lmaster/flame/danmaku/controller/DrawTask$3;

    invoke-direct {v2, p0}, Lmaster/flame/danmaku/controller/DrawTask$3;-><init>(Lmaster/flame/danmaku/controller/DrawTask;)V

    invoke-interface {v1, v2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected declared-synchronized removeUnusedLiveDanmakusIn(I)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLiveDanmakus:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLiveDanmakus:Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    new-instance v1, Lmaster/flame/danmaku/controller/DrawTask$4;

    invoke-direct {v1, p0, p1}, Lmaster/flame/danmaku/controller/DrawTask$4;-><init>(Lmaster/flame/danmaku/controller/DrawTask;I)V

    invoke-virtual {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;->forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public requestClear()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    iput-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mIsHidden:Z

    return-void
.end method

.method public requestClearRetainer()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->clearRetainerFlag:Z

    return-void
.end method

.method public requestHide()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mIsHidden:Z

    return-void
.end method

.method public requestRender()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRequestRender:Z

    return-void
.end method

.method public requestSync(JJJ)V
    .locals 0

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->obtainRunningDanmakus()Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p1

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRunningDanmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    new-instance p2, Lmaster/flame/danmaku/controller/DrawTask$7;

    invoke-direct {p2, p0, p5, p6}, Lmaster/flame/danmaku/controller/DrawTask$7;-><init>(Lmaster/flame/danmaku/controller/DrawTask;J)V

    invoke-interface {p1, p2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V

    iput-wide p3, p0, Lmaster/flame/danmaku/controller/DrawTask;->mStartRenderTime:J

    return-void
.end method

.method public reset()V
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    if-eqz v0, :cond_0

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>()V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderer:Lmaster/flame/danmaku/danmaku/renderer/IRenderer;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer;->clear()V

    :cond_1
    return-void
.end method

.method public seek(J)V
    .locals 5

    invoke-virtual {p0}, Lmaster/flame/danmaku/controller/DrawTask;->reset()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateVisibleFlag()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateFirstShownFlag()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateSyncOffsetTimeFlag()V

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updatePrepareFlag()V

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>(I)V

    iput-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRunningDanmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    const-wide/16 v0, 0x3e8

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v0

    if-gez v4, :cond_0

    move-wide p1, v2

    :cond_0
    iput-wide p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mStartRenderTime:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->reset()V

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mRenderingState:Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    iget-wide v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mStartRenderTime:J

    iput-wide v0, p1, Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;->endTime:J

    iput-wide v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastEndMills:J

    iput-wide v2, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastBeginMills:J

    iget-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->danmakuList:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->last()Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->isTimeOut()Z

    move-result p2

    if-nez p2, :cond_1

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mLastDanmaku:Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    :cond_1
    return-void
.end method

.method public setParser(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mReadyState:Z

    return-void
.end method

.method public start()V
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/controller/DrawTask;->mContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v1, p0, Lmaster/flame/danmaku/controller/DrawTask;->mConfigChangedCallback:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$ConfigChangedCallback;

    invoke-virtual {v0, v1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->registerConfigChangedCallback(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext$ConfigChangedCallback;)V

    return-void
.end method
