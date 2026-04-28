.class public Lcom/ss/android/common/applog/UserProfileHelper;
.super Ljava/lang/Object;
.source "UserProfileHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;,
        Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;,
        Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;
    }
.end annotation


# static fields
.field private static final HEADER:[Ljava/lang/String;

.field private static final USER_PROFILE_DELETE:Ljava/lang/String; = "delete"

.field private static final USER_PROFILE_PATH:Ljava/lang/String; = "/service/2/userprofile/app/%s/device/%s/%s"

.field private static final USER_PROFILE_SET:Ljava/lang/String; = "set"

.field private static final USER_PROFILE_SET_ONCE:Ljava/lang/String; = "setOnce"

.field private static final USER_PROFILE_SYNC:Ljava/lang/String; = "synchronize"

.field private static volatile sTeaThread:Lcom/ss/android/common/applog/TeaThread;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "aid"

    const-string v1, "region"

    const-string v2, "os"

    const-string v3, "package"

    const-string v4, "app_version"

    const-string/jumbo v5, "sdk_version"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/UserProfileHelper;->HEADER:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/UserProfileHelper;->getBody(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/UserProfileHelper;->getBody(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ensureHandlerThreadCreate()V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/UserProfileHelper;->sTeaThread:Lcom/ss/android/common/applog/TeaThread;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/common/applog/UserProfileHelper;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/UserProfileHelper;->sTeaThread:Lcom/ss/android/common/applog/TeaThread;

    if-nez v1, :cond_0

    const-string/jumbo v1, "user_profile_thread"

    invoke-static {v1}, Lcom/ss/android/common/applog/TeaThread;->createNewThread(Ljava/lang/String;)Lcom/ss/android/common/applog/TeaThread;

    move-result-object v1

    sput-object v1, Lcom/ss/android/common/applog/UserProfileHelper;->sTeaThread:Lcom/ss/android/common/applog/TeaThread;

    sget-object v1, Lcom/ss/android/common/applog/UserProfileHelper;->sTeaThread:Lcom/ss/android/common/applog/TeaThread;

    invoke-virtual {v1}, Lcom/ss/android/common/applog/TeaThread;->start()V

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method private static getBody(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/ss/android/common/applog/UserProfileHelper;->getBody(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getBody(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "header"

    invoke-static {}, Lcom/ss/android/common/applog/UserProfileHelper;->getHeader()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "profile"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getHeader()Lorg/json/JSONObject;
    .locals 3

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getHeaderCopy()Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    sget-object v2, Lcom/ss/android/common/applog/UserProfileHelper;->HEADER:[Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method public static postRunnable(Ljava/lang/Runnable;)V
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/UserProfileHelper;->ensureHandlerThreadCreate()V

    sget-object v0, Lcom/ss/android/common/applog/UserProfileHelper;->sTeaThread:Lcom/ss/android/common/applog/TeaThread;

    invoke-virtual {v0, p0}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThreadLite(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static postRunnableDelay(Ljava/lang/Runnable;J)V
    .locals 1

    invoke-static {}, Lcom/ss/android/common/applog/UserProfileHelper;->ensureHandlerThreadCreate()V

    sget-object v0, Lcom/ss/android/common/applog/UserProfileHelper;->sTeaThread:Lcom/ss/android/common/applog/TeaThread;

    invoke-virtual {v0, p0, p1, p2}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThreadLiteDelay(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static userProfileDelete(Ljava/lang/String;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 1

    new-instance v0, Lcom/ss/android/common/applog/UserProfileHelper$1;

    invoke-direct {v0, p1, p0}, Lcom/ss/android/common/applog/UserProfileHelper$1;-><init>(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->userProfileCheck(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;)V

    return-void
.end method

.method public static userProfileSet(Ljava/lang/String;Ljava/lang/Object;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 1

    new-instance v0, Lcom/ss/android/common/applog/UserProfileHelper$2;

    invoke-direct {v0, p2, p0, p1}, Lcom/ss/android/common/applog/UserProfileHelper$2;-><init>(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->userProfileCheck(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;)V

    return-void
.end method

.method public static userProfileSet(Ljava/lang/String;Ljava/util/List;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;",
            ")V"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/UserProfileHelper;->userProfileSet(Ljava/lang/String;Ljava/lang/Object;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V

    return-void
.end method

.method public static userProfileSetOnce(Ljava/lang/String;Ljava/lang/Object;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 1

    new-instance v0, Lcom/ss/android/common/applog/UserProfileHelper$3;

    invoke-direct {v0, p2, p0, p1}, Lcom/ss/android/common/applog/UserProfileHelper$3;-><init>(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->userProfileCheck(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;)V

    return-void
.end method

.method public static userProfileSetOnce(Ljava/lang/String;Ljava/util/List;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;",
            ")V"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/UserProfileHelper;->userProfileSetOnce(Ljava/lang/String;Ljava/lang/Object;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V

    return-void
.end method

.method public static userProfileSync(Lorg/json/JSONObject;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0, p1}, Lcom/ss/android/common/applog/UserProfileHelper;->userProfileSync(Lorg/json/JSONObject;ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V

    return-void
.end method

.method static userProfileSync(Lorg/json/JSONObject;ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
    .locals 1

    new-instance v0, Lcom/ss/android/common/applog/UserProfileHelper$4;

    invoke-direct {v0, p2, p0, p1}, Lcom/ss/android/common/applog/UserProfileHelper$4;-><init>(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Lorg/json/JSONObject;Z)V

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->userProfileCheck(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;)V

    return-void
.end method
