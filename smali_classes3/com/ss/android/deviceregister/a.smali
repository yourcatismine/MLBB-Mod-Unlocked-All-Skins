.class public abstract Lcom/ss/android/deviceregister/a;
.super Ljava/lang/Object;
.source "AbsDeviceParamsProvider.java"

# interfaces
.implements Lcom/ss/android/deviceregister/core/cache/a;


# static fields
.field private static final d:Ljava/lang/String; = "_local"

.field private static g:Ljava/lang/String;

.field private static h:Ljava/lang/String;

.field private static volatile i:Ljava/lang/String;


# instance fields
.field protected final a:Landroid/content/Context;

.field protected final b:Z

.field protected final c:Ljava/lang/String;

.field private e:Lcom/ss/android/deviceregister/core/cache/internal/b;

.field private final f:Lcom/ss/android/deviceregister/core/cache/internal/a;


# direct methods
.method constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p2}, Lcom/ss/android/deviceregister/a;->a(Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/deviceregister/a;->c:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/ss/android/deviceregister/a;->b:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iput-object p2, p0, Lcom/ss/android/deviceregister/a;->a:Landroid/content/Context;

    new-instance v0, Lcom/ss/android/deviceregister/core/cache/internal/d;

    invoke-direct {v0, p2}, Lcom/ss/android/deviceregister/core/cache/internal/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    new-instance v0, Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-direct {v0, p2}, Lcom/ss/android/deviceregister/core/cache/internal/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/a;->f:Lcom/ss/android/deviceregister/core/cache/internal/a;

    iget-object p2, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    invoke-virtual {p2, v0}, Lcom/ss/android/deviceregister/core/cache/internal/b;->setSuccessor(Lcom/ss/android/deviceregister/core/cache/internal/b;)V

    invoke-static {}, Lcom/ss/android/deviceregister/utils/e;->isAndroidROrHigher()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/ss/android/deviceregister/utils/e;->isTargetROrHigher(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isNeedSharedStorage()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, v0}, Lcom/ss/android/deviceregister/a;->a(Lcom/ss/android/deviceregister/core/cache/internal/b;)V

    :cond_1
    return-void
.end method

.method static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 13

    const/16 v0, 0x15

    new-array v0, v0, [C

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/ss/android/deviceregister/R$string;->key_external_derectory_device_parameter:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/ss/android/deviceregister/core/cache/internal/c;->getBytedanceString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x5

    aput-char v2, v0, v3

    const/16 v2, 0xd

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xb

    aput-char v4, v0, v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x11

    aput-char v4, v0, v6

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/4 v8, 0x2

    aput-char v7, v0, v8

    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x12

    aput-char v9, v0, v10

    const/16 v9, 0xc

    invoke-virtual {p0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v0, v1

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/4 v12, 0x6

    aput-char v11, v0, v12

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    aput-char v3, v0, v2

    const/16 v3, 0x9

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v0, v1

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v11

    aput-char v11, v0, v4

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    aput-char v4, v0, v9

    const/16 v4, 0xf

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    aput-char v9, v0, v7

    invoke-virtual {p0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v9, 0xe

    aput-char v7, v0, v9

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/4 v7, 0x7

    aput-char v6, v0, v7

    const/16 v6, 0x10

    invoke-virtual {p0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    aput-char v9, v0, v6

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    aput-char v5, v0, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    aput-char v1, v0, v4

    const/16 v1, 0x13

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    aput-char v2, v0, v1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    aput-char v1, v0, v3

    const/16 v1, 0x14

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result p0

    aput-char p0, v0, v1

    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {p0, v8, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Z)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    const-string p1, "_local"

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method


# virtual methods
.method protected a(Lcom/ss/android/deviceregister/core/cache/internal/b;)V
    .locals 0

    return-void
.end method

.method protected a(Lorg/json/JSONArray;Ljava/lang/String;)V
    .locals 5

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public clear(Ljava/lang/String;)V
    .locals 2

    const-string v0, "device_id"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-object v1, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    :cond_0
    const-string v0, "openudid"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    sput-object v1, Lcom/ss/android/deviceregister/a;->g:Ljava/lang/String;

    :cond_1
    const-string v0, "clientudid"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    sput-object v1, Lcom/ss/android/deviceregister/a;->h:Ljava/lang/String;

    :cond_2
    iget-object v0, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    invoke-virtual {v0, p1}, Lcom/ss/android/deviceregister/core/cache/internal/b;->clear(Ljava/lang/String;)V

    return-void
.end method

.method public clearDidAndIid(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clear_key_prefix"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/ss/android/deviceregister/base/a;->getApplogStatsSp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "clearKey : "

    if-nez v1, :cond_3

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "device_id"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_1
    const-string v3, "install_id"

    invoke-interface {p1, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {v1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    iget-object p1, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    invoke-virtual {p1, v0}, Lcom/ss/android/deviceregister/core/cache/internal/b;->clear(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " :clear installId and deviceId finish"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " : is already cleared"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "DeviceParamsProvider#clear mCacheHandler.loadDeviceId()="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    const-string v0, ""

    invoke-virtual {p2, v0, v0}, Lcom/ss/android/deviceregister/core/cache/internal/b;->loadDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void
.end method

.method public getClientUDID()Ljava/lang/String;
    .locals 4

    const-string v0, "clientudid"

    sget-object v1, Lcom/ss/android/deviceregister/a;->h:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/a;->h:Ljava/lang/String;

    return-object v0

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/ss/android/deviceregister/a;->a:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getDeviceParamsSpName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/deviceregister/utils/b;->isValidUDID(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    invoke-static {v2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/deviceregister/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_2
    sput-object v2, Lcom/ss/android/deviceregister/a;->h:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    const-string v1, "exception when making client_udid: "

    invoke-static {v1, v0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    monitor-exit p0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    const-string v1, ""

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/ss/android/deviceregister/core/cache/internal/b;->loadDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getOpenUdid(Z)Ljava/lang/String;
    .locals 7

    const-string p1, "openudid"

    sget-object v0, Lcom/ss/android/deviceregister/a;->g:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p1, Lcom/ss/android/deviceregister/a;->g:Ljava/lang/String;

    return-object p1

    :cond_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/deviceregister/utils/d;->getSecureAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    if-eqz v0, :cond_1

    :try_start_0
    const-string v2, "9774d56d682e549c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v1, :cond_6

    :cond_1
    iget-object v2, p0, Lcom/ss/android/deviceregister/a;->a:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getDeviceParamsSpName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/deviceregister/utils/b;->isValidUDID(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    new-instance v5, Ljava/math/BigInteger;

    const/16 v6, 0x50

    invoke-direct {v5, v6, v3}, Ljava/math/BigInteger;-><init>(ILjava/util/Random;)V

    const/16 v3, 0x10

    invoke-virtual {v5, v3}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2d

    if-ne v4, v5, :cond_2

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v1, v4

    if-lez v1, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    if-lez v1, :cond_3

    const/16 v5, 0x46

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_4
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    move-object v0, v3

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v1, "exception when making openudid: "

    invoke-static {v1, p1}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ss/android/deviceregister/a;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_7
    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_8

    sput-object v0, Lcom/ss/android/deviceregister/a;->g:Ljava/lang/String;

    :cond_8
    return-object v0
.end method

.method public setAccount(Landroid/accounts/Account;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/deviceregister/a;->f:Lcom/ss/android/deviceregister/core/cache/internal/a;

    invoke-virtual {v0, p1}, Lcom/ss/android/deviceregister/core/cache/internal/a;->setAccount(Landroid/accounts/Account;)V

    return-void
.end method

.method public updateDeviceId(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Lcom/ss/android/common/applog/NetUtil;->isBadId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/bytedance/common/utility/o;->equal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/deviceregister/a;->e:Lcom/ss/android/deviceregister/core/cache/internal/b;

    sget-object v1, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/ss/android/deviceregister/core/cache/internal/b;->loadDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/ss/android/deviceregister/a;->i:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method
