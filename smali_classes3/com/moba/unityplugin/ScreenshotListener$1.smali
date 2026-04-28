.class Lcom/moba/unityplugin/ScreenshotListener$1;
.super Ljava/lang/Object;
.source "ScreenshotListener.java"

# interfaces
.implements Lcom/moba/unityplugin/ScreenshotListener$MediaContentObserver$ChangedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ScreenshotListener;->startListen(Landroid/content/Context;Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;)V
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

    iput-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotify(Landroid/net/Uri;)V
    .locals 5

    const-string v0, "ScreenshotListener"

    const-string/jumbo v1, "startListen, onNotify, uri: "

    const-string/jumbo v2, "startListen, onNotify, exist uri: "

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v4}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmLastNotifiedURIInfos(Lcom/moba/unityplugin/ScreenshotListener;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {p1}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    iget-object v2, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v2}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmLastNotifiedURIInfos(Lcom/moba/unityplugin/ScreenshotListener;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    invoke-virtual {v2, v3, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {p1}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {p1}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$mcheckNotifyThread(Lcom/moba/unityplugin/ScreenshotListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object v1, p0, Lcom/moba/unityplugin/ScreenshotListener$1;->this$0:Lcom/moba/unityplugin/ScreenshotListener;

    invoke-static {v1}, Lcom/moba/unityplugin/ScreenshotListener;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/ScreenshotListener;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startListen, onNotify, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
