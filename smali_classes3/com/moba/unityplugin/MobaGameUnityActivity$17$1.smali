.class Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$17;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity$17;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$17;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsNativeLoginFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$17;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsNativeLoginCopyLogicFinished(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$17;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmIsNativeLoginCopyLogicSucceeded(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$17$1;->this$1:Lcom/moba/unityplugin/MobaGameUnityActivity$17;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameUnityActivity$17;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "nativeLoginAsync"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mcheckStartGame(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    return-void
.end method
