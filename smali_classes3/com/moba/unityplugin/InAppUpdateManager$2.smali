.class Lcom/moba/unityplugin/InAppUpdateManager$2;
.super Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;
.source "InAppUpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateManager;->RegisterListener(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result v0

    const-string v1, "InAppUpdateManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "RegisterListener, onFailure: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {p0}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smgetAppUpdateInstallStateUpdatedListenerName(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smgetAppUpdateInfo(Ljava/lang/String;)Lcom/google/android/play/core/appupdate/AppUpdateInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smconvertAppUpdateInfoJson(Ljava/lang/String;Lcom/google/android/play/core/appupdate/AppUpdateInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateManager;->Clear(Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "OnAppUpdateStateFailure"

    invoke-static {p1, v1, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "RegisterListener, onFailure, appUpdateInstallStateUpdatedListener is null"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public onStateUpdate(Lcom/google/android/play/core/install/InstallState;)V
    .locals 11

    const-string v0, "InAppUpdateManager"

    if-nez p1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "RegisterListener, onStateUpdate, installState is null"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-static {p0}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smgetAppUpdateInstallStateUpdatedListenerName(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-static {v1}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smgetAppUpdateInfo(Ljava/lang/String;)Lcom/google/android/play/core/appupdate/AppUpdateInfo;

    move-result-object v2

    const-string v3, "RegisterListener, onStateUpdate, appUpdateInfoName: "

    if-nez v2, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", appUpdateInfo is null"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p1}, Lcom/google/android/play/core/install/InstallState;->packageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/google/android/play/core/install/InstallState;->installStatus()I

    move-result v4

    invoke-virtual {p1}, Lcom/google/android/play/core/install/InstallState;->installErrorCode()I

    move-result v5

    invoke-virtual {p1}, Lcom/google/android/play/core/install/InstallState;->bytesDownloaded()J

    move-result-wide v6

    invoke-virtual {p1}, Lcom/google/android/play/core/install/InstallState;->totalBytesToDownload()J

    move-result-wide v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", packageName: "

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", installStatus: "

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/moba/unityplugin/InAppUpdateProxy;->getInstallStatusString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", installErrorCode: "

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/moba/unityplugin/InAppUpdateProxy;->getInstallErrorCodeString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", bytesDownloaded: "

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", totalBytesToDownload: "

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-static {v1, p1}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smconvertInstallStateJson(Ljava/lang/String;Lcom/google/android/play/core/install/InstallState;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnAppUpdateStateUpdate"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void

    :cond_7
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "RegisterListener, onStateUpdate, appUpdateInstallStateUpdatedListener is null"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method public bridge synthetic onStateUpdate(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/google/android/play/core/install/InstallState;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/InAppUpdateManager$2;->onStateUpdate(Lcom/google/android/play/core/install/InstallState;)V

    return-void
.end method
