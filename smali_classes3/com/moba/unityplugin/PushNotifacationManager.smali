.class public Lcom/moba/unityplugin/PushNotifacationManager;
.super Ljava/lang/Object;
.source "PushNotifacationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "PushNotifacationManager"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AddPush(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/PushNotification;->createPushNotifacation(Ljava/util/HashMap;)V

    return-void
.end method

.method public static GetImage(Ljava/lang/String;Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V
    .locals 4

    const-string v0, "ERROR GetImage:local_pic_url="

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "PushNotifacationManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p0, "|url="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_0
    invoke-static {p1, p2}, Lcom/moba/unityplugin/PushNotifacationManager;->getImageFromURL(Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V

    throw p0

    :cond_0
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_2

    if-eqz p2, :cond_1

    invoke-interface {p2, p0}, Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;->OnImageResult(Landroid/graphics/Bitmap;)V

    :cond_1
    return-void

    :cond_2
    :goto_2
    invoke-static {p1, p2}, Lcom/moba/unityplugin/PushNotifacationManager;->getImageFromURL(Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V

    return-void
.end method

.method public static GetInstanceIdToken()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/MyInstanceIdInterface;->getToken()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GetInstanceIdToken: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PushNotifacationManager"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static GetLaunchExtras()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/PushNotification;->getLaunchExtras()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GetLaunchExtras: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PushNotifacationManager"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static GetLaunchNotification()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/PushNotification;->getLaunchNotification()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GetLaunchNotification: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PushNotifacationManager"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public static InitPushManager(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/PushNotification;->init(Landroid/content/Context;)V

    return-void
.end method

.method public static InitRemote(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moba/unityplugin/MyPushNotificationInterface;->InitRemote(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static RemoveAllPush()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/PushNotification;->removeAllNotifacation()V

    return-void
.end method

.method public static RemovePush(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/PushNotification;->removePushNotifacation(Ljava/lang/String;)V

    return-void
.end method

.method public static RemoveVeryclosedNotifacation(I)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/PushNotification;->getInstance()Lcom/moba/unityplugin/PushNotification;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/PushNotification;->removeTimecloseNotifacation(I)V

    return-void
.end method

.method private static getImageFromURL(Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/PushNotifacationManager$1;

    invoke-direct {v1, p0, p1}, Lcom/moba/unityplugin/PushNotifacationManager$1;-><init>(Ljava/lang/String;Lcom/moba/unityplugin/PushNotifacationManager$ImageResult;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
