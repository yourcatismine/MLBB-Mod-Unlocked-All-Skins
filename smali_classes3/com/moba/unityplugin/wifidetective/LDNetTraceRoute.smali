.class public Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;
.super Ljava/lang/Object;
.source "LDNetTraceRoute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;,
        Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$TraceTask;
    }
.end annotation


# static fields
.field private static instance:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

.field private static isStopAllTask:Z

.field private static listTask:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->listTask:Ljava/util/List;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->isStopAllTask:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "LDNetTraceRoute"

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->tag:Ljava/lang/String;

    return-void
.end method

.method public static getInstance()Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->instance:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    if-nez v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    invoke-direct {v0}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->instance:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->instance:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    return-object v0
.end method


# virtual methods
.method public StopTrac(Z)V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->isStopAllTask:Z

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->listTask:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    sget-object p1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->listTask:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->listTask:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;

    invoke-virtual {v1, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public resetInstance()V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->instance:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->instance:Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    :cond_0
    return-void
.end method

.method public startTraceRoute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LDNetTraceRoute"

    const-string/jumbo v1, "startTraceRoute:"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->StopTrac(Z)V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->isStopAllTask:Z

    new-instance v2, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;

    invoke-direct {v2, p0, v0, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;-><init>(Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;ILjava/lang/String;)V

    :try_start_0
    invoke-virtual {v2, p2, p3}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->SetUnityObject(Ljava/lang/String;Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/Void;

    invoke-virtual {v2, p1}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    sget-object p1, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->listTask:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    invoke-virtual {v2, v0}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    :goto_0
    return-void
.end method
