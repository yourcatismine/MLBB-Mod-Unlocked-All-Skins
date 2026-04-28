.class public Lcom/bytedance/apm/trace/fps/FpsTracer;
.super Ljava/lang/Object;
.source "FpsTracer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;,
        Lcom/bytedance/apm/trace/fps/FpsTracer$a;,
        Lcom/bytedance/apm/trace/fps/FpsTracer$d;,
        Lcom/bytedance/apm/trace/fps/FpsTracer$c;,
        Lcom/bytedance/apm/trace/fps/FpsTracer$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "modify scene on work thread."

.field private static final b:Ljava/lang/String; = "FpsTracer"

.field private static final c:Ljava/lang/String; = "total_scroll_time"

.field private static final d:Ljava/lang/String; = "scroll_speed"

.field private static final g:I = 0x64

.field private static final h:I = 0x2710

.field private static i:Z = false

.field private static final p:I = 0x0

.field private static final w:J = 0xaL

.field private static final x:Ljava/lang/Long;

.field private static final y:Ljava/lang/Long;


# instance fields
.field private final A:Lorg/json/JSONObject;

.field private B:J

.field private C:J

.field private D:I

.field private e:Ljava/lang/String;

.field private volatile f:Z

.field private j:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

.field private k:Lcom/bytedance/apm/trace/fps/FpsTracer$b;

.field private l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

.field private m:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

.field private n:Landroid/view/Choreographer$FrameCallback;

.field private o:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private q:F

.field private r:F

.field private s:F

.field private t:F

.field private u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

.field private v:Landroid/view/WindowManager;

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0xc8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/trace/fps/FpsTracer;->x:Ljava/lang/Long;

    const-wide/16 v0, 0x3e8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/trace/fps/FpsTracer;->y:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;-><init>(Ljava/lang/String;ZLorg/json/JSONObject;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLorg/json/JSONObject;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->m:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    const/4 v2, 0x0

    iput v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->q:F

    iput v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->r:F

    iput v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->s:F

    iput v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->t:F

    iput-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    iput-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->v:Landroid/view/WindowManager;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->B:J

    iput-wide v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    iput v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->D:I

    iput-object p3, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->A:Lorg/json/JSONObject;

    sget-boolean v0, Lcom/bytedance/apm/trace/fps/FpsTracer;->i:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-direct {v0, p1, p2, p3}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;-><init>(Ljava/lang/String;ZLorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->z:Z

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    return-void
.end method

.method static synthetic a(IF)I
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->b(IF)I

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/fps/FpsTracer;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->B:J

    return-wide p1
.end method

.method static synthetic a()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/fps/FpsTracer;->x:Ljava/lang/Long;

    return-object v0
.end method

.method private a(JJ)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    return-void

    :cond_0
    sub-long/2addr p3, p1

    const-wide/32 p1, 0xf4240

    div-long p1, p3, p1

    cmp-long v0, p1, v2

    if-gtz v0, :cond_1

    return-void

    :cond_1
    monitor-enter p0

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 p2, 0x4e20

    if-le p1, p2, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    long-to-int p2, p3

    div-int/lit16 p2, p2, 0x2710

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

.method static synthetic a(Lcom/bytedance/apm/trace/fps/FpsTracer;JJ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/apm/trace/fps/FpsTracer;->a(JJ)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/fps/FpsTracer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    return p0
.end method

.method public static addScene(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/apm/block/h;->addScene(Ljava/lang/String;)V

    return-void
.end method

.method private static b(IF)I
    .locals 1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    add-int/lit8 v0, p1, -0x1

    add-int/2addr p0, v0

    div-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/trace/fps/FpsTracer;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    return-object p0
.end method

.method static synthetic b()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/fps/FpsTracer;->y:Ljava/lang/Long;

    return-object v0
.end method

.method static synthetic c(Lcom/bytedance/apm/trace/fps/FpsTracer;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->B:J

    return-wide v0
.end method

.method private c()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->q:F

    iput v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->r:F

    iput v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->s:F

    iput v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->t:F

    return-void
.end method

.method static synthetic d(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->m:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    return-object p0
.end method

.method private d()Z
    .locals 2

    const-string v0, "fps"

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/apm/samplers/c;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic e(Lcom/bytedance/apm/trace/fps/FpsTracer;)I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->D:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->D:I

    return v0
.end method

.method private e()Z
    .locals 2

    const-string v0, "fps_drop"

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/apm/samplers/c;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic f(Lcom/bytedance/apm/trace/fps/FpsTracer;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    return-wide v0
.end method

.method private f()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->j()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static synthetic g(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->k:Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    return-object p0
.end method

.method private g()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->k()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->n:Landroid/view/Choreographer$FrameCallback;

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->n:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->l()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    return-void
.end method

.method public static getInjectScene()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/block/h;->getInjectScene()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic h(Lcom/bytedance/apm/trace/fps/FpsTracer;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    return-object p0
.end method

.method private h()V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;->access$002(Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;J)J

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
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->v:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->v:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    new-instance v1, Lcom/bytedance/apm/trace/fps/FpsTracer$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/trace/fps/FpsTracer$2;-><init>(Lcom/bytedance/apm/trace/fps/FpsTracer;)V

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic i(Lcom/bytedance/apm/trace/fps/FpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->q:F

    return p0
.end method

.method private i()V
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->v:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    const-wide/16 v2, -0x1

    invoke-static {v1, v2, v3}, Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;->access$002(Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;J)J

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->u:Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;

    invoke-static {v1, v0}, Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;->access$302(Lcom/bytedance/apm/trace/fps/FpsTracer$FPSRecordView;I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    return-void
.end method

.method static synthetic j(Lcom/bytedance/apm/trace/fps/FpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->r:F

    return p0
.end method

.method private j()V
    .locals 5

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->B:J

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    const/4 v2, 0x0

    iput v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->D:I

    new-instance v3, Lcom/bytedance/apm/trace/fps/FpsTracer$3;

    invoke-direct {v3, p0}, Lcom/bytedance/apm/trace/fps/FpsTracer$3;-><init>(Lcom/bytedance/apm/trace/fps/FpsTracer;)V

    iput-object v3, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->n:Landroid/view/Choreographer$FrameCallback;

    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->n:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v3, v4}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iput-boolean v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->B:J

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    iput v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->D:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->n:Landroid/view/Choreographer$FrameCallback;

    :goto_0
    return-void
.end method

.method static synthetic k(Lcom/bytedance/apm/trace/fps/FpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->s:F

    return p0
.end method

.method private k()V
    .locals 6

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->C:J

    iget-wide v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->B:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    iget v2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->D:I

    const/4 v3, 0x1

    if-gt v2, v3, :cond_0

    goto :goto_0

    :cond_0
    sub-int/2addr v2, v3

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    mul-long v2, v2, v4

    mul-long v2, v2, v4

    div-long/2addr v2, v0

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->j:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    if-eqz v0, :cond_1

    long-to-double v4, v2

    invoke-interface {v0, v4, v5}, Lcom/bytedance/apm/trace/fps/FpsTracer$c;->fpsCallBack(D)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/trace/fps/a;->getInstance()Lcom/bytedance/apm/trace/fps/a;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    long-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/trace/fps/a;->aggregate(Ljava/lang/String;F)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic l(Lcom/bytedance/apm/trace/fps/FpsTracer;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->t:F

    return p0
.end method

.method private l()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->o:Ljava/util/LinkedList;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v1

    new-instance v2, Lcom/bytedance/apm/trace/fps/FpsTracer$4;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/apm/trace/fps/FpsTracer$4;-><init>(Lcom/bytedance/apm/trace/fps/FpsTracer;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method static synthetic m(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->A:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic n(Lcom/bytedance/apm/trace/fps/FpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->j:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    return-object p0
.end method

.method static synthetic o(Lcom/bytedance/apm/trace/fps/FpsTracer;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->i()V

    return-void
.end method

.method public static removeScene(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/apm/block/h;->removeScene(Ljava/lang/String;)V

    return-void
.end method

.method public static setFullFpsTracer(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->i:Z

    return-void
.end method


# virtual methods
.method public getMonitorFPSStatus()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    return v0
.end method

.method public isNeedTraceFps()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isNeedSalvage()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->e()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setDropFrameCallback(Lcom/bytedance/apm/trace/fps/FpsTracer$b;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setDropFrameCallback(Lcom/bytedance/apm/trace/fps/FpsTracer$b;)V

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->k:Lcom/bytedance/apm/trace/fps/FpsTracer$b;

    return-void
.end method

.method public setIBlockTimeCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$a;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setIBlockTimeCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$a;)V

    :cond_0
    return-void
.end method

.method public setIFPSCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$c;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setIFPSCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$c;)V

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->j:Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    return-void
.end method

.method public setIFrameCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$d;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setIFrameCallBack(Lcom/bytedance/apm/trace/fps/FpsTracer$d;)V

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->m:Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    return-void
.end method

.method public setScrollDistance(FF)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setScrollDistance(FF)V

    return-void

    :cond_0
    iput p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->s:F

    iput p2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->t:F

    return-void
.end method

.method public setScrollSpeed(FF)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->setScrollSpeed(FF)V

    return-void

    :cond_0
    iput p1, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->q:F

    iput p2, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->r:F

    return-void
.end method

.method public start()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->start()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->z:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->isNeedTraceFps()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->c()V

    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->f()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->addScene(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->f:Z

    return-void
.end method

.method public startRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->startRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/bytedance/apm/trace/fps/FpsTracer$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/trace/fps/FpsTracer$1;-><init>(Lcom/bytedance/apm/trace/fps/FpsTracer;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->l:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->g()V

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/FpsTracer;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/FpsTracer;->removeScene(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
