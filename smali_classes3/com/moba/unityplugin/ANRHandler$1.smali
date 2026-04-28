.class Lcom/moba/unityplugin/ANRHandler$1;
.super Ljava/lang/Object;
.source "ANRHandler.java"

# interfaces
.implements Lcom/moba/unityplugin/ANRHandler$MyANRReceiver$ReceiveCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ANRHandler;->install(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ANRHandler;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ANRHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ANRHandler$1;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotify(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    const-string v0, "Error, pid: "

    :try_start_0
    const-string v1, "ANRHandler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$1;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmPid(Lcom/moba/unityplugin/ANRHandler;)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", thread: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$1;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ANRHandler;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", tid: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$1;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ANRHandler;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", context: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$1;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ANRHandler;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", catch ANR: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/FabricManager;->useGPM()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$1;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0, p1, p2}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$mhandleANR(Lcom/moba/unityplugin/ANRHandler;Landroid/content/Context;Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
