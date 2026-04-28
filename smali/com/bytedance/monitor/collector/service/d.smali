.class public Lcom/bytedance/monitor/collector/service/d;
.super Ljava/lang/Object;
.source "ServiceTrackMonitor.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field private static a:Lcom/bytedance/monitor/collector/service/d;

.field private static b:Lcom/bytedance/monitor/collector/service/c;

.field private static c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private d:Landroid/os/Handler$Callback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/monitor/collector/service/d;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/service/d;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/collector/service/d;->a:Lcom/bytedance/monitor/collector/service/d;

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/monitor/collector/service/d;->b:Lcom/bytedance/monitor/collector/service/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearCurrentService()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/monitor/collector/service/d;->b:Lcom/bytedance/monitor/collector/service/c;

    return-void
.end method

.method public static getCurrentService()Lcom/bytedance/monitor/collector/service/c;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/service/d;->b:Lcom/bytedance/monitor/collector/service/c;

    return-object v0
.end method

.method public static getInstance()Lcom/bytedance/monitor/collector/service/d;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/service/d;->a:Lcom/bytedance/monitor/collector/service/d;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized getServiceComponentName(Landroid/os/IBinder;)Ljava/lang/String;
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/bytedance/monitor/collector/service/d;->c:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/util/a;->currentActivityThread()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mServices"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/bytedance/monitor/collector/service/d;->c:Ljava/util/Map;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    :try_start_2
    sget-object v0, Lcom/bytedance/monitor/collector/service/d;->c:Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/monitor/collector/service/d;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Service;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v1, p1

    :cond_1
    monitor-exit p0

    return-object v1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/monitor/collector/service/b;->isServiceMessage(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/bytedance/monitor/collector/service/c;->fetchServiceName(Landroid/os/Message;)Lcom/bytedance/monitor/collector/service/c;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/service/d;->b:Lcom/bytedance/monitor/collector/service/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/service/d;->d:Landroid/os/Handler$Callback;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Landroid/os/Handler$Callback;->handleMessage(Landroid/os/Message;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public start()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/bytedance/monitor/util/a;->getHInActivityThread()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    const-class v1, Landroid/os/Handler;

    const-string v2, "mCallback"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler$Callback;

    iput-object v2, p0, Lcom/bytedance/monitor/collector/service/d;->d:Landroid/os/Handler$Callback;

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
