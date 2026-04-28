.class Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;
.super Ljava/lang/Object;
.source "BarrageManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/BarrageManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BarrageWrapper"
.end annotation


# instance fields
.field private mDanmakuContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

.field private mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

.field private mDialog:Landroid/app/Dialog;

.field private mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;


# direct methods
.method public constructor <init>(Landroid/app/Dialog;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDialog:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    new-instance p1, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$1;

    invoke-direct {p1, p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$1;-><init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V

    invoke-static {p1}, Lcom/moba/unityplugin/BarrageManager;->access$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->init()V

    return-void
.end method

.method static synthetic access$1(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)Lmaster/flame/danmaku/controller/IDanmakuView;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    return-object p0
.end method

.method static synthetic access$2(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)Landroid/app/Dialog;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method private init()V
    .locals 4

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$2;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$2;-><init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V

    iput-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    new-instance v0, Lmaster/flame/danmaku/ui/widget/DanmakuView;

    iget-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lmaster/flame/danmaku/ui/widget/DanmakuView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    new-instance v1, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$3;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$3;-><init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->setCallback(Lmaster/flame/danmaku/controller/DrawHandler$Callback;)V

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    iget-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    iget-object v2, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-interface {v0, v1, v2}, Lmaster/flame/danmaku/controller/IDanmakuView;->prepare(Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)V

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->showFPS(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->enableDanmakuDrawingCache(Z)V

    invoke-static {}, Lcom/moba/unityplugin/BarrageManager;->access$1()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    new-instance v1, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper$4;-><init>(Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;)V

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->setOnDanmakuClickListener(Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDialog:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    check-cast v1, Landroid/view/View;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public addDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/IDanmakuView;->addDanmaku(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)V

    return-void
.end method

.method public createDanmaku(I)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget-object v2, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    invoke-virtual {v0, p1, v2}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(ILmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v1
.end method

.method public fini()V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->release()V

    iput-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    :cond_0
    iput-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    iput-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuContext:Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    iput-object v1, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public getCurrentTime()J
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->getCurrentTime()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public getDensity()F
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mParser:Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;

    invoke-virtual {v0}, Lmaster/flame/danmaku/danmaku/parser/BaseDanmakuParser;->getDisplayer()Lmaster/flame/danmaku/danmaku/model/IDisplayer;

    move-result-object v0

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDisplayer;->getDensity()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v1, 0x3f19999a    # 0.6f

    sub-float/2addr v0, v1

    goto :goto_0

    :catchall_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    return v0
.end method

.method public hide()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->hide()V

    :cond_0
    return-void
.end method

.method public pause()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->isPaused()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->pause()V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->resume()V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/BarrageManager$BarrageWrapper;->mDanmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->show()V

    :cond_0
    return-void
.end method
