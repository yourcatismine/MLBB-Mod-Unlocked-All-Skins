.class public Lcom/bytedance/apm/trace/fps/RealFpsTracer;
.super Ljava/lang/Object;
.source "RealFpsTracer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;
    }
.end annotation


# static fields
.field public static final MIN_DROP_FRAME:I = 0x0

.field public static final SCROLL_DISTANCE:Ljava/lang/String; = "distance"

.field public static final SCROLL_TIME:Ljava/lang/String; = "total_scroll_time"

.field public static final SCROLL_VELOCITY:Ljava/lang/String; = "velocity"

.field private static final a:Ljava/lang/String; = "FpsTracer"

.field private static final e:I = 0x64

.field private static final f:I = 0x2710

.field private static final t:J = 0xaL

.field private static final u:Ljava/lang/Long;

.field private static final v:Ljava/lang/Long;

.field private static w:Lcom/bytedance/apm/block/trace/c;


# instance fields
.field private final b:Ljava/lang/String;

.field private volatile c:Z

.field private d:Lcom/bytedance/apm/block/trace/c$a;

.field private g:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

.field private h:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

.field private volatile i:Lcom/bytedance/apm/trace/fps/FpsTracer$b;

.field private volatile j:Lcom/bytedance/apm/trace/fps/FpsTracer$a;

.field private k:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private l:F

.field private m:F

.field private n:F

.field private o:F

.field private p:J

.field private q:J

.field private r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

.field private s:Landroid/view/WindowManager;

.field private final x:Z

.field private final y:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0xc8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->u:Ljava/lang/Long;

    const-wide/16 v0, 0x3e8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->v:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;-><init>(Ljava/lang/String;ZLorg/json/JSONObject;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLorg/json/JSONObject;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    new-instance v0, Lcom/bytedance/apm/block/trace/c$a;

    invoke-direct {v0}, Lcom/bytedance/apm/block/trace/c$a;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d:Lcom/bytedance/apm/block/trace/c$a;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->h:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    const/4 v1, 0x0

    iput v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->l:F

    iput v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->m:F

    iput v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->n:F

    iput v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->o:F

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->p:J

    iput-wide v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->q:J

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->s:Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->x:Z

    iput-object p3, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->y:Lorg/json/JSONObject;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    return-void
.end method

.method static synthetic a(IF)I
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b(IF)I

    move-result p0

    return p0
.end method

.method static synthetic a()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->u:Ljava/lang/Long;

    return-object v0
.end method

.method private a(F)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->g:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    if-eqz v0, :cond_0

    float-to-double v1, p1

    invoke-interface {v0, v1, v2}, Lcom/bytedance/apm/trace/fps/FpsTracer$c;->fpsCallBack(D)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/trace/fps/a;->getInstance()Lcom/bytedance/apm/trace/fps/a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/apm/trace/fps/a;->aggregate(Ljava/lang/String;F)V

    return-void
.end method

.method private a(JJ)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    iget-wide p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->q:J

    const-wide/16 p3, 0x0

    cmp-long v0, p1, p3

    iput-wide p3, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->q:J

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    iget-object p2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d:Lcom/bytedance/apm/block/trace/c$a;

    new-instance p3, Lcom/bytedance/apm/block/trace/c$a;

    invoke-direct {p3}, Lcom/bytedance/apm/block/trace/c$a;-><init>()V

    iput-object p3, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d:Lcom/bytedance/apm/block/trace/c$a;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p3

    new-instance p4, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;

    invoke-direct {p4, p0, p1, p2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$3;-><init>(Lcom/bytedance/apm/trace/fps/RealFpsTracer;Ljava/util/List;Lcom/bytedance/apm/block/trace/c$a;)V

    invoke-virtual {p3, p4}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/fps/RealFpsTracer;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a(F)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    return p0
.end method

.method private static b(IF)I
    .locals 1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    div-int/2addr p0, p1

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    return-object p0
.end method

.method static synthetic b()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->v:Ljava/lang/Long;

    return-object v0
.end method

.method static synthetic c(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->i:Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    return-object p0
.end method

.method private c()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->l:F

    iput v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->m:F

    iput v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->n:F

    iput v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->o:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->p:J

    return-void
.end method

.method static synthetic d(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->j:Lcom/bytedance/apm/trace/fps/FpsTracer$a;

    return-object p0
.end method

.method private d()Z
    .locals 2

    const-string v0, "fps"

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/apm/samplers/c;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic e(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    return-object p0
.end method

.method private e()Z
    .locals 2

    const-string v0, "fps_drop"

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/apm/samplers/c;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic f(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->l:F

    return p0
.end method

.method private f()V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->w:Lcom/bytedance/apm/block/trace/c;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    sget-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->w:Lcom/bytedance/apm/block/trace/c;

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/block/trace/c;->addFpsTracer(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    :cond_0
    return-void
.end method

.method static synthetic g(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->m:F

    return p0
.end method

.method private g()V
    .locals 4

    sget-object v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->w:Lcom/bytedance/apm/block/trace/c;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/block/trace/c;->removeFpsTracer(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->p:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a(JJ)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    :cond_1
    return-void
.end method

.method static synthetic h(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->n:F

    return p0
.end method

.method private h()V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->access$002(Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;J)J

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v4, -0x2

    const/4 v5, -0x2

    const/16 v6, 0x7d5

    const/4 v7, 0x0

    const/4 v8, -0x3

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x18

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->s:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->s:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    new-instance v1, Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$2;-><init>(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic i(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->o:F

    return p0
.end method

.method private i()V
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->s:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    const-wide/16 v2, -0x1

    invoke-static {v1, v2, v3}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->access$002(Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;J)J

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->r:Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;

    invoke-static {v1, v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->access$302(Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    return-void
.end method

.method static synthetic j(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->y:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic k(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->h:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    return-object p0
.end method

.method static synthetic l(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->g:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    return-object p0
.end method

.method static synthetic m(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->i()V

    return-void
.end method

.method public static setFrameTracer(Lcom/bytedance/apm/block/trace/c;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->w:Lcom/bytedance/apm/block/trace/c;

    return-void
.end method

.method public static stackToString(Ljava/util/List;Ljava/lang/StringBuilder;)J
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/trace/i;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")J"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/block/trace/i;

    invoke-virtual {v2}, Lcom/bytedance/apm/block/trace/i;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v3, v2, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long v3, v3

    cmp-long v5, v0, v3

    if-gez v5, :cond_0

    iget v0, v2, Lcom/bytedance/apm/block/trace/i;->durTime:I

    int-to-long v0, v0

    goto :goto_0

    :cond_1
    return-wide v0
.end method


# virtual methods
.method public doBlock(JZ)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d:Lcom/bytedance/apm/block/trace/c$a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/apm/block/trace/c$a;->collect(JZ)V

    return-void
.end method

.method public doDropCompute(JJ)V
    .locals 5

    sub-long/2addr p3, p1

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->q:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->q:J

    :cond_0
    cmp-long p1, p3, v2

    if-gez p1, :cond_1

    return-void

    :cond_1
    monitor-enter p0

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 p2, 0x4e20

    if-le p1, p2, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k:Ljava/util/LinkedList;

    long-to-int p2, p3

    mul-int/lit8 p2, p2, 0x64

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getMonitorFPSStatus()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    return v0
.end method

.method public isNeedTraceFps()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isNeedSalvage()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->e()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public setDropFrameCallback(Lcom/bytedance/apm/trace/fps/FpsTracer$b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->i:Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    return-void
.end method

.method public setIBlockTimeCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->j:Lcom/bytedance/apm/trace/fps/FpsTracer$a;

    return-void
.end method

.method public setIFPSCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->g:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    return-void
.end method

.method public setIFrameCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->h:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    return-void
.end method

.method public setScrollDistance(FF)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->n:F

    iput p2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->o:F

    return-void
.end method

.method public setScrollSpeed(FF)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->l:F

    iput p2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->m:F

    return-void
.end method

.method public start()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->x:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->isNeedTraceFps()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c()V

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->f()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->addScene(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->p:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->c:Z

    return-void
.end method

.method public startRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer$1;-><init>(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->g()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->removeScene(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
