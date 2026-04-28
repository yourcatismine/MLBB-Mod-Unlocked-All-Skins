.class public Lcom/bytedance/article/common/monitor/MonitorFPS;
.super Ljava/lang/Object;
.source "MonitorFPS.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/article/common/monitor/MonitorFPS$a;,
        Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;,
        Lcom/bytedance/article/common/monitor/MonitorFPS$c;,
        Lcom/bytedance/article/common/monitor/MonitorFPS$b;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final a:J = 0xaL

.field private static final b:Ljava/lang/Long;

.field private static final c:Ljava/lang/Long;

.field private static final d:Ljava/lang/Long;

.field private static l:I

.field private static m:Lcom/bytedance/apm/thread/b$b;

.field private static n:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/article/common/monitor/MonitorFPS$a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

.field private f:Landroid/view/WindowManager;

.field private volatile g:Z

.field private h:Lcom/bytedance/article/common/monitor/MonitorFPS$b;

.field private i:Lcom/bytedance/article/common/monitor/MonitorFPS$c;

.field private j:Ljava/lang/String;

.field private k:Landroid/view/Choreographer$FrameCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-wide/16 v0, 0xc8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->b:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    mul-long v0, v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->c:Ljava/lang/Long;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->d:Ljava/lang/Long;

    const/16 v0, 0x78

    sput v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->l:I

    new-instance v0, Lcom/bytedance/article/common/monitor/MonitorFPS$3;

    invoke-direct {v0}, Lcom/bytedance/article/common/monitor/MonitorFPS$3;-><init>()V

    sput-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->m:Lcom/bytedance/apm/thread/b$b;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    sget-object v1, Lcom/bytedance/article/common/monitor/MonitorFPS;->m:Lcom/bytedance/apm/thread/b$b;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->n:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->f:Landroid/view/WindowManager;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->i:Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    iput-object p2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->j:Ljava/lang/String;

    return-void
.end method

.method static synthetic a()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->c:Ljava/lang/Long;

    return-object v0
.end method

.method static synthetic a(Ljava/lang/String;F)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->b(Ljava/lang/String;F)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/MonitorFPS;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    return p0
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/MonitorFPS;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    return p1
.end method

.method static synthetic b(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

    return-object p0
.end method

.method static synthetic b()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->d:Ljava/lang/Long;

    return-object v0
.end method

.method private static b(Ljava/lang/String;F)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/article/common/monitor/MonitorFPS$4;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/article/common/monitor/MonitorFPS$4;-><init>(Ljava/lang/String;F)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->i:Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    return-object p0
.end method

.method static synthetic c()Ljava/lang/Long;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->b:Ljava/lang/Long;

    return-object v0
.end method

.method static synthetic d(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->h:Lcom/bytedance/article/common/monitor/MonitorFPS$b;

    return-object p0
.end method

.method static synthetic d()Ljava/util/HashMap;
    .locals 1

    sget-object v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->n:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic e()I
    .locals 1

    sget v0, Lcom/bytedance/article/common/monitor/MonitorFPS;->l:I

    return v0
.end method

.method static synthetic e(Lcom/bytedance/article/common/monitor/MonitorFPS;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->j:Ljava/lang/String;

    return-object p0
.end method

.method private f()V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->access$002(Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;J)J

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
    iget-object v1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->f:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->f:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->e:Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;

    new-instance v1, Lcom/bytedance/article/common/monitor/MonitorFPS$1;

    invoke-direct {v1, p0}, Lcom/bytedance/article/common/monitor/MonitorFPS$1;-><init>(Lcom/bytedance/article/common/monitor/MonitorFPS;)V

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private g()V
    .locals 2

    new-instance v0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;

    invoke-direct {v0, p0}, Lcom/bytedance/article/common/monitor/MonitorFPS$2;-><init>(Lcom/bytedance/article/common/monitor/MonitorFPS;)V

    iput-object v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->k:Landroid/view/Choreographer$FrameCallback;

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->k:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method


# virtual methods
.method public getMonitorFPSStatus()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    return v0
.end method

.method public setIFPSCallBack(Lcom/bytedance/article/common/monitor/MonitorFPS$b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->h:Lcom/bytedance/article/common/monitor/MonitorFPS$b;

    return-void
.end method

.method public setIFrameCallBack(Lcom/bytedance/article/common/monitor/MonitorFPS$c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->i:Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    return-void
.end method

.method public start()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    invoke-direct {p0}, Lcom/bytedance/article/common/monitor/MonitorFPS;->g()V

    :cond_0
    return-void
.end method

.method public declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->g:Z

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->k:Landroid/view/Choreographer$FrameCallback;

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS;->k:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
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
