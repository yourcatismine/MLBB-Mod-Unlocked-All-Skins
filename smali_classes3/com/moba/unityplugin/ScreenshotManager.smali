.class public final Lcom/moba/unityplugin/ScreenshotManager;
.super Ljava/lang/Object;
.source "ScreenshotManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenshotManager"

.field private static mDebug:Z = false

.field private static mGameObjectName:Ljava/lang/String; = ""


# direct methods
.method static bridge synthetic -$$Nest$sfgetmDebug()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/ScreenshotManager;->mDebug:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmGameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/ScreenshotManager;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AddKeyword(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ScreenshotListener;->addKeyword(Ljava/lang/String;)V

    return-void
.end method

.method public static GetFilePath()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ScreenshotListener;->getFilePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static Redo()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ScreenshotListener;->redo()V

    return-void
.end method

.method public static RemoveKeyword(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ScreenshotListener;->removeKeyword(Ljava/lang/String;)V

    return-void
.end method

.method public static SetCallback(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string/jumbo v0, "savePath"

    const-string v1, "ScreenshotManager"

    if-eqz p0, :cond_0

    sput-object p0, Lcom/moba/unityplugin/ScreenshotManager;->mGameObjectName:Ljava/lang/String;

    :cond_0
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/moba/unityplugin/Utils;->jsonToMap(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ScreenshotListener;->setCopyFilePath(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "SetCallback, exception: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    sget-boolean p0, Lcom/moba/unityplugin/ScreenshotManager;->mDebug:Z

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "SetCallback, gameObjectName: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/moba/unityplugin/ScreenshotManager;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", parametersJson: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static SetDebug(Z)V
    .locals 1

    sput-boolean p0, Lcom/moba/unityplugin/ScreenshotManager;->mDebug:Z

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ScreenshotListener;->setDebug(Z)V

    return-void
.end method

.method public static StartListen(Ljava/lang/String;)V
    .locals 3

    sget-boolean v0, Lcom/moba/unityplugin/ScreenshotManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StartListen, parametersJson: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ScreenshotManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/UnityBridge;->getCurrentActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    new-instance v1, Lcom/moba/unityplugin/ScreenshotManager$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ScreenshotManager$1;-><init>(Landroid/app/Activity;)V

    new-instance v2, Lcom/moba/unityplugin/ScreenshotManager$2;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/ScreenshotManager$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, p0, v1, v2}, Lcom/moba/unityplugin/ScreenshotListener;->startListen(Landroid/content/Context;Lcom/moba/unityplugin/ScreenshotListener$MediaContentChangedCallback;Lcom/moba/unityplugin/ScreenshotListener$ScreenshotCallback;)V

    return-void
.end method

.method public static StopListen()V
    .locals 2

    sget-boolean v0, Lcom/moba/unityplugin/ScreenshotManager;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "ScreenshotManager"

    const-string v1, "StopListen"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/ScreenshotListener;->getInstance()Lcom/moba/unityplugin/ScreenshotListener;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ScreenshotListener;->stopListen()V

    return-void
.end method
