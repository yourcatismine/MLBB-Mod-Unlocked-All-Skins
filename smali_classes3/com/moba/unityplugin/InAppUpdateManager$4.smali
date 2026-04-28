.class Lcom/moba/unityplugin/InAppUpdateManager$4;
.super Ljava/lang/Object;
.source "InAppUpdateManager.java"

# interfaces
.implements Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateManager;->CompleteUpdate()V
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
.method public onComplete()V
    .locals 3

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

    const-string v1, "OnAppUpdateComplete"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onFailure(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, "Unknown Error"

    :cond_0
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

    const-string v1, "OnAppUpdateFailure"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess()V
    .locals 3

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

    const-string v1, "OnAppUpdateSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
