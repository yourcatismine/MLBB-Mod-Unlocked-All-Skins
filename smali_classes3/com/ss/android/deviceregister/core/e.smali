.class public abstract Lcom/ss/android/deviceregister/core/e;
.super Ljava/lang/Object;
.source "RegisterServiceController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/deviceregister/core/e$b;,
        Lcom/ss/android/deviceregister/core/e$a;
    }
.end annotation


# static fields
.field private static volatile E:Z = false

.field private static volatile G:J = 0x0L

.field public static final KEY_DEVICE_TOKEN:Ljava/lang/String; = "device_token"

.field private static L:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ss/android/deviceregister/DeviceRegisterManager$a;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final M:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static O:Z = false

.field static final a:Ljava/lang/String; = "custom"

.field private static final c:Ljava/lang/String; = "last_config_version"

.field private static final d:Ljava/lang/String; = "last_config_time"

.field private static final e:Ljava/lang/String; = "magic_tag"

.field private static final f:Ljava/lang/String; = "ss_app_log"

.field private static final g:Ljava/lang/String; = "app_track"

.field private static final h:Ljava/lang/String; = "application/json; charset=utf-8"

.field private static final i:Ljava/lang/String; = "DeviceRegisterThread"

.field private static j:Lcom/ss/android/deviceregister/base/c; = null

.field private static final k:Ljava/lang/Object;

.field private static l:Lcom/ss/android/deviceregister/base/d; = null

.field private static volatile m:Lcom/ss/android/deviceregister/o; = null

.field private static final o:Landroid/os/Bundle;

.field private static final p:Ljava/lang/String; = "dr_channel"

.field private static final q:J = 0x927c0L

.field private static volatile r:Z

.field private static volatile s:Z

.field public static volatile sThrottleByAppLogConfig:Z

.field private static z:J


# instance fields
.field private A:J

.field private B:J

.field private C:J

.field private D:Ljava/lang/String;

.field private F:Ljava/lang/String;

.field private H:Lcom/ss/android/deviceregister/core/e$a;

.field private volatile I:Lcom/ss/android/deviceregister/n;

.field private J:Lcom/ss/android/deviceregister/core/e$b;

.field private K:Z

.field private N:Lcom/ss/android/deviceregister/core/e$b$a;

.field protected final b:Lcom/ss/android/deviceregister/core/cache/a;

.field private final n:Ljava/lang/Object;

.field private volatile t:Z

.field private u:I

.field private final v:Landroid/content/Context;

.field private volatile w:I

.field private final x:Landroid/content/SharedPreferences;

.field private y:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/core/e;->k:Ljava/lang/Object;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    sput-object v0, Lcom/ss/android/deviceregister/core/e;->o:Landroid/os/Bundle;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ss/android/deviceregister/core/e;->r:Z

    sput-boolean v0, Lcom/ss/android/deviceregister/core/e;->s:Z

    sput-boolean v0, Lcom/ss/android/deviceregister/core/e;->sThrottleByAppLogConfig:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/ss/android/deviceregister/core/e;->z:J

    sput-boolean v0, Lcom/ss/android/deviceregister/core/e;->E:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    new-instance v1, Ljava/lang/ThreadLocal;

    invoke-direct {v1}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v1, Lcom/ss/android/deviceregister/core/e;->M:Ljava/lang/ThreadLocal;

    sput-boolean v0, Lcom/ss/android/deviceregister/core/e;->O:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->n:Ljava/lang/Object;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->A:J

    iput-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->B:J

    iput-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->C:J

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-static {p1}, Lcom/ss/android/deviceregister/h;->getProvider(Landroid/content/Context;)Lcom/ss/android/deviceregister/core/cache/a;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-static {p1}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e;->x:Landroid/content/SharedPreferences;

    iput-boolean p2, p0, Lcom/ss/android/deviceregister/core/e;->t:Z

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getRetryCount()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/ss/android/deviceregister/core/e;->K:Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u662f\u5426\u9650\u5b9a\u91cd\u8bd5\u6b21\u6570 isRetryLimit: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/ss/android/deviceregister/core/e;->K:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;I)I
    .locals 0

    iput p1, p0, Lcom/ss/android/deviceregister/core/e;->w:I

    return p1
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/ss/android/deviceregister/core/e;->G:J

    return-wide p0
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;J)J
    .locals 0

    iput-wide p1, p0, Lcom/ss/android/deviceregister/core/e;->B:J

    return-wide p1
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/n;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->I:Lcom/ss/android/deviceregister/n;

    return-object p0
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;Lcom/ss/android/deviceregister/n;)Lcom/ss/android/deviceregister/n;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e;->I:Lcom/ss/android/deviceregister/n;

    return-object p1
.end method

.method private static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    :try_start_0
    invoke-static {p0}, Lcom/ss/android/deviceregister/h;->getProvider(Landroid/content/Context;)Lcom/ss/android/deviceregister/core/cache/a;

    move-result-object p0

    invoke-interface {p0}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/deviceregister/core/e;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/deviceregister/core/e;->d(Z)V

    return-void
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ss/android/deviceregister/core/e;->a(ZZ)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 5

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->m:Lcom/ss/android/deviceregister/o;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->m:Lcom/ss/android/deviceregister/o;

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/ss/android/deviceregister/o;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "pre_installed_channel"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v1, "apk_first_install_time"

    iget-wide v3, v0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-virtual {p1, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v3, "is_system_app"

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-virtual {p1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

.method private a(ZZ)V
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    sget-object v2, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/deviceregister/DeviceRegisterManager$a;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    invoke-interface {v2, p1, p2}, Lcom/ss/android/deviceregister/DeviceRegisterManager$a;->onRemoteConfigUpdate(ZZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic a(Lcom/ss/android/deviceregister/core/e;Ljava/lang/Throwable;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/deviceregister/core/e;->a(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/Throwable;)Z
    .locals 3

    instance-of v0, p1, Lcom/bytedance/common/utility/d;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    check-cast p1, Lcom/bytedance/common/utility/d;

    invoke-virtual {p1}, Lcom/bytedance/common/utility/d;->getResponseCode()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Retry#shouldRetryWhenError statusCode: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->v(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/ss/android/deviceregister/core/e;->K:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0xc8

    if-lt p1, v0, :cond_1

    const/16 v0, 0x12d

    if-eq p1, v0, :cond_1

    const/16 v0, 0x12e

    if-eq p1, v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    return v1
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/core/e;->s:Z

    return p0
.end method

.method public static addCustomHeader(Landroid/os/Bundle;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ss/android/deviceregister/core/e;->o:Landroid/os/Bundle;

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0, p0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public static addOnDeviceRegisterConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic b(Lcom/ss/android/deviceregister/core/e;I)I
    .locals 0

    iput p1, p0, Lcom/ss/android/deviceregister/core/e;->u:I

    return p1
.end method

.method static synthetic b(Lcom/ss/android/deviceregister/core/e;J)J
    .locals 0

    iput-wide p1, p0, Lcom/ss/android/deviceregister/core/e;->C:J

    return-wide p1
.end method

.method static synthetic b(Lcom/ss/android/deviceregister/core/e;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->y:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic b()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/core/e;->E:Z

    return v0
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/core/e;->r:Z

    return p0
.end method

.method static synthetic c()J
    .locals 2

    sget-wide v0, Lcom/ss/android/deviceregister/core/e;->z:J

    return-wide v0
.end method

.method static synthetic c(Lcom/ss/android/deviceregister/core/e;J)J
    .locals 0

    iput-wide p1, p0, Lcom/ss/android/deviceregister/core/e;->A:J

    return-wide p1
.end method

.method static synthetic c(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->n:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic c(Z)Z
    .locals 0

    sput-boolean p0, Lcom/ss/android/deviceregister/core/e;->O:Z

    return p0
.end method

.method private d(Z)V
    .locals 3

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    sget-object v2, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/deviceregister/DeviceRegisterManager$a;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    invoke-interface {v2, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager$a;->onDidLoadLocally(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic d()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/core/e;->s:Z

    return v0
.end method

.method static synthetic d(Lcom/ss/android/deviceregister/core/e;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/android/deviceregister/core/e;->K:Z

    return p0
.end method

.method static synthetic e(Lcom/ss/android/deviceregister/core/e;)I
    .locals 2

    iget v0, p0, Lcom/ss/android/deviceregister/core/e;->w:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ss/android/deviceregister/core/e;->w:I

    return v0
.end method

.method static synthetic e()J
    .locals 2

    sget-wide v0, Lcom/ss/android/deviceregister/core/e;->G:J

    return-wide v0
.end method

.method static synthetic f(Lcom/ss/android/deviceregister/core/e;)I
    .locals 0

    iget p0, p0, Lcom/ss/android/deviceregister/core/e;->u:I

    return p0
.end method

.method static synthetic f()Landroid/os/Bundle;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->o:Landroid/os/Bundle;

    return-object v0
.end method

.method static synthetic g(Lcom/ss/android/deviceregister/core/e;)J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->A:J

    return-wide v0
.end method

.method static synthetic g()Ljava/lang/ThreadLocal;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->M:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static synthetic h(Lcom/ss/android/deviceregister/core/e;)J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->B:J

    return-wide v0
.end method

.method static synthetic h()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->k:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic i(Lcom/ss/android/deviceregister/core/e;)I
    .locals 0

    iget p0, p0, Lcom/ss/android/deviceregister/core/e;->w:I

    return p0
.end method

.method static synthetic i()Lcom/ss/android/deviceregister/base/c;
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->j:Lcom/ss/android/deviceregister/base/c;

    return-object v0
.end method

.method public static isNewUser()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/deviceregister/core/e;->O:Z

    return v0
.end method

.method private j()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-static {v2}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "last_config_version"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/ss/android/deviceregister/core/e;->u:I

    const-string v3, "install_id"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-static {v3}, Lcom/ss/android/deviceregister/base/e;->getChannelCompat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "dr_channel"

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    iget v4, p0, Lcom/ss/android/deviceregister/core/e;->u:I

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getVersionCode()I

    move-result v5

    if-ne v4, v5, :cond_1

    if-eqz v3, :cond_1

    const-string v3, "last_config_time"

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    move-wide v0, v2

    :goto_0
    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e;->getInstallId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v3

    if-nez v2, :cond_1

    if-nez v3, :cond_1

    iput-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->A:J

    :cond_1
    return-void
.end method

.method static synthetic j(Lcom/ss/android/deviceregister/core/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/e;->k()V

    return-void
.end method

.method static synthetic k(Lcom/ss/android/deviceregister/core/e;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    return-object p0
.end method

.method private k()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->J:Lcom/ss/android/deviceregister/core/e$b;

    if-nez v0, :cond_0

    new-instance v0, Lcom/ss/android/deviceregister/core/e$b;

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/ss/android/deviceregister/core/e$b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->J:Lcom/ss/android/deviceregister/core/e$b;

    :cond_0
    new-instance v0, Lcom/ss/android/deviceregister/core/e$2;

    invoke-direct {v0, p0}, Lcom/ss/android/deviceregister/core/e$2;-><init>(Lcom/ss/android/deviceregister/core/e;)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->N:Lcom/ss/android/deviceregister/core/e$b$a;

    const-string v0, "Retry#\u5931\u8d253\u6b21\u540e\u76d1\u542c\u7f51\u7edc\u8bf7\u6c42"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->J:Lcom/ss/android/deviceregister/core/e$b;

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->N:Lcom/ss/android/deviceregister/core/e$b$a;

    invoke-virtual {v0, v1}, Lcom/ss/android/deviceregister/core/e$b;->observe(Lcom/ss/android/deviceregister/core/e$b$a;)V

    return-void
.end method

.method static synthetic l(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->F:Ljava/lang/String;

    return-object p0
.end method

.method private l()V
    .locals 5

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v0}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/android/deviceregister/base/e;->updateHeaderDidAndIid(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    sget-object v2, Lcom/ss/android/deviceregister/core/e;->L:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ss/android/deviceregister/DeviceRegisterManager$a;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    iget-object v3, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v3}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lcom/ss/android/deviceregister/DeviceRegisterManager$a;->onDeviceRegistrationInfoChanged(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic m(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/core/e$b$a;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->N:Lcom/ss/android/deviceregister/core/e$b$a;

    return-object p0
.end method

.method static synthetic n(Lcom/ss/android/deviceregister/core/e;)Lcom/ss/android/deviceregister/core/e$b;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->J:Lcom/ss/android/deviceregister/core/e$b;

    return-object p0
.end method

.method static synthetic o(Lcom/ss/android/deviceregister/core/e;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->x:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static onUpdateActivityTime()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/ss/android/deviceregister/core/e;->z:J

    return-void
.end method

.method static synthetic p(Lcom/ss/android/deviceregister/core/e;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic q(Lcom/ss/android/deviceregister/core/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/e;->l()V

    return-void
.end method

.method public static setCustomMonitor(Lcom/ss/android/deviceregister/base/c;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/core/e;->j:Lcom/ss/android/deviceregister/base/c;

    return-void
.end method

.method public static setILogDepend(Lcom/ss/android/deviceregister/base/d;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/core/e;->l:Lcom/ss/android/deviceregister/base/d;

    invoke-static {p0}, Lcom/ss/android/deviceregister/base/e;->setILogDepend(Lcom/ss/android/deviceregister/base/d;)V

    return-void
.end method

.method public static setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)V
    .locals 0

    sput-object p0, Lcom/ss/android/deviceregister/core/e;->m:Lcom/ss/android/deviceregister/o;

    return-void
.end method

.method public static tryWaitDeviceInit(Landroid/content/Context;)V
    .locals 2

    const-wide/16 v0, -0x1

    invoke-static {p0, v0, v1}, Lcom/ss/android/deviceregister/core/e;->tryWaitDeviceInit(Landroid/content/Context;J)V

    return-void
.end method

.method public static tryWaitDeviceInit(Landroid/content/Context;J)V
    .locals 6

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->M:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lcom/ss/android/deviceregister/core/e;->k:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ss/android/deviceregister/core/e;->r:Z

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    monitor-exit v0

    return-void

    :cond_3
    sget-boolean v1, Lcom/ss/android/deviceregister/core/e;->s:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_4

    const-wide/16 v1, 0xfa0

    goto :goto_0

    :cond_4
    const-wide/16 v1, 0x5dc

    :goto_0
    const-wide/16 v3, -0x1

    cmp-long v5, p1, v3

    if-eqz v5, :cond_7

    const-wide/32 v1, 0x1d4c0

    cmp-long v3, p1, v1

    if-lez v3, :cond_5

    move-wide p1, v1

    goto :goto_1

    :cond_5
    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gez v3, :cond_6

    const-wide/16 p1, 0x3e8

    :cond_6
    :goto_1
    move-wide v1, p1

    :cond_7
    :try_start_1
    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :try_start_2
    invoke-static {p0}, Lcom/ss/android/deviceregister/core/e;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    sput-boolean p0, Lcom/ss/android/deviceregister/core/e;->r:Z

    :cond_8
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method


# virtual methods
.method protected abstract a(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method protected a(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    sget-object v0, Lcom/ss/android/deviceregister/core/e;->l:Lcom/ss/android/deviceregister/base/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/ss/android/deviceregister/base/d;->onDeviceRegisterEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method protected a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/deviceregister/core/e;->t:Z

    return v0
.end method

.method public clearWhenSwitchChildMode(Z)V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    iput-boolean p1, p0, Lcom/ss/android/deviceregister/core/e;->t:Z

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    const-string v1, "device_id"

    invoke-interface {v0, v1}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    const-string v1, "install_id"

    invoke-interface {v0, v1}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    const-string v2, "clientudid"

    invoke-interface {v0, v2}, Lcom/ss/android/deviceregister/core/cache/a;->clear(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/utils/a;->clear(Landroid/content/Context;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->clearHeaderCache()V

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-static {v1, v0, p1}, Lcom/ss/android/deviceregister/base/e;->getHeader(Landroid/content/Context;Lorg/json/JSONObject;Z)Z

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->y:Lorg/json/JSONObject;

    return-void
.end method

.method public getClientUDID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v0}, Lcom/ss/android/deviceregister/core/cache/a;->getClientUDID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    invoke-interface {v0}, Lcom/ss/android/deviceregister/core/cache/a;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInstallId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->D:Ljava/lang/String;

    return-object v0
.end method

.method public getLastConfigVersion()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/ss/android/deviceregister/core/e;->u:I

    return v0
.end method

.method public getOpenUdid()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->b:Lcom/ss/android/deviceregister/core/cache/a;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/ss/android/deviceregister/core/cache/a;->getOpenUdid(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public init()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->y:Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/ss/android/deviceregister/core/e;->j()V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->y:Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e;->a()Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/ss/android/deviceregister/base/e;->getHeader(Landroid/content/Context;Lorg/json/JSONObject;Z)Z

    new-instance v0, Lcom/ss/android/deviceregister/core/e$a;

    invoke-direct {v0, p0}, Lcom/ss/android/deviceregister/core/e$a;-><init>(Lcom/ss/android/deviceregister/core/e;)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/core/e;->H:Lcom/ss/android/deviceregister/core/e$a;

    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e$a;->start()V

    return-void
.end method

.method public resetDidWhenSwitchChildMode(ZJLcom/ss/android/deviceregister/n;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iput-boolean p1, p0, Lcom/ss/android/deviceregister/core/e;->t:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->A:J

    iput-wide v0, p0, Lcom/ss/android/deviceregister/core/e;->C:J

    iget-object p1, p0, Lcom/ss/android/deviceregister/core/e;->H:Lcom/ss/android/deviceregister/core/e$a;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    iput v0, p1, Lcom/ss/android/deviceregister/core/e$a;->a:I

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->clearHeaderCache()V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->v:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e;->a()Z

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/ss/android/deviceregister/base/e;->getHeader(Landroid/content/Context;Lorg/json/JSONObject;Z)Z

    iput-object p1, p0, Lcom/ss/android/deviceregister/core/e;->y:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/ss/android/deviceregister/core/e;->I:Lcom/ss/android/deviceregister/n;

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/core/e;->tryUpdateDeviceId()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p4, Lcom/ss/android/deviceregister/core/e$1;

    invoke-direct {p4, p0}, Lcom/ss/android/deviceregister/core/e$1;-><init>(Lcom/ss/android/deviceregister/core/e;)V

    invoke-virtual {p1, p4, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public saveAppTrack(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    :try_start_0
    iput-object p2, p0, Lcom/ss/android/deviceregister/core/e;->F:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    invoke-static {p1, p2}, Lcom/ss/android/deviceregister/base/e;->saveAppTrack(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public stop()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->n:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    sput-boolean v1, Lcom/ss/android/deviceregister/core/e;->E:Z

    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->n:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public tryUpdateDeviceId()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/android/deviceregister/core/e;->n:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public updateDeviceInfo()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/core/e;->H:Lcom/ss/android/deviceregister/core/e$a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/ss/android/deviceregister/core/e$a;->a()V

    return-void
.end method
