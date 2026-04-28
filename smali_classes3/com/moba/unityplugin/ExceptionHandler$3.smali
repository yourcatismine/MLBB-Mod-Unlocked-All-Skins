.class Lcom/moba/unityplugin/ExceptionHandler$3;
.super Ljava/lang/Object;
.source "ExceptionHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ExceptionHandler;->install(Landroid/content/Context;)V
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

    iput-object p1, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "Error, pid: "

    const-string v1, ", context: "

    const-string v2, ", thread: "

    const-string v3, ", tid: "

    const-string v4, "ExceptionHandler"

    :cond_0
    :goto_0
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    :try_start_1
    instance-of v6, v5, Lcom/moba/unityplugin/UninstallException;

    if-eqz v6, :cond_2

    iget-object v6, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v6

    if-eqz v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Warning, pid: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmPid(Lcom/moba/unityplugin/ExceptionHandler;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->getId()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", get UninstallException"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    return-void

    :catchall_1
    move-exception v6

    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v8}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmPid(Lcom/moba/unityplugin/ExceptionHandler;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v8}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v8}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Thread;->getId()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v8}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", throwable instanceof UninstallException Throwable: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_2
    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmPid(Lcom/moba/unityplugin/ExceptionHandler;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmThread(Lcom/moba/unityplugin/ExceptionHandler;)Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->getId()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", catch main looper thread: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->getId()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", throwable: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_3
    nop

    :goto_1
    iget-object v6, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/FabricManager;->useGPM()Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, p0, Lcom/moba/unityplugin/ExceptionHandler$3;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-static {v6, v7, v5}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$mhandleUncaughtException(Lcom/moba/unityplugin/ExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto/16 :goto_0

    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "UncaughtException: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/moba/unityplugin/Utile;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0
.end method
