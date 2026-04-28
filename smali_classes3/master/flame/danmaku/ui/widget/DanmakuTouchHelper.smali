.class public Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;
.super Ljava/lang/Object;
.source "DanmakuTouchHelper.java"


# instance fields
.field private danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

.field private mDanmakuBounds:Landroid/graphics/RectF;

.field private final mOnGestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private final mTouchDelegate:Landroid/view/GestureDetector;

.field private mXOff:F

.field private mYOff:F


# direct methods
.method private constructor <init>(Lmaster/flame/danmaku/controller/IDanmakuView;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;

    invoke-direct {v0, p0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$1;-><init>(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)V

    iput-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mOnGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mDanmakuBounds:Landroid/graphics/RectF;

    new-instance v1, Landroid/view/GestureDetector;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mTouchDelegate:Landroid/view/GestureDetector;

    return-void
.end method

.method static synthetic access$0(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Lmaster/flame/danmaku/controller/IDanmakuView;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    return-object p0
.end method

.method static synthetic access$1(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;F)V
    .locals 0

    iput p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mXOff:F

    return-void
.end method

.method static synthetic access$2(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;F)V
    .locals 0

    iput p1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mYOff:F

    return-void
.end method

.method static synthetic access$3(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;FF)Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 0

    invoke-direct {p0, p1, p2}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->touchHitDanmaku(FF)Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;Lmaster/flame/danmaku/danmaku/model/IDanmakus;Z)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->performDanmakuClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$5(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Z
    .locals 0

    invoke-direct {p0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->performViewClick()Z

    move-result p0

    return p0
.end method

.method static synthetic access$6(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mDanmakuBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$7(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)F
    .locals 0

    iget p0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mXOff:F

    return p0
.end method

.method static synthetic access$8(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;)F
    .locals 0

    iget p0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mYOff:F

    return p0
.end method

.method public static declared-synchronized instance(Lmaster/flame/danmaku/controller/IDanmakuView;)Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;
    .locals 2

    const-class v0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;

    invoke-direct {v1, p0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;-><init>(Lmaster/flame/danmaku/controller/IDanmakuView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private performDanmakuClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;Z)Z
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->getOnDanmakuClickListener()Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;->onDanmakuLongClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;)Z

    move-result p1

    return p1

    :cond_0
    invoke-interface {v0, p1}, Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;->onDanmakuClick(Lmaster/flame/danmaku/danmaku/model/IDanmakus;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private performViewClick()Z
    .locals 2

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0}, Lmaster/flame/danmaku/controller/IDanmakuView;->getOnDanmakuClickListener()Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v0, v1}, Lmaster/flame/danmaku/controller/IDanmakuView$OnDanmakuClickListener;->onViewClick(Lmaster/flame/danmaku/controller/IDanmakuView;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private touchHitDanmaku(FF)Lmaster/flame/danmaku/danmaku/model/IDanmakus;
    .locals 3

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;

    invoke-direct {v0}, Lmaster/flame/danmaku/danmaku/model/android/Danmakus;-><init>()V

    iget-object v1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mDanmakuBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    iget-object v1, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->danmakuView:Lmaster/flame/danmaku/controller/IDanmakuView;

    invoke-interface {v1}, Lmaster/flame/danmaku/controller/IDanmakuView;->getCurrentVisibleDanmakus()Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$2;

    invoke-direct {v2, p0, p1, p2, v0}, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper$2;-><init>(Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;FFLmaster/flame/danmaku/danmaku/model/IDanmakus;)V

    invoke-interface {v1, v2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->forEachSync(Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lmaster/flame/danmaku/ui/widget/DanmakuTouchHelper;->mTouchDelegate:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
