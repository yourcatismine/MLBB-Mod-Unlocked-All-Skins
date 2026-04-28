.class public Lcom/moba/unityplugin/MyPushNotificationImpl;
.super Ljava/lang/Object;
.source "MyPushNotificationImpl.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MyPushNotificationImpl"

.field private static mRemoteId:Ljava/lang/String; = ""

.field private static mUnityGameObjectName:Ljava/lang/String; = ""


# direct methods
.method static bridge synthetic -$$Nest$sfgetmUnityGameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MyPushNotificationImpl;->mUnityGameObjectName:Ljava/lang/String;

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

.method public static InitRemote(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "MyPushNotificationImpl"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "InitRemote, remoteId: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", gameObjectName: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sput-object p0, Lcom/moba/unityplugin/MyPushNotificationImpl;->mRemoteId:Ljava/lang/String;

    sput-object p1, Lcom/moba/unityplugin/MyPushNotificationImpl;->mUnityGameObjectName:Ljava/lang/String;

    new-instance p0, Lcom/moba/unityplugin/MyPushNotificationImpl$1;

    invoke-direct {p0}, Lcom/moba/unityplugin/MyPushNotificationImpl$1;-><init>()V

    const-wide/16 v2, 0x3e8

    invoke-static {v2, v3, p0}, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->getTokenWithTimeout(JLcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "InitRemote"

    invoke-interface {p0, v0, p1}, Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;->onNotify(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "InitRemote, can not get token in 1000 milliseconds"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    invoke-static {p0}, Lcom/moba/unityplugin/MyFirebaseMessagingService;->addTokenListener(Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;)V

    new-instance p0, Lcom/moba/unityplugin/MyPushNotificationImpl$2;

    invoke-direct {p0}, Lcom/moba/unityplugin/MyPushNotificationImpl$2;-><init>()V

    invoke-static {p0}, Lcom/moba/unityplugin/MyFirebaseMessagingService;->addMessageListener(Lcom/moba/unityplugin/IFirebaseMessageReceivedCallback;)V

    return-void
.end method
