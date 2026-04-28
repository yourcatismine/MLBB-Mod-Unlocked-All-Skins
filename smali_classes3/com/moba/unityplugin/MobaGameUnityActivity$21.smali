.class Lcom/moba/unityplugin/MobaGameUnityActivity$21;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->startGame(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$fFrom:Ljava/lang/String;

.field final synthetic val$fNeedDispatchUnityPlayer:Z


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput-boolean p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->val$fNeedDispatchUnityPlayer:Z

    iput-object p3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->val$fFrom:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mUnityPlayerSetLibLogicLoaded(Lcom/moba/unityplugin/MobaGameUnityActivity;Z)Z

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v2, "kStartEngine4164"

    const/16 v3, 0x1044

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    iget-boolean v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->val$fNeedDispatchUnityPlayer:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "UnityPlayer, startGame, from: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->val$fFrom:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", dispatch UnityPlayer next frame"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MobaGameUnityActivity"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v2, "kStartEngine4165"

    const/16 v3, 0x1045

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mUnityPlayerDispatchNextFrame(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v2, "kStartEngine4166"

    const/16 v3, 0x1046

    invoke-static {v0, v2, v3}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStepForUnityEngine(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$21;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsGameStarted(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
