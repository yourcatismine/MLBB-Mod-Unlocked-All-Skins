.class Lcom/moba/unityplugin/InAppUpdateManager$3;
.super Ljava/lang/Object;
.source "InAppUpdateManager.java"

# interfaces
.implements Lcom/moba/unityplugin/InAppUpdateProxy$ActivityResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/InAppUpdateManager;->StartUpdateFlowForResult(Ljava/lang/String;ILandroid/app/Activity;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appUpdateInfoName:Ljava/lang/String;

.field final synthetic val$appUpdateType:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateInfoName:Ljava/lang/String;

    iput p2, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateType:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(IILandroid/content/Intent;)V
    .locals 3

    const/16 p3, 0x1b58

    if-ne p1, p3, :cond_6

    const/4 p1, -0x1

    const-string p3, ", appUpdateType: "

    const-string v0, "StartUpdateFlowForResult, onResult, appUpdateInfoName: "

    const-string v1, "InAppUpdateManager"

    if-ne p2, p1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateInfoName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateType:I

    invoke-static {p3}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", resultCode: RESULT_OK"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    goto/16 :goto_0

    :cond_1
    const/4 p1, 0x1

    if-nez p2, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateInfoName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateType:I

    invoke-static {p3}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", resultCode: RESULT_CANCELED"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    if-ne p2, p1, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateInfoName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateType:I

    invoke-static {p3}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", resultCode: RESULT_IN_APP_UPDATE_FAILED"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateInfoName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateType:I

    invoke-static {p3}, Lcom/moba/unityplugin/InAppUpdateProxy;->getAppUpdateTypeString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", resultCode: "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/moba/unityplugin/InAppUpdateManager$3;->val$appUpdateInfoName:Ljava/lang/String;

    invoke-static {p1}, Lcom/moba/unityplugin/InAppUpdateManager;->Clear(Ljava/lang/String;)V

    :cond_5
    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/InAppUpdateManager;->-$$Nest$sfgetmGameObjectName()Ljava/lang/String;

    move-result-object p1

    const-string p3, "OnAppUpdateFlowForResult"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method
