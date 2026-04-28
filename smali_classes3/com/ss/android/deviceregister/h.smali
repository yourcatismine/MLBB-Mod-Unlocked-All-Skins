.class public Lcom/ss/android/deviceregister/h;
.super Ljava/lang/Object;
.source "DeviceRegisterParameterFactory.java"


# static fields
.field public static final CLASS_NAME_NEW_USER_MODE:Ljava/lang/String; = "com.ss.android.deviceregister.newuser.DeviceParamsProvider"

.field private static final a:Ljava/lang/String; = "new_user"

.field private static b:Lcom/ss/android/deviceregister/core/cache/a;

.field private static c:Ljava/lang/String;

.field private static d:Landroid/accounts/AccountManager;

.field private static e:Landroid/accounts/Account;

.field private static f:Landroid/accounts/Account;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Z
    .locals 2

    sget-object v0, Lcom/ss/android/deviceregister/h;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getChannel()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/deviceregister/h;->c:Ljava/lang/String;

    :cond_0
    const-string v0, "local_test"

    sget-object v1, Lcom/ss/android/deviceregister/h;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static getProvider(Landroid/content/Context;)Lcom/ss/android/deviceregister/core/cache/a;
    .locals 6

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->hasInit()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    if-nez v0, :cond_4

    const-class v0, Lcom/ss/android/deviceregister/h;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    if-nez v1, :cond_3

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/ss/android/deviceregister/h;->isNewUserMode(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/ss/android/deviceregister/newusermode/b;->getInstance(Landroid/content/Context;)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/deviceregister/newusermode/b;->isAutoMode()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/ss/android/deviceregister/newusermode/b;->getInstance(Landroid/content/Context;)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/deviceregister/newusermode/b;->clearCache()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    :try_start_1
    const-string v1, "com.ss.android.deviceregister.newuser.DeviceParamsProvider"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/deviceregister/core/cache/a;

    sput-object v1, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    const-string v1, "create new user device param provider success"

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "class com.ss.android.deviceregister.newuser.DeviceParamsProvider not fount"

    invoke-static {v2, v1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    sget-object v1, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    if-nez v1, :cond_3

    new-instance v1, Lcom/ss/android/deviceregister/f;

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isLocalTest()Z

    move-result v2

    invoke-direct {v1, p0, v2}, Lcom/ss/android/deviceregister/f;-><init>(Landroid/content/Context;Z)V

    sput-object v1, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    sget-object p0, Lcom/ss/android/deviceregister/h;->f:Landroid/accounts/Account;

    if-eqz p0, :cond_3

    move-object v2, v1

    check-cast v2, Lcom/ss/android/deviceregister/f;

    invoke-virtual {v1, p0}, Lcom/ss/android/deviceregister/f;->setAccount(Landroid/accounts/Account;)V

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v1, "context == null"

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_4
    :goto_2
    sget-object p0, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "please init TeaAgent first"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isNewUserMode(Landroid/content/Context;)Z
    .locals 2

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/ss/android/deviceregister/h;->a()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/ss/android/deviceregister/newusermode/b;->getInstance(Landroid/content/Context;)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/newusermode/b;->isNewUserMode()Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#isNewUserMode false. context="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " isDebugChannel()="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/ss/android/deviceregister/h;->a()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static setAccount(Landroid/content/Context;Landroid/accounts/Account;)V
    .locals 1

    sget-object p0, Lcom/ss/android/deviceregister/h;->b:Lcom/ss/android/deviceregister/core/cache/a;

    instance-of v0, p0, Lcom/ss/android/deviceregister/f;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/ss/android/deviceregister/f;

    invoke-virtual {p0, p1}, Lcom/ss/android/deviceregister/f;->setAccount(Landroid/accounts/Account;)V

    goto :goto_0

    :cond_0
    sput-object p1, Lcom/ss/android/deviceregister/h;->f:Landroid/accounts/Account;

    :goto_0
    invoke-static {p1}, Lcom/ss/android/deviceregister/newusermode/c;->setAccount(Landroid/accounts/Account;)V

    return-void
.end method

.method public static setNewUserMode(Landroid/content/Context;Z)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/ss/android/deviceregister/h;->a()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/ss/android/deviceregister/newusermode/b;->getInstance(Landroid/content/Context;)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ss/android/deviceregister/newusermode/b;->setNewUserMode(Z)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ss/android/deviceregister/newusermode/b;->done()V

    :cond_1
    :goto_0
    return-void
.end method
