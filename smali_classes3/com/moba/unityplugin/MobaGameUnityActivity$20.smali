.class Lcom/moba/unityplugin/MobaGameUnityActivity$20;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->logicCopyAsync(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

.field final synthetic val$MSG_TYPE:I


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iput p2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->val$MSG_TYPE:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "logicCopyAsync, Throwable: "

    new-instance v1, Lcom/moba/unityplugin/CopySOResult;

    invoke-direct {v1}, Lcom/moba/unityplugin/CopySOResult;-><init>()V

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/UnityConfig;->isCopyOrMoveLogic()Z

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/UnityConfig;->getScriptingBackend(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "RepackIL2CPP"

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    iget v4, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->val$MSG_TYPE:I

    invoke-static {v3, v2, v4}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mCopyOrMoveSOToAppLibImpl(Lcom/moba/unityplugin/MobaGameUnityActivity;ZI)Lcom/moba/unityplugin/CopySOResult;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    iget v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->val$MSG_TYPE:I

    iput v2, v0, Landroid/os/Message;->what:I

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_1
    const-string v3, "MobaGameUnityActivity"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return-void

    :catchall_1
    move-exception v0

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    iget v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->val$MSG_TYPE:I

    iput v3, v2, Landroid/os/Message;->what:I

    iput-object v1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$20;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmLogicCopyHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity$LogicCopyHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_2
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
