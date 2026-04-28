.class Lcom/moba/unityplugin/ANRHandler$2;
.super Ljava/lang/Object;
.source "ANRHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ANRHandler;->handleANR(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ANRHandler;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ANRHandler;Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    iput-object p2, p0, Lcom/moba/unityplugin/ANRHandler$2;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/moba/unityplugin/ANRHandler$2;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, ".temp"

    const-string v1, "ML-ANR.temp"

    const-string v2, "ANRHandler"

    const-string v3, "handleANR, Thread.sleep Throwable: "

    const/16 v4, 0xa

    :try_start_0
    invoke-static {v4}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    iget-object v5, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v5}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ANRHandler;)Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "handleANR, setThreadPriority Throwable: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    :try_start_1
    iget-object v4, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    iget-object v5, p0, Lcom/moba/unityplugin/ANRHandler$2;->val$context:Landroid/content/Context;

    iget-object v6, p0, Lcom/moba/unityplugin/ANRHandler$2;->val$intent:Landroid/content/Intent;

    invoke-static {v4, v5, v6}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$msaveANR(Lcom/moba/unityplugin/ANRHandler;Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-wide/16 v4, 0x2710

    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    iget-object v6, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ANRHandler;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-wide v7, 0x408f400000000000L    # 1000.0

    const-string v9, "handleANR, Thread is still running after Thread.sleep: "

    if-eqz v6, :cond_1

    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    long-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v10, v7

    :try_start_4
    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v10, " seconds"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v6, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ANRHandler;)Landroid/content/Context;

    move-result-object v6

    const/4 v10, 0x0

    invoke-static {v6, v1, v10}, Lcom/moba/unityplugin/Utile;->readFromCacheFile(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v7

    :try_start_5
    invoke-virtual {v10, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " seconds\n"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "_Last.temp"

    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v6}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ANRHandler;)Z

    move-result v6

    if-eqz v6, :cond_2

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

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ANRHandler;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4, v5}, Lcom/moba/unityplugin/Utile;->saveToCacheFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    iget-object v4, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v4}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmContext(Lcom/moba/unityplugin/ANRHandler;)Landroid/content/Context;

    move-result-object v4

    const-string v5, "ML-Logcats"

    invoke-static {v4, v5}, Lcom/moba/unityplugin/Utile;->GetCacheDir(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->DeleteFile(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_6
    iget-object v1, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ANRHandler;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ANRHandler;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "handleANR, saveANR Throwable: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmIsInstalled(Lcom/moba/unityplugin/ANRHandler;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmHandleCallback(Lcom/moba/unityplugin/ANRHandler;)Lcom/moba/unityplugin/ANRHandler$HandleCallback;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/ANRHandler$2;->this$0:Lcom/moba/unityplugin/ANRHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/ANRHandler;->-$$Nest$fgetmHandleCallback(Lcom/moba/unityplugin/ANRHandler;)Lcom/moba/unityplugin/ANRHandler$HandleCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/unityplugin/ANRHandler$HandleCallback;->onNotify()V

    :cond_4
    return-void
.end method
