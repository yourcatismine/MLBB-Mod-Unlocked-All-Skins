.class Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;
.super Ljava/lang/Object;
.source "MobaGameRestartActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameRestartActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/MobaGameRestartActivity$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameRestartActivity$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;->this$1:Lcom/moba/unityplugin/MobaGameRestartActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", taskId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;->this$1:Lcom/moba/unityplugin/MobaGameRestartActivity$1;

    iget-object v1, v1, Lcom/moba/unityplugin/MobaGameRestartActivity$1;->this$0:Lcom/moba/unityplugin/MobaGameRestartActivity;

    invoke-virtual {v1}, Lcom/moba/unityplugin/MobaGameRestartActivity;->getTaskId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hashCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;->this$1:Lcom/moba/unityplugin/MobaGameRestartActivity$1;

    iget-object v1, v1, Lcom/moba/unityplugin/MobaGameRestartActivity$1;->this$0:Lcom/moba/unityplugin/MobaGameRestartActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", onCreate, run"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameRestartActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;->this$1:Lcom/moba/unityplugin/MobaGameRestartActivity$1;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameRestartActivity$1;->this$0:Lcom/moba/unityplugin/MobaGameRestartActivity;

    const/16 v1, 0x190

    const-class v2, Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/Utile;->SendTag2Activity(Landroid/app/Activity;ILjava/lang/Class;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;->this$1:Lcom/moba/unityplugin/MobaGameRestartActivity$1;

    iget-object v0, v0, Lcom/moba/unityplugin/MobaGameRestartActivity$1;->this$0:Lcom/moba/unityplugin/MobaGameRestartActivity;

    invoke-virtual {v0}, Lcom/moba/unityplugin/MobaGameRestartActivity;->finish()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method
