.class public Lcom/bytedance/apm/block/trace/e;
.super Ljava/lang/Object;
.source "JankTracer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/block/trace/e$b;,
        Lcom/bytedance/apm/block/trace/e$a;
    }
.end annotation


# static fields
.field private static volatile b:Lcom/bytedance/apm/block/trace/e;

.field private static volatile c:Z

.field private static final d:I


# instance fields
.field private a:Lcom/bytedance/apm/block/trace/e$b;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm/block/trace/e$a;

    invoke-direct {v0}, Lcom/bytedance/apm/block/trace/e$a;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/e;->a:Lcom/bytedance/apm/block/trace/e$b;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/e;)Lcom/bytedance/apm/block/trace/e$b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/e;->a:Lcom/bytedance/apm/block/trace/e$b;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm/block/trace/e;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/block/trace/e;->b:Lcom/bytedance/apm/block/trace/e;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/block/trace/e;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/block/trace/e;->b:Lcom/bytedance/apm/block/trace/e;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/block/trace/e;

    invoke-direct {v1}, Lcom/bytedance/apm/block/trace/e;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/trace/e;->b:Lcom/bytedance/apm/block/trace/e;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm/block/trace/e;->b:Lcom/bytedance/apm/block/trace/e;

    return-object v0
.end method


# virtual methods
.method public doFrame([JJ)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/e;->a:Lcom/bytedance/apm/block/trace/e$b;

    invoke-interface {v0}, Lcom/bytedance/apm/block/trace/e$b;->needFilter()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    new-instance v1, Lcom/bytedance/apm/block/trace/e$1;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/bytedance/apm/block/trace/e$1;-><init>(Lcom/bytedance/apm/block/trace/e;J[J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    sput-boolean p1, Lcom/bytedance/apm/block/trace/e;->c:Z

    goto :goto_0

    :cond_0
    sget-boolean p1, Lcom/bytedance/apm/block/trace/e;->c:Z

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    new-instance p2, Lcom/bytedance/apm/block/trace/e$2;

    invoke-direct {p2, p0}, Lcom/bytedance/apm/block/trace/e$2;-><init>(Lcom/bytedance/apm/block/trace/e;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x0

    sput-boolean p1, Lcom/bytedance/apm/block/trace/e;->c:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public getThreadWithHandler()Lcom/bytedance/apm/thread/d;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    return-object v0
.end method

.method public reportJank(Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public setJankCalculator(Lcom/bytedance/apm/block/trace/e$b;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/e;->a:Lcom/bytedance/apm/block/trace/e$b;

    :cond_0
    return-void
.end method
