.class Lcom/moba/unityplugin/ExceptionHandler$1;
.super Ljava/lang/Object;
.source "ExceptionHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ExceptionHandler;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ExceptionHandler;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ExceptionHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5

    const-string v0, "ExceptionHandler"

    const-string v1, "Error, pid: "

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmPid(Lcom/moba/unityplugin/ExceptionHandler;)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", thread: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tid: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", context: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", catch thread: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", throwable: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/FabricManager;->useGPM()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v0, p1, p2}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$mhandleUncaughtException(Lcom/moba/unityplugin/ExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/ExceptionHandler$1;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {p1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "UncaughtException: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/moba/unityplugin/Utile;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method
