.class public Lcom/bytedance/crash/runtime/task/b;
.super Lcom/bytedance/crash/runtime/task/a;
.source "CommonParamsTask.java"


# static fields
.field private static a:Lcom/bytedance/crash/runtime/task/b;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/os/Handler;JJLandroid/content/Context;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/bytedance/crash/runtime/task/a;-><init>(Landroid/os/Handler;JJ)V

    return-void
.end method

.method public static get()Lcom/bytedance/crash/runtime/task/b;
    .locals 8

    sget-object v0, Lcom/bytedance/crash/runtime/task/b;->a:Lcom/bytedance/crash/runtime/task/b;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/runtime/task/b;

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v2

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x7530

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/crash/runtime/task/b;-><init>(Landroid/os/Handler;JJLandroid/content/Context;)V

    sput-object v0, Lcom/bytedance/crash/runtime/task/b;->a:Lcom/bytedance/crash/runtime/task/b;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/task/b;->a:Lcom/bytedance/crash/runtime/task/b;

    return-object v0
.end method

.method public static updateWhenChange()V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/runtime/task/b;->get()Lcom/bytedance/crash/runtime/task/b;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public bridge synthetic getHandler()Landroid/os/Handler;
    .locals 1

    invoke-super {p0}, Lcom/bytedance/crash/runtime/task/a;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getParamsMapRaw()Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    :try_start_1
    invoke-static {v0}, Lcom/bytedance/crash/runtime/d;->unavailableParams(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/task/b;->a()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/runtime/task/b;->a(J)V

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/q;->getInstance()Lcom/bytedance/crash/runtime/q;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/entity/c;->getAllData()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/crash/runtime/q;->update(Ljava/util/Map;Lorg/json/JSONArray;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method
