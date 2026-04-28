.class public Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;
.super Lmaster/flame/danmaku/ui/widget/DanmakuView;
.source "FakeDanmakuView.java"

# interfaces
.implements Lmaster/flame/danmaku/controller/DrawHandler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;,
        Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;
    }
.end annotation


# instance fields
.field private mBeginTimeMills:J

.field private mBufferBitmap:Landroid/graphics/Bitmap;

.field private mBufferCanvas:Landroid/graphics/Canvas;

.field private mEndTimeMills:J

.field private mExpectBeginMills:J

.field private mFrameIntervalMills:J

.field private mHeight:I

.field private mIsRelease:Z

.field private mOnFrameAvailableListener:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;

.field private mOuterTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

.field private mRetryCount:I

.field private mScale:F

.field private mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Lmaster/flame/danmaku/ui/widget/DanmakuView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mWidth:I

    iput p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mHeight:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mScale:F

    const-wide/16 v0, 0x10

    iput-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mFrameIntervalMills:J

    iput p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mRetryCount:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mExpectBeginMills:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIF)V
    .locals 2

    invoke-direct {p0, p1}, Lmaster/flame/danmaku/ui/widget/DanmakuView;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x10

    iput-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mFrameIntervalMills:J

    const/4 p1, 0x0

    iput p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mRetryCount:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mExpectBeginMills:J

    iput p2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mWidth:I

    iput p3, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mHeight:I

    iput p4, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mScale:F

    invoke-virtual {p0, p2, p3}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->initBufferCanvas(II)V

    return-void
.end method


# virtual methods
.method public danmakuShown(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 0

    return-void
.end method

.method public drawDanmakus()J
    .locals 10

    iget-boolean v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mIsRelease:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    return-wide v1

    :cond_0
    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBufferCanvas:Landroid/graphics/Canvas;

    if-nez v0, :cond_1

    return-wide v1

    :cond_1
    iget-object v3, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBufferBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-eqz v4, :cond_2

    goto/16 :goto_5

    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-boolean v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mClearFlag:Z

    if-eqz v2, :cond_3

    invoke-static {v0}, Lmaster/flame/danmaku/controller/DrawHelper;->clearCanvas(Landroid/graphics/Canvas;)V

    iput-boolean v1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mClearFlag:Z

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->handler:Lmaster/flame/danmaku/controller/DrawHandler;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->handler:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-virtual {v2, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->draw(Landroid/graphics/Canvas;)Lmaster/flame/danmaku/danmaku/renderer/IRenderer$RenderingState;

    :cond_4
    :goto_0
    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOnFrameAvailableListener:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;

    if-eqz v0, :cond_a

    iget-object v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOuterTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v4, v2, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    :try_start_0
    iget-wide v6, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mExpectBeginMills:J

    iget-wide v8, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mFrameIntervalMills:J

    sub-long/2addr v6, v8

    cmp-long v2, v4, v6

    if-ltz v2, :cond_6

    iget v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mScale:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v6, v2, v6

    if-nez v6, :cond_5

    const/4 v7, 0x0

    goto :goto_1

    :cond_5
    iget v6, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mWidth:I

    int-to-float v6, v6

    mul-float v6, v6, v2

    float-to-int v6, v6

    iget v7, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mHeight:I

    int-to-float v7, v7

    mul-float v7, v7, v2

    float-to-int v2, v7

    const/4 v7, 0x1

    invoke-static {v3, v6, v2, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_1
    invoke-interface {v0, v4, v5, v3}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;->onFrameAvailable(JLandroid/graphics/Bitmap;)V

    if-eqz v7, :cond_6

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    iget-wide v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    cmp-long v6, v4, v2

    if-ltz v6, :cond_a

    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->release()V

    iget-object v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    if-eqz v2, :cond_7

    :goto_2
    iget-wide v6, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    invoke-virtual {v2, v6, v7}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    :cond_7
    invoke-interface {v0, v4, v5}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;->onFramesFinished(J)V

    goto :goto_4

    :catchall_0
    move-exception v1

    goto :goto_3

    :catch_0
    move-exception v2

    :try_start_1
    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->release()V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x65

    invoke-interface {v0, v3, v2}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;->onFailed(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-wide v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    cmp-long v6, v4, v2

    if-ltz v6, :cond_a

    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->release()V

    iget-object v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    if-eqz v2, :cond_7

    goto :goto_2

    :goto_3
    iget-wide v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    cmp-long v6, v4, v2

    if-ltz v6, :cond_9

    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->release()V

    iget-object v2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    if-eqz v2, :cond_8

    iget-wide v6, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    invoke-virtual {v2, v6, v7}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    :cond_8
    invoke-interface {v0, v4, v5}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;->onFramesFinished(J)V

    :cond_9
    throw v1

    :cond_a
    :goto_4
    iput-boolean v1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mRequestRender:Z

    const-wide/16 v0, 0x2

    return-wide v0

    :cond_b
    :goto_5
    return-wide v1
.end method

.method public drawingFinished()V
    .locals 0

    return-void
.end method

.method public getFrameAtTime(I)V
    .locals 6

    iget v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mRetryCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mRetryCount:I

    const/4 v1, 0x5

    if-le v0, v1, :cond_1

    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->release()V

    iget-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOnFrameAvailableListener:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;

    if-eqz p1, :cond_0

    const/16 v0, 0x64

    const-string v1, "not prepared"

    invoke-interface {p1, v0, v1}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;->onFailed(ILjava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->handler:Lmaster/flame/danmaku/controller/DrawHandler;

    if-nez v0, :cond_2

    return-void

    :cond_2
    new-instance v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$1;

    invoke-direct {v1, p0, p1}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$1;-><init>(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lmaster/flame/danmaku/controller/DrawHandler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_3
    const/16 v0, 0x3e8

    div-int/2addr v0, p1

    int-to-long v0, v0

    iput-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mFrameIntervalMills:J

    invoke-virtual {p0, p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->setCallback(Lmaster/flame/danmaku/controller/DrawHandler$Callback;)V

    iget-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mExpectBeginMills:J

    invoke-virtual {p0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->getConfig()Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object p1

    iget-object p1, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-wide v2, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->MAX_DANMAKU_DURATION:J

    const-wide/16 v4, 0x3

    mul-long v2, v2, v4

    const-wide/16 v4, 0x2

    div-long/2addr v2, v4

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    new-instance p1, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-direct {p1, v0, v1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;-><init>(J)V

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOuterTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    invoke-virtual {p0, v0, v1}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->start(J)V

    return-void
.end method

.method public getViewHeight()I
    .locals 1

    iget v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mHeight:I

    return v0
.end method

.method public getViewWidth()I
    .locals 1

    iget v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mWidth:I

    return v0
.end method

.method public initBufferCanvas(II)V
    .locals 1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBufferBitmap:Landroid/graphics/Bitmap;

    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBufferBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBufferCanvas:Landroid/graphics/Canvas;

    return-void
.end method

.method public isShown()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isViewReady()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method public prepare(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V
    .locals 8

    new-instance v7, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    iget-wide v3, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBeginTimeMills:J

    iget-wide v5, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;-><init>(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;JJ)V

    :try_start_0
    invoke-virtual {p2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->resetContext()Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    sget v0, Lmaster/flame/danmaku/danmaku/model/AlphaValue;->MAX:I

    iput v0, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->transparency:I

    iget v0, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->transparency:I

    int-to-float v0, v0

    sget v1, Lmaster/flame/danmaku/danmaku/model/AlphaValue;->MAX:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setDanmakuTransparency(F)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    iget-object v1, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    iget v1, v1, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->FILTER_RESET_FLAG:I

    iput v1, v0, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->FILTER_RESET_FLAG:I

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->setDanmakuSync(Lmaster/flame/danmaku/danmaku/model/AbsDanmakuSync;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {p1}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->unregisterAllConfigChangedCallbacks()V

    iget-object v0, p1, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;->updateAll()V
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p2, p1

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x1

    iput-byte p1, p2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->updateMethod:B

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOnFrameAvailableListener:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p2}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;->onConfig(Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    :cond_0
    invoke-super {p0, v7, p2}, Lmaster/flame/danmaku/ui/widget/DanmakuView;->prepare(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    iget-object p2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->handler:Lmaster/flame/danmaku/controller/DrawHandler;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lmaster/flame/danmaku/controller/DrawHandler;->setIdleSleep(Z)V

    iget-object p2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->handler:Lmaster/flame/danmaku/controller/DrawHandler;

    invoke-virtual {p2, p1}, Lmaster/flame/danmaku/controller/DrawHandler;->enableNonBlockMode(Z)V

    return-void
.end method

.method public prepared()V
    .locals 0

    return-void
.end method

.method public release()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mIsRelease:Z

    invoke-super {p0}, Lmaster/flame/danmaku/ui/widget/DanmakuView;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBufferBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setOnFrameAvailableListener(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOnFrameAvailableListener:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$OnFrameAvailableListener;

    return-void
.end method

.method public setTimeRange(JJ)V
    .locals 2

    iput-wide p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mExpectBeginMills:J

    const-wide/16 v0, 0x7530

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mBeginTimeMills:J

    iput-wide p3, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mEndTimeMills:J

    return-void
.end method

.method public updateTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V
    .locals 3

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOuterTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v0, v0, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->currMillisecond:J

    invoke-virtual {p1, v0, v1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->update(J)J

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mOuterTimer:Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    iget-wide v1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mFrameIntervalMills:J

    invoke-virtual {v0, v1, v2}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->add(J)J

    iget-wide v0, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView;->mFrameIntervalMills:J

    invoke-virtual {p1, v0, v1}, Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;->add(J)J

    return-void
.end method
