.class Lcom/moba/unityplugin/ScreenshotListener$2;
.super Ljava/lang/Object;
.source "ScreenshotListener.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ScreenshotListener;->checkNotifyThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ScreenshotListener;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ScreenshotListener;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "ScreenshotListener"

    const/16 v1, 0xa

    :try_start_0
    invoke-static {v1}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkNotifyThread, run, setThreadPriority Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v1, 0x0

    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmLastNotifiedURIInfos(Lcom/moba/unityplugin/ScreenshotListener;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v3, v1

    :goto_1
    :try_start_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/Uri;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v3, v4

    goto :goto_1

    :catchall_1
    move-exception v2

    goto :goto_2

    :catchall_2
    move-exception v2

    move-object v3, v1

    :goto_2
    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v4}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "checkNotifyThread, run, entrySet Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz v3, :cond_4

    :try_start_3
    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2, v3}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$monMediaContentChanged(Lcom/moba/unityplugin/ScreenshotListener;Landroid/net/Uri;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v2

    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v4}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "checkNotifyThread, run, onMediaContentChanged Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_3
    :try_start_4
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v3}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmLastNotifiedURIInfos(Lcom/moba/unityplugin/ScreenshotListener;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmLastNotifiedURIInfos(Lcom/moba/unityplugin/ScreenshotListener;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-nez v2, :cond_3

    const-wide/16 v1, 0x64

    :try_start_5
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto/16 :goto_0

    :catchall_4
    move-exception v1

    :try_start_6
    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkNotifyThread, run, sleep Throwable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_3
    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2, v1}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fputmNotifyThread(Lcom/moba/unityplugin/ScreenshotListener;Ljava/lang/Thread;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v1

    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$2;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkNotifyThread, run, remove Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_4
    return-void
.end method
