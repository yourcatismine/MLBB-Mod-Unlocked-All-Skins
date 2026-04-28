.class Lcom/moba/unityplugin/InAppUpdateProxy$2;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateProxy;->checkAppUpdateInfo(Landroid/content/Context;Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/tasks/OnSuccessListener<",
        "Lcom/google/android/play/core/appupdate/AppUpdateInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/InAppUpdateProxy$2;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 3

    const-string v0, "InAppUpdateProxy"

    if-nez p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateProxy;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "checkAppUpdateInfo, onSuccess, appUpdateInfo is null"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/InAppUpdateProxy$2;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;

    if-eqz p1, :cond_1

    const-string v0, "onSuccess, appUpdateInfo is null"

    invoke-interface {p1, v0}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;->onFailure(Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateProxy;->-$$Nest$sfgetmDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkAppUpdateInfo, onSuccess, packageName: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->packageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", availableVersionCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->availableVersionCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", updateAvailability: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->updateAvailability()I

    move-result v2

    invoke-static {v2}, Lcom/moba/unityplugin/InAppUpdateProxy;->getUpdateAvailabilityString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", installStatus: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/google/android/play/core/appupdate/AppUpdateInfo;->installStatus()I

    move-result v2

    invoke-static {v2}, Lcom/moba/unityplugin/InAppUpdateProxy;->getInstallStatusString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateProxy$2;->val$listener:Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;

    if-eqz v0, :cond_4

    invoke-interface {v0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;->onSuccess(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    :cond_4
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/google/android/play/core/appupdate/AppUpdateInfo;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$2;->onSuccess(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    return-void
.end method
