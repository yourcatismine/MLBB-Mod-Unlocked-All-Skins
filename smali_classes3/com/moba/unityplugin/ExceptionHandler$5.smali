.class Lcom/moba/unityplugin/ExceptionHandler$5;
.super Ljava/lang/Object;
.source "ExceptionHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ExceptionHandler;->handleUncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ExceptionHandler;

.field final synthetic val$thread:Ljava/lang/Thread;

.field final synthetic val$throwable:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    iput-object p2, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->val$thread:Ljava/lang/Thread;

    iput-object p3, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->val$throwable:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, ".temp"

    const-string v1, "ML-UncaughtException.temp"

    const-string v2, "ExceptionHandler"

    const-string v3, "handleUncaughtException, Thread is still running after Thread.sleep: "

    const-string v4, "handleUncaughtException, Thread.sleep Throwable: "

    const/16 v5, 0xa

    :try_start_0
    invoke-static {v5}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    iget-object v6, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v6

    if-eqz v6, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "handleUncaughtException, setThreadPriority Throwable: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    :try_start_1
    iget-object v5, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    iget-object v6, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->val$thread:Ljava/lang/Thread;

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->val$throwable:Ljava/lang/Throwable;

    invoke-static {v5, v6, v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$msaveException(Lcom/moba/unityplugin/ExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-wide/16 v5, 0x2710

    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    long-to-double v5, v5

    const-wide v8, 0x408f400000000000L    # 1000.0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v8

    :try_start_3
    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v8, " seconds"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v7, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v7}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v1, v8}, Lcom/moba/unityplugin/Utile;->readFromCacheFile(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, " seconds\n"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "_Last.temp"

    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string/jumbo v6, "yyyy-MM-dd HH:mm:ss"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v8, Ljava/text/SimpleDateFormat;

    invoke-direct {v8, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v8, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3, v5}, Lcom/moba/unityplugin/Utile;->saveToCacheFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    iget-object v3, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v3}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ExceptionHandler;)Landroid/content/Context;

    move-result-object v3

    const-string v5, "ML-Logcats"

    invoke-static {v3, v5}, Lcom/moba/unityplugin/Utile;->GetCacheDir(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "handleUncaughtException, saveException Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmIsInstalled(Lcom/moba/unityplugin/ExceptionHandler;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmHandleCallback(Lcom/moba/unityplugin/ExceptionHandler;)Lcom/moba/unityplugin/ExceptionHandler$HandleCallback;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$fgetmHandleCallback(Lcom/moba/unityplugin/ExceptionHandler;)Lcom/moba/unityplugin/ExceptionHandler$HandleCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/unityplugin/ExceptionHandler$HandleCallback;->onNotify()V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->this$0:Lcom/moba/unityplugin/ExceptionHandler;

    iget-object v1, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->val$thread:Ljava/lang/Thread;

    iget-object v2, p0, Lcom/moba/unityplugin/ExceptionHandler$5;->val$throwable:Ljava/lang/Throwable;

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/ExceptionHandler;->-$$Nest$mdefaultHandleUncaughtException(Lcom/moba/unityplugin/ExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    return-void
.end method
