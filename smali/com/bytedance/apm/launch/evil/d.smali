.class public Lcom/bytedance/apm/launch/evil/d;
.super Ljava/lang/Object;
.source "LaunchSleepDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/launch/evil/d$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "MessageQueue.nativePollOnce"

.field private static final b:Ljava/lang/String; = "is_launch_sleep"

.field private static final c:Ljava/lang/String; = "/proc/%d/task/%d/status"

.field private static final d:Ljava/lang/String; = "launch_sleep_detector"

.field private static volatile e:Z = false

.field private static final f:J = 0xaL

.field private static g:Z

.field private static h:Lcom/bytedance/apm/launch/evil/d$a;

.field private static i:J

.field private static j:J

.field private static k:Ljava/lang/String;

.field private static l:J

.field private static m:J

.field private static n:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget-object v0, Lcom/bytedance/apm/launch/evil/d$a;->NONE:Lcom/bytedance/apm/launch/evil/d$a;

    sput-object v0, Lcom/bytedance/apm/launch/evil/d;->h:Lcom/bytedance/apm/launch/evil/d$a;

    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/bytedance/apm/launch/evil/d;->i:J

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/bytedance/apm/launch/evil/d;->j:J

    const-string v2, ""

    sput-object v2, Lcom/bytedance/apm/launch/evil/d;->k:Ljava/lang/String;

    const-wide/16 v2, 0x1f40

    sput-wide v2, Lcom/bytedance/apm/launch/evil/d;->l:J

    sput-wide v0, Lcom/bytedance/apm/launch/evil/d;->m:J

    new-instance v0, Lcom/bytedance/apm/launch/evil/d$1;

    invoke-direct {v0}, Lcom/bytedance/apm/launch/evil/d$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/launch/evil/d;->n:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/launch/evil/d;->j:J

    return-wide p0
.end method

.method static synthetic a(Lcom/bytedance/apm/launch/evil/d$a;)Lcom/bytedance/apm/launch/evil/d$a;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/launch/evil/d;->h:Lcom/bytedance/apm/launch/evil/d$a;

    return-object p0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/launch/evil/d;->k:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(JLjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/apm/launch/evil/d;->b(JLjava/lang/String;)V

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/launch/evil/d;->e:Z

    return v0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/launch/evil/d;->g:Z

    return p0
.end method

.method static synthetic b(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/launch/evil/d;->m:J

    return-wide p0
.end method

.method static synthetic b()Lcom/bytedance/apm/launch/evil/d$a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/launch/evil/d;->h:Lcom/bytedance/apm/launch/evil/d$a;

    return-object v0
.end method

.method private static b(JLjava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/launch/evil/d$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/apm/launch/evil/d$4;-><init>(JLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic c()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/launch/evil/d;->i:J

    return-wide v0
.end method

.method static synthetic c(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/launch/evil/d;->i:J

    return-wide p0
.end method

.method static synthetic d()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/launch/evil/d;->g:Z

    return v0
.end method

.method static synthetic e()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/launch/evil/d;->k:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic f()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/launch/evil/d;->j:J

    return-wide v0
.end method

.method static synthetic g()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/launch/evil/d;->m:J

    return-wide v0
.end method

.method public static startDetect()V
    .locals 5

    invoke-static {}, Lcom/bytedance/apm/launch/i;->getFirstActivityIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/bytedance/apm/launch/evil/d;->e:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/launch/evil/d;->e:Z

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "/proc/%d/task/%d/status"

    invoke-static {v1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm/launch/evil/d;->n:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/bytedance/apm/launch/evil/d$2;

    invoke-direct {v2, v0}, Lcom/bytedance/apm/launch/evil/d$2;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/thread/a;->getDefaultMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/launch/evil/d$3;

    invoke-direct {v1}, Lcom/bytedance/apm/launch/evil/d$3;-><init>()V

    sget-wide v2, Lcom/bytedance/apm/launch/evil/d;->l:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static stopDetect()V
    .locals 2

    sget-boolean v0, Lcom/bytedance/apm/launch/evil/d;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/launch/evil/d;->e:Z

    sget-object v0, Lcom/bytedance/apm/launch/evil/d$a;->NONE:Lcom/bytedance/apm/launch/evil/d$a;

    sput-object v0, Lcom/bytedance/apm/launch/evil/d;->h:Lcom/bytedance/apm/launch/evil/d$a;

    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/bytedance/apm/launch/evil/d;->i:J

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/bytedance/apm/launch/evil/d;->j:J

    const-string v0, ""

    sput-object v0, Lcom/bytedance/apm/launch/evil/d;->k:Ljava/lang/String;

    return-void
.end method
