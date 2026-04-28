.class public Lcom/ss/android/common/profile/a;
.super Ljava/lang/Object;
.source "ReportUserProfile.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final f:Landroid/os/Handler;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private final d:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

.field private e:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ss/android/common/profile/a;->f:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/profile/a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/android/common/profile/a;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/profile/a;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/android/common/profile/a;->d:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    iput-object p5, p0, Lcom/ss/android/common/profile/a;->e:Landroid/content/Context;

    invoke-virtual {p4, p0}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;->setRunnable(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic a(Lcom/ss/android/common/profile/a;)Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/profile/a;->d:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    return-object p0
.end method

.method private a()V
    .locals 2

    sget-object v0, Lcom/ss/android/common/profile/a;->f:Landroid/os/Handler;

    new-instance v1, Lcom/ss/android/common/profile/a$2;

    invoke-direct {v1, p0}, Lcom/ss/android/common/profile/a$2;-><init>(Lcom/ss/android/common/profile/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private a(I)V
    .locals 2

    sget-object v0, Lcom/ss/android/common/profile/a;->f:Landroid/os/Handler;

    new-instance v1, Lcom/ss/android/common/profile/a$1;

    invoke-direct {v1, p0, p1}, Lcom/ss/android/common/profile/a$1;-><init>(Lcom/ss/android/common/profile/a;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/common/profile/a;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/common/utility/l;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/ss/android/common/profile/a;->a(I)V

    return-void

    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "Content-Type"

    const-string v3, "application/json"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "X-APIKEY"

    iget-object v3, p0, Lcom/ss/android/common/profile/a;->b:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/bytedance/common/utility/k$a;

    invoke-direct {v2}, Lcom/bytedance/common/utility/k$a;-><init>()V

    iput-boolean v0, v2, Lcom/bytedance/common/utility/k$a;->addCommonParams:Z

    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object v3

    iget-object v4, p0, Lcom/ss/android/common/profile/a;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/ss/android/common/profile/a;->c:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-virtual {v3, v4, v5, v1, v2}, Lcom/bytedance/common/utility/k;->post(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;

    invoke-direct {p0}, Lcom/ss/android/common/profile/a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-direct {p0, v0}, Lcom/ss/android/common/profile/a;->a(I)V

    :goto_0
    return-void
.end method
