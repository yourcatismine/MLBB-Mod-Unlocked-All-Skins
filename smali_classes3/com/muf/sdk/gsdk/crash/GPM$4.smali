.class Lcom/muf/sdk/gsdk/crash/GPM$4;
.super Ljava/lang/Object;
.source "GPM.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/gsdk/crash/GPM;->InitJava(Landroid/app/Application;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$app:Landroid/app/Application;

.field private final synthetic val$gameProcess:Z

.field private final synthetic val$unityActivity:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ZLandroid/app/Application;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/gsdk/crash/GPM$4;->val$unityActivity:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/muf/sdk/gsdk/crash/GPM$4;->val$gameProcess:Z

    iput-object p3, p0, Lcom/muf/sdk/gsdk/crash/GPM$4;->val$app:Landroid/app/Application;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    new-instance v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    invoke-direct {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;-><init>()V

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$5()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->aid(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$6()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->channel(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/muf/sdk/gsdk/crash/GPM$4;->val$unityActivity:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->gameActivityName(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$7()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->serverRegion(I)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$0()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->debug(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$8()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->userId(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$9()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->appName(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/muf/sdk/gsdk/crash/GPM$4;->val$gameProcess:Z

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isGameProcess(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$10()Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->deviceConfigReadyListener(Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$11()Lcom/bytedance/crash/upload/CrashUploadHandler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->crashUploadHandler(Lcom/bytedance/crash/upload/CrashUploadHandler;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$12()Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->networkClientListener(Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$13()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableNewAnrMonitor(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    move-result-object v1

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$13()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableAnrCheck(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    const-string v1, "1"

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$14()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "app_version"

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$15()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v2, "version_code"

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$14()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v2, "update_version_code"

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$16()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->params(Ljava/util/Map;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->build()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v1

    iget-object v2, p0, Lcom/muf/sdk/gsdk/crash/GPM$4;->val$app:Landroid/app/Application;

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->init(Landroid/app/Application;Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/muf/sdk/gsdk/crash/GPM;->access$17(Z)V

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->SetBuildid()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$0()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Init 1, Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GPM"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
