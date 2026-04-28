.class public Lcom/moba/unityplugin/MyFirebaseInstanceIdService;
.super Ljava/lang/Object;
.source "MyFirebaseInstanceIdService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MyFirebaseInstanceIdService"

.field private static mIID:Ljava/lang/String; = ""

.field private static mToken:Ljava/lang/String; = ""

.field private static mTokenRefreshedCallback:Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;


# direct methods
.method static bridge synthetic -$$Nest$sfgetmIID()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mIID:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmToken()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmTokenRefreshedCallback()Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mTokenRefreshedCallback:Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputmIID(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mIID:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputmToken(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputmTokenRefreshedCallback(Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mTokenRefreshedCallback:Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;

    return-void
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

.method public static getToken()Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "MyFirebaseInstanceIdService"

    if-eqz v0, :cond_0

    const-string v0, "getToken..."

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-wide/16 v2, 0xbb8

    const/4 v0, 0x0

    invoke-static {v2, v3, v0}, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->getTokenWithTimeout(JLcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "getToken, can not get token in 3000 milliseconds"

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v0
.end method

.method public static getTokenWithTimeout(JLcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;)Ljava/lang/String;
    .locals 5

    sget-object v0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "MyFirebaseInstanceIdService"

    if-eqz v0, :cond_1

    const-string v0, "getTokenWithTimeout, token is empty..."

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    :try_start_0
    invoke-static {}, Lcom/google/firebase/messaging/FirebaseMessaging;->getInstance()Lcom/google/firebase/messaging/FirebaseMessaging;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/firebase/messaging/FirebaseMessaging;->getToken()Lcom/google/android/gms/tasks/Task;

    move-result-object v2

    new-instance v3, Lcom/moba/unityplugin/MyFirebaseInstanceIdService$1;

    invoke-direct {v3, v0}, Lcom/moba/unityplugin/MyFirebaseInstanceIdService$1;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, v3}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    invoke-static {}, Lcom/google/firebase/installations/FirebaseInstallations;->getInstance()Lcom/google/firebase/installations/FirebaseInstallations;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/firebase/installations/FirebaseInstallations;->getId()Lcom/google/android/gms/tasks/Task;

    move-result-object v2

    new-instance v3, Lcom/moba/unityplugin/MyFirebaseInstanceIdService$2;

    invoke-direct {v3}, Lcom/moba/unityplugin/MyFirebaseInstanceIdService$2;-><init>()V

    invoke-virtual {v2, v3}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getTokenWithTimeout, 0, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    :try_start_1
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0, p1, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getTokenWithTimeout, wait, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    sget-object v0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    sput-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mTokenRefreshedCallback:Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;

    goto :goto_3

    :cond_5
    :goto_2
    sput-object p2, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mTokenRefreshedCallback:Lcom/moba/unityplugin/IFirebaseTokenRefreshedCallback;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "getTokenWithTimeout, token is still empty after timeout: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " milliseconds"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_3
    sget-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    return-object p0
.end method

.method public static setToken(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setToken: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MyFirebaseInstanceIdService"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sput-object p0, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->mToken:Ljava/lang/String;

    :cond_2
    :goto_0
    return-void
.end method
