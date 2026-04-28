.class final Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;
.super Ljava/lang/Object;
.source "ApiApmHandler.java"

# interfaces
.implements Lcom/bytedance/ttgame/module/apimonitor/IApiCallHandler;


# instance fields
.field private volatile tasksFinished:Z


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->tasksFinished:Z

    return-void
.end method


# virtual methods
.method public synthetic findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/ttgame/module/apimonitor/Handler$-CC;->$default$findMethod(Lcom/bytedance/ttgame/module/apimonitor/Handler;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1
.end method

.method public onApiEnter(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0, p2, p4, p5}, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean p2, p0, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->tasksFinished:Z

    if-nez p2, :cond_2

    const-class p2, Lcom/bytedance/ttgame/library/boot_manager/BootTaskType;

    invoke-virtual {p3, p2}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-class p2, Lcom/bytedance/ttgame/library/boot_manager_api/BootTaskMethodExclude;

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    move-result-object p1

    const-class p2, Lcom/bytedance/ttgame/library/boot_manager/BootTaskType;

    invoke-virtual {p3, p2}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p2

    check-cast p2, Lcom/bytedance/ttgame/library/boot_manager/BootTaskType;

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->waitTasks(Lcom/bytedance/ttgame/library/boot_manager/BootTaskType;)V

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->tasksFinished:Z

    :cond_2
    return-void
.end method

.method public onApiExit(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0, p2, p4, p5}, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;

    return-void
.end method

.method public synthetic parseEntity(Ljava/lang/String;)Lcom/bytedance/ttgame/module/apimonitor/CallingEntity;
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/ttgame/module/apimonitor/Handler$-CC;->$default$parseEntity(Lcom/bytedance/ttgame/module/apimonitor/Handler;Ljava/lang/String;)Lcom/bytedance/ttgame/module/apimonitor/CallingEntity;

    move-result-object p1

    return-object p1
.end method
