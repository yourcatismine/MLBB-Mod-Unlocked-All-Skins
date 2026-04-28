.class public Lcom/bytedance/crash/anr/e;
.super Ljava/lang/Object;
.source "ANRThread.java"


# static fields
.field private static b:J = 0x0L

.field private static e:Z = true


# instance fields
.field private final a:Lcom/bytedance/crash/anr/c;

.field private c:Z

.field private final d:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Lcom/bytedance/crash/anr/c;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/crash/anr/e$1;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/anr/e$1;-><init>(Lcom/bytedance/crash/anr/e;)V

    iput-object v0, p0, Lcom/bytedance/crash/anr/e;->d:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/bytedance/crash/anr/e;->a:Lcom/bytedance/crash/anr/c;

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableKillHistory()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    sput-boolean p1, Lcom/bytedance/crash/anr/e;->e:Z

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object p1

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/e;->b:J

    return-wide p0
.end method

.method static synthetic a(Lcom/bytedance/crash/anr/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/crash/anr/e;->c:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/crash/anr/e;)Lcom/bytedance/crash/anr/c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/anr/e;->a:Lcom/bytedance/crash/anr/c;

    return-object p0
.end method

.method public static isRunning()Z
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/bytedance/crash/anr/e;->b:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3a98

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static shouldEnableNewAnr()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/e;->e:Z

    return v0
.end method


# virtual methods
.method public rePostWhenCrash()V
    .locals 0

    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/anr/e;->c:Z

    return-void
.end method
