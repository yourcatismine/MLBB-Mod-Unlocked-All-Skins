.class public final Lcom/bytedance/crash/nativecrash/e;
.super Ljava/lang/Object;
.source "NativeCrashFileManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/nativecrash/e$a;,
        Lcom/bytedance/crash/nativecrash/e$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "localDebug"

.field private static final b:Ljava/lang/String; = "NATIVE"

.field private static final g:J = 0x7d000L

.field private static final h:I = 0x3c0

.field private static final i:I = 0x15e

.field private static final j:I = 0x2bc000

.field private static final k:I = 0x3b6000

.field private static n:Ljava/lang/Boolean;


# instance fields
.field private final c:Landroid/content/Context;

.field private d:Lcom/bytedance/crash/nativecrash/e$b;

.field private e:Ljava/lang/String;

.field private f:Lcom/bytedance/crash/nativecrash/a;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/e;->c:Landroid/content/Context;

    return-void
.end method

.method private a(Lcom/bytedance/crash/entity/b;)V
    .locals 2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "is_native_crash"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "repack_time"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "crash_uuid"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/o$a;->getJiffyMills()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "jiffy"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private a(Lcom/bytedance/crash/entity/b;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/entity/b;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/bytedance/crash/util/NativeTools;->compatibleBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "lib_name"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "lib_uuid"

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    const-string p2, "crash_lib_uuid"

    invoke-virtual {p1, p2, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private a(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    const-string v1, "asan_report"

    invoke-direct {p0, v0, v1}, Lcom/bytedance/crash/nativecrash/e;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v1, "true"

    const-string v2, "false"

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    const-string v3, "has_asan"

    invoke-interface {p1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/a;->getAsanExceptionFlag()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    const-string v0, "has_asan_file"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method private a(Ljava/io/File;Ljava/lang/String;)Z
    .locals 7

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception v4

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v5

    const-string v6, "NPTH_CATCH"

    invoke-virtual {v5, v6, v4}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private b(Lcom/bytedance/crash/entity/b;)V
    .locals 3

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->checkRoot()Z

    move-result v1

    const-string v2, "is_root"

    if-eqz v1, :cond_0

    const-string v1, "true"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string v1, "false"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    invoke-direct {p0, v0}, Lcom/bytedance/crash/nativecrash/e;->a(Ljava/util/Map;)V

    const-string v1, "sdk_version"

    const-string v2, "3.1.6-rc.68-g.oversea"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "java_data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "has_java_stack"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->filterDevice()V

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setFilters(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/AppDataCenter;->a(Lorg/json/JSONObject;)V

    return-void
.end method

.method private c(Lcom/bytedance/crash/entity/b;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getLibraryBuildIDs()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/nativecrash/e;->a(Lcom/bytedance/crash/entity/b;Ljava/util/Map;)V

    return-void
.end method

.method public static checkIsForkCrash(Lorg/json/JSONObject;)Z
    .locals 7

    const-string v0, "pid"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "start_pid"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "fork_crash"

    const-string v4, "filters"

    const/4 v5, 0x0

    if-eq v0, v1, :cond_3

    if-ne v2, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    if-eq v0, v2, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    invoke-static {v6}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v4, v3, v6}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    if-eq v0, v2, :cond_2

    const/4 v5, 0x1

    :cond_2
    return v5

    :cond_3
    :goto_1
    const-string v0, "false"

    invoke-static {p0, v4, v3, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return v5
.end method

.method public static checkRoot()Z
    .locals 12

    sget-object v0, Lcom/bytedance/crash/nativecrash/e;->n:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const-string v1, "/data/local/su"

    const-string v2, "/data/local/bin/su"

    const-string v3, "/data/local/xbin/su"

    const-string v4, "/system/xbin/su"

    const-string v5, "/system/bin/su"

    const-string v6, "/system/bin/.ext/su"

    const-string v7, "/system/bin/failsafe/su"

    const-string v8, "/system/sd/xbin/su"

    const-string v9, "/system/usr/we-need-root/su"

    const-string v10, "/sbin/su"

    const-string v11, "/su/bin/su"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xb

    if-ge v2, v3, :cond_2

    aget-object v3, v0, v2

    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Lcom/bytedance/crash/nativecrash/e;->n:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v3

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v4

    const-string v5, "NPTH_CATCH"

    invoke-virtual {v4, v5, v3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/nativecrash/e;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private d(Lcom/bytedance/crash/entity/b;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/a;->getAsanBuildIDs()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/nativecrash/e;->a(Lcom/bytedance/crash/entity/b;Ljava/util/Map;)V

    return-void
.end method

.method private e(Lcom/bytedance/crash/entity/b;)V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/m;->repackStepFile(Lcom/bytedance/crash/entity/b;Ljava/io/File;)Z

    move-result v0

    const-string v1, "has_callback"

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/af;->getStorageData(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setStorageInfo(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    const-string v0, "false"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_0

    :cond_0
    const-string v0, "true"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :goto_0
    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "storage"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/af;->getStorageData(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setStorageInfo(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    :cond_1
    new-instance v0, Lcom/bytedance/crash/entity/Header;

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/crash/entity/Header;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "header"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/entity/Header;->expandJson(Lorg/json/JSONObject;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->addOtherHeader(Lcom/bytedance/crash/entity/Header;)V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "process_name"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "app_start_time"

    const-wide/16 v5, 0x0

    invoke-virtual {v1, v2, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "crash_time"

    invoke-virtual {v7, v8, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    move-wide v5, v1

    invoke-static/range {v3 .. v8}, Lcom/bytedance/crash/entity/Header;->createBodyNextStart(Ljava/lang/String;Landroid/content/Context;JJ)Lcom/bytedance/crash/entity/b;

    move-result-object v1

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/bytedance/crash/entity/b;->setHeader(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    :goto_1
    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/entity/Header;->hasParamsErrInfo(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "params_err"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "filters"

    invoke-static {v1, v4, v3, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    sget-object v1, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-static {p1, v0, v1}, Lcom/bytedance/crash/util/aa;->packUniqueKey(Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/entity/Header;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method private f(Lcom/bytedance/crash/entity/b;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeCrashJavastackFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "NPTH_CATCH"

    if-eqz v1, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/ae;->getExceptionStackFromFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const-string v0, ""

    :goto_0
    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getNativeCrashAbortMsgFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {v1}, Lcom/bytedance/crash/nativecrash/e$a;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v1

    :cond_2
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "java_data"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    invoke-virtual {v0, v2, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private g(Lcom/bytedance/crash/entity/b;)V
    .locals 3

    const-string v0, "\n"

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getNativeCrashFlogFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "native_log"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/m;->toJsonArray(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public static getNativeOOMThreshold()J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    return-wide v0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/entity/Header;->is64BitDevice()Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/32 v0, 0x3b6000

    goto :goto_0

    :cond_1
    const-wide/32 v0, 0x2bc000

    :goto_0
    return-wide v0
.end method

.method private h(Lcom/bytedance/crash/entity/b;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "logcat"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private i(Lcom/bytedance/crash/entity/b;)V
    .locals 7

    const-string v0, "1"

    const-string v1, "AsanReport is Null\n"

    iget-object v2, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    if-nez v2, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v2}, Lcom/bytedance/crash/nativecrash/a;->getAsanPid()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "pid"

    invoke-virtual {p1, v3, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    iget-object v2, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    invoke-virtual {v2}, Lcom/bytedance/crash/nativecrash/a;->getAsanProcessName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    const-string v3, "crash_thread_name"

    invoke-virtual {p1, v3, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    iget-object v2, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    invoke-virtual {v2}, Lcom/bytedance/crash/nativecrash/a;->getAsanFileTime()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_3

    const-string v4, "crash_time"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p1, v4, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    iget-object v2, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    invoke-virtual {v2}, Lcom/bytedance/crash/nativecrash/a;->getAsanData()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "data"

    if-eqz v2, :cond_4

    :try_start_1
    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/a;->getAsanData()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v3, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    const-string v2, "NATIVE"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1, v3, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    const-string v1, "crash_type"

    sget-object v2, Lcom/bytedance/crash/CrashType;->ASAN:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v2}, Lcom/bytedance/crash/CrashType;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "commit_id"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "jenkins_job_id"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method private j(Lcom/bytedance/crash/entity/b;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/constants/a;->CONFIG_FILE:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->CONFIG_INVALID:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "config_crash"

    const-string v3, "gwp_asan"

    invoke-virtual {p1, v2, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->OLD_CONFIG_FILE:Ljava/lang/String;

    invoke-direct {p1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private k(Lcom/bytedance/crash/entity/b;)V
    .locals 7

    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/e;->getCrashHeaderMap()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_7

    if-nez p1, :cond_0

    goto/16 :goto_4

    :cond_0
    const-string v1, "process_name"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {p1, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    const-string v1, "start_time"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "NPTH_CATCH"

    if-eqz v1, :cond_2

    :try_start_0
    invoke-static {v1}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-virtual {p1, v3, v4, v5, v6}, Lcom/bytedance/crash/entity/b;->setAppStartTime(JJ)Lcom/bytedance/crash/entity/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    const-string v1, "pid"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_3

    :try_start_1
    invoke-static {v3}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    const-string v1, "start_pid"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_4

    :try_start_2
    invoke-static {v3}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    const-string v1, "crash_thread_name"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_5

    invoke-virtual {p1, v1, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    const-string v1, "crash_time"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_6

    :try_start_3
    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    const-string v0, "data"

    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/e;->getCrashContent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_7
    :goto_4
    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->e()J

    move-result-wide v0

    return-wide v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeCrashTombstoneFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_0
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "coresize:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->m:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    invoke-static {v3}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v3

    goto :goto_0

    :catchall_1
    move-exception v0

    :goto_0
    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v1, v3, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-static {v2}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_1

    :catchall_2
    move-exception v0

    invoke-static {v2}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    throw v0

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->m:Ljava/lang/String;

    return-object v0
.end method

.method public checkAndUpload(Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/j;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/crash/nativecrash/f;->check(Lcom/bytedance/crash/nativecrash/j;Lorg/json/JSONObject;)V

    return-void
.end method

.method public checkCrashFilter()Z
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/AppDataCenter;->getCrashFilter()Lcom/bytedance/crash/ICrashFilter;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/e;->getCrashContent()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/ICrashFilter;->onNativeCrashFilter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public getCrashBodyFromUploadFile()Lorg/json/JSONObject;
    .locals 4

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeCrashUploadFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v1, v3, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-object v2
.end method

.method public getCrashContent()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getCrashContent()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/e$b;->a(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/b;->getCrashContent()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCrashHeaderMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/e$b;->a(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/b;->getMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->a()J

    move-result-wide v0

    return-wide v0
.end method

.method public isUsable()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->c()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public packAsanNativeCrash()Lorg/json/JSONObject;
    .locals 13

    const-string v0, "params_err"

    :try_start_0
    new-instance v1, Lcom/bytedance/crash/entity/b;

    invoke-direct {v1}, Lcom/bytedance/crash/entity/b;-><init>()V

    invoke-direct {p0, v1}, Lcom/bytedance/crash/nativecrash/e;->a(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v1}, Lcom/bytedance/crash/nativecrash/e;->i(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v1}, Lcom/bytedance/crash/nativecrash/e;->d(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v1}, Lcom/bytedance/crash/nativecrash/e;->b(Lcom/bytedance/crash/entity/b;)V

    iget-object v2, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v2}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getNativeCrashUploadFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lcom/bytedance/crash/entity/Header;

    iget-object v5, p0, Lcom/bytedance/crash/nativecrash/e;->c:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/bytedance/crash/entity/Header;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "header"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/bytedance/crash/entity/Header;->expandJson(Lorg/json/JSONObject;)V

    invoke-virtual {v1, v4}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    invoke-static {v4}, Lcom/bytedance/crash/entity/Header;->addOtherHeader(Lcom/bytedance/crash/entity/Header;)V

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "process_name"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "app_start_time"

    const-wide/16 v9, 0x0

    invoke-virtual {v5, v6, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "crash_time"

    invoke-virtual {v11, v12, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    move-wide v9, v5

    invoke-static/range {v7 .. v12}, Lcom/bytedance/crash/entity/Header;->createBodyNextStart(Ljava/lang/String;Landroid/content/Context;JJ)Lcom/bytedance/crash/entity/b;

    move-result-object v5

    invoke-virtual {v4}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/bytedance/crash/entity/b;->setHeader(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v5}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    :goto_0
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v5}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v4}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/entity/Header;->hasParamsErrInfo(Lorg/json/JSONObject;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v5, "filters"

    invoke-virtual {v4}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v5, v0, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    const/4 v0, 0x0

    invoke-static {v2, v3, v0}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public remove()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/e$b;->b()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method public repackIncompleteNativeCrash()Lorg/json/JSONObject;
    .locals 8

    const-string v0, "header"

    const-string v1, "update_version_code"

    :try_start_0
    new-instance v2, Lcom/bytedance/crash/entity/b;

    invoke-direct {v2}, Lcom/bytedance/crash/entity/b;-><init>()V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->k(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->a(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->j(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->c(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->e(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->f(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->h(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->g(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/nativecrash/e;->b(Lcom/bytedance/crash/entity/b;)V

    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/e;->getCrashHeaderMap()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v4, :cond_0

    :try_start_1
    invoke-static {v3}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-lez v7, :cond_0

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string/jumbo v1, "version_get_time"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    :try_start_2
    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public setCurrentAsanCrashPath(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/a;

    invoke-direct {v0, p1}, Lcom/bytedance/crash/nativecrash/a;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->f:Lcom/bytedance/crash/nativecrash/a;

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/e;->e:Ljava/lang/String;

    return-void
.end method

.method public setCurrentCrashPath(Ljava/io/File;)V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/nativecrash/e$b;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/crash/nativecrash/e$b;-><init>(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;)V

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/e;->d:Lcom/bytedance/crash/nativecrash/e$b;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/e;->e:Ljava/lang/String;

    return-void
.end method
