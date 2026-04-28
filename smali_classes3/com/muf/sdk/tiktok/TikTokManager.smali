.class public final Lcom/muf/sdk/tiktok/TikTokManager;
.super Ljava/lang/Object;
.source "TikTokManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TikTokManager"

.field private static mDebug:Z = false

.field private static mGameObjectName:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_0

    sput-object p1, Lcom/muf/sdk/tiktok/TikTokManager;->mGameObjectName:Ljava/lang/String;

    :cond_0
    sget-boolean p1, Lcom/muf/sdk/tiktok/TikTokManager;->mDebug:Z

    const-string v0, "TikTokManager"

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Init, gameObjectName: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/muf/sdk/tiktok/TikTokManager;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", parametersJson: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p1, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    sget-boolean v1, Lcom/muf/sdk/tiktok/TikTokManager;->mDebug:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Init, parameters Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    move-object v1, p1

    :goto_0
    :try_start_1
    const-string p2, "clientKey"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    sget-boolean v1, Lcom/muf/sdk/tiktok/TikTokManager;->mDebug:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Init, clientKey Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    :cond_4
    const-string p1, "awuobgh5n1gnwdui"

    :cond_5
    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Lcom/muf/sdk/tiktok/TikTok;->init(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static IsAppInstalled()Z
    .locals 1

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/tiktok/TikTok;->isAppInstalled()Z

    move-result v0

    return v0
.end method

.method public static IsAppSupportShare()Z
    .locals 1

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/tiktok/TikTok;->isAppSupportShare()Z

    move-result v0

    return v0
.end method

.method public static Login()V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    new-instance v1, Lcom/muf/sdk/tiktok/TikTokManager$2;

    invoke-direct {v1}, Lcom/muf/sdk/tiktok/TikTokManager$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/muf/sdk/tiktok/TikTok;->authorize(Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;)V

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/tiktok/TikTokManager;->mDebug:Z

    invoke-static {p0}, Lcom/muf/sdk/tiktok/TikTok;->setDebug(Z)V

    return-void
.end method

.method public static Share(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    new-instance v1, Lcom/muf/sdk/tiktok/TikTokManager$1;

    invoke-direct {v1}, Lcom/muf/sdk/tiktok/TikTokManager$1;-><init>()V

    invoke-virtual {v0, p0, v1}, Lcom/muf/sdk/tiktok/TikTok;->share(Ljava/lang/String;Lcom/muf/sdk/tiktok/TikTok$ShareEventListener;)V

    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/tiktok/TikTokManager;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method public static convertJson(Ljava/util/Map;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/muf/sdk/tiktok/TikTokManager;->mDebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "convertJson, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TikTokManager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static getAPIVersion()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public static getCodeVerifier()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/tiktok/TikTok;->getCodeVerifier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getRedirectUri()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    invoke-virtual {v0}, Lcom/muf/sdk/tiktok/TikTok;->getRedirectUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
