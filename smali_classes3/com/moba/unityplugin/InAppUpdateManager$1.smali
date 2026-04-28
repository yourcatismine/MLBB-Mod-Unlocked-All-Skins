.class Lcom/moba/unityplugin/InAppUpdateManager$1;
.super Ljava/lang/Object;
.source "InAppUpdateManager.java"

# interfaces
.implements Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateManager;->CheckAppUpdateInfo(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "OnAppUpdateCheckComplete"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onFailure(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnAppUpdateCheckFailure"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmAppUpdateInfoCount()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfputmAppUpdateInfoCount(J)V

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmAppUpdateInfoCount()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smaddAppUpdateInfo(Ljava/lang/String;Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    invoke-static {v0, p1}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$smconvertAppUpdateInfoJson(Ljava/lang/String;Lcom/google/android/play/core/appupdate/AppUpdateInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnAppUpdateCheckSuccess"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
