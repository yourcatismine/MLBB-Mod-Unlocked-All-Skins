.class public final Lcom/moba/unityplugin/InAppUpdateProxy;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;,
        Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;,
        Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;,
        Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "InAppUpdateProxy"

.field private static mActivityResultCallback:Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;

.field private static mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

.field private static mDebug:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetmDebug()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    return v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAppUpdateInfo(Landroid/content/Context;Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateProxy;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    const-string p0, "API 21"

    invoke-interface {p1, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;->onFailure(Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    sget-boolean v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    const-string v1, "InAppUpdateProxy"

    if-eqz v0, :cond_2

    const-string v0, "checkAppUpdateInfo..."

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :try_start_0
    sget-object v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    if-nez v0, :cond_3

    invoke-static {p0}, Lcom/google/android/play/core/appupdate/AppUpdateManagerFactory;->create(Landroid/content/Context;)Lcom/google/android/play/core/appupdate/AppUpdateManager;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    :cond_3
    sget-object p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    invoke-interface {p0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->getAppUpdateInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    new-instance v0, Lcom/moba/unityplugin/InAppUpdateProxy$1;

    invoke-direct {v0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$1;-><init>(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    new-instance v0, Lcom/moba/unityplugin/InAppUpdateProxy$2;

    invoke-direct {v0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$2;-><init>(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    new-instance v0, Lcom/moba/unityplugin/InAppUpdateProxy$3;

    invoke-direct {v0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$3;-><init>(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "checkAppUpdateInfo, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-eqz p1, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;->onFailure(Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static completeUpdate(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    const-string v1, "InAppUpdateProxy"

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "completeUpdate, AppUpdateManager is null"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p0, :cond_1

    const-string v0, "AppUpdateManager is null"

    invoke-interface {p0, v0}, Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;->onFailure(Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    :try_start_0
    invoke-interface {v0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->completeUpdate()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v2, Lcom/moba/unityplugin/InAppUpdateProxy$4;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$4;-><init>(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    new-instance v2, Lcom/moba/unityplugin/InAppUpdateProxy$5;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$5;-><init>(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    new-instance v2, Lcom/moba/unityplugin/InAppUpdateProxy$6;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$6;-><init>(Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v2, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "completeUpdate, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    if-eqz p0, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;->onFailure(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public static getAppUpdateTypeString(I)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "FLEXIBLE"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "IMMEDIATE"

    return-object p0

    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInstallErrorCodeString(I)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "NO_ERROR"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "NO_ERROR_PARTIALLY_ALLOWED"

    return-object p0

    :cond_1
    const/4 v0, -0x2

    if-ne p0, v0, :cond_2

    const-string p0, "ERROR_UNKNOWN"

    return-object p0

    :cond_2
    const/4 v0, -0x3

    if-ne p0, v0, :cond_3

    const-string p0, "ERROR_API_NOT_AVAILABLE"

    return-object p0

    :cond_3
    const/4 v0, -0x4

    if-ne p0, v0, :cond_4

    const-string p0, "ERROR_INVALID_REQUEST"

    return-object p0

    :cond_4
    const/4 v0, -0x5

    if-ne p0, v0, :cond_5

    const-string p0, "ERROR_INSTALL_UNAVAILABLE"

    return-object p0

    :cond_5
    const/4 v0, -0x6

    if-ne p0, v0, :cond_6

    const-string p0, "ERROR_INSTALL_NOT_ALLOWED"

    return-object p0

    :cond_6
    const/4 v0, -0x7

    if-ne p0, v0, :cond_7

    const-string p0, "ERROR_DOWNLOAD_NOT_PRESENT"

    return-object p0

    :cond_7
    const/16 v0, -0x64

    if-ne p0, v0, :cond_8

    const-string p0, "ERROR_INTERNAL_ERROR"

    return-object p0

    :cond_8
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInstallStatusString(I)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "UNKNOWN"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "PENDING"

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string p0, "DOWNLOADING"

    return-object p0

    :cond_2
    const/16 v0, 0xb

    if-ne p0, v0, :cond_3

    const-string p0, "DOWNLOADED"

    return-object p0

    :cond_3
    const/4 v0, 0x3

    if-ne p0, v0, :cond_4

    const-string p0, "INSTALLING"

    return-object p0

    :cond_4
    const/4 v0, 0x4

    if-ne p0, v0, :cond_5

    const-string p0, "INSTALLED"

    return-object p0

    :cond_5
    const/4 v0, 0x5

    if-ne p0, v0, :cond_6

    const-string p0, "FAILED"

    return-object p0

    :cond_6
    const/4 v0, 0x6

    if-ne p0, v0, :cond_7

    const-string p0, "CANCELED"

    return-object p0

    :cond_7
    const/16 v0, 0xa

    if-ne p0, v0, :cond_8

    const-string p0, "REQUIRES_UI_INTENT"

    return-object p0

    :cond_8
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUpdateAvailabilityString(I)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, "UNKNOWN"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "UPDATE_NOT_AVAILABLE"

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    const-string p0, "UPDATE_AVAILABLE"

    return-object p0

    :cond_2
    const/4 v0, 0x3

    if-ne p0, v0, :cond_3

    const-string p0, "DEVELOPER_TRIGGERED_UPDATE_IN_PROGRESS"

    return-object p0

    :cond_3
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isAvailable()Z
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    :try_start_0
    const-string v0, "com.google.android.play.core.appupdate.AppUpdateManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    const/4 v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "isAvailable, Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InAppUpdateProxy"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return v2
.end method

.method public static onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x1b58

    if-ne p0, v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mActivityResultCallback:Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1, p2}, Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;->onResult(IILandroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public static registerListener(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    if-nez v0, :cond_1

    sget-boolean p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz p0, :cond_0

    const-string p0, "InAppUpdateProxy"

    const-string v0, "registerListener, AppUpdateManager is null"

    invoke-static {p0, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-interface {v0, p0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->registerListener(Lcom/google/android/play/core/install/InstallStateUpdatedListener;)V

    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    return-void
.end method

.method public static startUpdateFlowForResult(Lcom/google/android/play/core/appupdate/AppUpdateInfo;ILandroid/app/Activity;Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;)Z
    .locals 8

    sget-object v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x1b58

    const-string/jumbo v5, "startUpdateFlowForResult, appUpdateType: "

    const-string v6, "InAppUpdateProxy"

    if-nez v0, :cond_3

    sget-boolean p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", AppUpdateManager is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p3, :cond_1

    invoke-interface {p3, v4, v3, v1}, Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;->onResult(IILandroid/content/Intent;)V

    :cond_1
    if-eqz p4, :cond_2

    const-string p0, "AppUpdateManager is null"

    invoke-virtual {p4, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;->onFailure(Ljava/lang/String;)V

    :cond_2
    return v2

    :cond_3
    if-nez p0, :cond_7

    sget-boolean p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz p0, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", appUpdateInfo is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-eqz p3, :cond_5

    invoke-interface {p3, v4, v3, v1}, Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;->onResult(IILandroid/content/Intent;)V

    :cond_5
    if-eqz p4, :cond_6

    const-string p0, "AppUpdateInfo is null"

    invoke-virtual {p4, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;->onFailure(Ljava/lang/String;)V

    :cond_6
    return v2

    :cond_7
    sget-boolean v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    sput-object p3, Lcom/moba/unityplugin/InAppUpdateProxy;->mActivityResultCallback:Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;

    :try_start_0
    invoke-static {v3}, Lcom/google/android/play/core/appupdate/AppUpdateOptions;->newBuilder(I)Lcom/google/android/play/core/appupdate/AppUpdateOptions$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/play/core/appupdate/AppUpdateOptions$Builder;->build()Lcom/google/android/play/core/appupdate/AppUpdateOptions;

    move-result-object v0

    sget-object v7, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    invoke-interface {v7, p0, p2, v0, v4}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->startUpdateFlowForResult(Lcom/google/android/play/core/appupdate/AppUpdateInfo;Landroid/app/Activity;Lcom/google/android/play/core/appupdate/AppUpdateOptions;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p2, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz p2, :cond_9

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", Throwable: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    if-eqz p3, :cond_a

    invoke-interface {p3, v4, v3, v1}, Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;->onResult(IILandroid/content/Intent;)V

    :cond_a
    if-eqz p4, :cond_b

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "startUpdateFlowForResult, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;->onFailure(Ljava/lang/String;)V

    :cond_b
    :goto_0
    return v2
.end method

.method public static unregisterListener(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/InAppUpdateProxy;->mAppUpdateManager:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    if-nez v0, :cond_1

    sget-boolean p0, Lcom/moba/unityplugin/InAppUpdateProxy;->mDebug:Z

    if-eqz p0, :cond_0

    const-string p0, "InAppUpdateProxy"

    const-string/jumbo v0, "unregisterListener, AppUpdateManager is null"

    invoke-static {p0, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-interface {v0, p0}, Lcom/google/android/play/core/appupdate/AppUpdateManager;->unregisterListener(Lcom/google/android/play/core/install/InstallStateUpdatedListener;)V

    return-void
.end method
