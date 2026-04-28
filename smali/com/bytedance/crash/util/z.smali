.class public Lcom/bytedance/crash/util/z;
.super Ljava/lang/Object;
.source "NpthUtil.java"


# static fields
.field public static final HAS_ENVINFO_FILE:Ljava/lang/String; = "has_envinfo_file"

.field public static final HAS_FDS_FILE:Ljava/lang/String; = "has_fds_file"

.field public static final HAS_KEYMAP_FILE:Ljava/lang/String; = "has_pthread_key_map_file"

.field public static final HAS_LOGCAT:Ljava/lang/String; = "has_logcat"

.field public static final HAS_LOGCAT_FILE:Ljava/lang/String; = "has_logcat_file"

.field public static final HAS_MALLOC_INFO_FILE:Ljava/lang/String; = "has_malloc_file"

.field public static final HAS_MAPS_FILE:Ljava/lang/String; = "has_maps_file"

.field public static final HAS_MEMINFO_FILE:Ljava/lang/String; = "has_meminfo_file"

.field public static final HAS_NATIVE_STACK:Ljava/lang/String; = "has_native_stack"

.field public static final HAS_PTHREADKEY_FILE:Ljava/lang/String; = "has_pthread_key_file"

.field public static final HAS_PTHREADS_FILE:Ljava/lang/String; = "has_pthreads_file"

.field public static final HAS_THREADS_FILE:Ljava/lang/String; = "has_threads_file"

.field public static final HAS_TOMBSTONE_FILE:Ljava/lang/String; = "has_tombstone_file"

.field public static final HAS_VIEW_TREE:Ljava/lang/String; = "has_view_tree"

.field public static final LOGCAT_TYPE:Ljava/lang/String; = "logcat_type"

.field public static final RETURN_ANR:I = 0x100

.field public static final RETURN_CRASH_DEFAULT:I = 0x200

.field public static final RETURN_CRASH_SIMPLE:I = 0x1

.field public static final RETURN_CRASH_STEP:I = 0x4

.field public static final RETURN_IS_LAUNCH:I = 0x2

.field public static final RETURN_NO_LAUNCH:I = 0x400

.field public static final RETURN_NO_LIMIT_CRASH:I = 0x10000

.field public static final RETURN_UPLOAD_DIRECT:I = 0x800

.field public static final RETURN_WRITE_STACK_BASE_ERR:I = 0x8000

.field public static final RETURN_WRITE_STACK_NPTH_ERR:I = 0x2000

.field public static final RETURN_WRITE_STACK_SYS_ERR:I = 0x4000

.field private static final a:Ljava/lang/String; = "UPLOAD_CHECK"

.field private static b:I = 0x0

.field private static final c:I = 0x4

.field private static final d:I = 0x8

.field private static final e:I = 0x10

.field private static final f:I = 0x20

.field private static final g:I = 0x40

.field private static final h:I = 0x80

.field private static final i:I = 0x1000


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(I)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/util/z;->c(I)V

    return-void
.end method

.method private static a(JLjava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p3, p0, v0

    if-eqz p3, :cond_0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p4, p2, p0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    if-eq p0, p1, :cond_1

    const-string v0, "_not_"

    const-string v1, "err_"

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p3}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p3}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    if-nez p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "err_null_"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "err_empty_"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method private static a(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_false"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    const-string p3, "filters"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p0, p1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/util/z;->c(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {p0, p1}, Lcom/bytedance/crash/util/z;->d(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {p0, p1}, Lcom/bytedance/crash/util/z;->e(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method private static a(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "logcat.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "has_logcat_file"

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    invoke-static {v1, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "logerr.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "native"

    goto :goto_0

    :cond_1
    const-string v0, "java"

    :goto_0
    const-string v1, "filters"

    const-string v2, "logcat_type"

    invoke-static {p0, v1, v2, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "maps.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "has_maps_file"

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    invoke-static {v1, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "pthread_key_info.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "has_pthread_key_file"

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    invoke-static {v1, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "pthread_key_map.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "has_pthread_key_map_file"

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    invoke-static {v1, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "envinfo.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    const-string v1, "has_envinfo_file"

    invoke-static {v1, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "meminfo.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    const-string v1, "has_meminfo_file"

    invoke-static {v1, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "threads.txt"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    const-string v2, "has_threads_file"

    invoke-static {v2, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {p2}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsLeakFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    const-string v2, "has_pthreads_file"

    invoke-static {v2, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {p2}, Lcom/bytedance/crash/util/u;->getNativeCrashMallocInfoFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    const-string v2, "has_malloc_file"

    invoke-static {v2, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    const-string v2, "fds.txt"

    invoke-direct {v0, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result v0

    const-string v2, "has_fds_file"

    invoke-static {v2, v0, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result p2

    const-string v0, "has_view_tree"

    invoke-static {v0, p2, p0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method private static a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 7

    const-string v0, "sdk_version_name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "sdk_version"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "os"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Android"

    invoke-static {v2, v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "os_version"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "os_api"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "device_model"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "device_brand"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "device_manufacturer"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "cpu_abi"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "package"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "unique_key"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string/jumbo v0, "version_get_time"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    move-wide v1, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v5, "crash_time"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    sub-long/2addr v1, v5

    :goto_0
    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    const-string v3, "normal"

    goto :goto_1

    :cond_1
    cmp-long v5, v1, v3

    if-gez v5, :cond_2

    const-string v3, "old"

    goto :goto_1

    :cond_2
    const-string v3, "new"

    :goto_1
    const-string v4, "filters"

    invoke-static {p1, v4, v0, v3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1, v2, v0, p2, p3}, Lcom/bytedance/crash/util/z;->a(JLjava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const-string p3, "first_update_launch"

    const/4 v0, -0x1

    invoke-virtual {p0, p3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v0, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    const-string/jumbo v0, "value"

    :goto_2
    invoke-static {v0, p3, p2}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v4, p3, p0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static a([Ljava/lang/Object;ILjava/util/ArrayList;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;I",
            "Ljava/util/ArrayList<",
            "TT;>;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    aget-object p0, p0, p1

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    aget-object v0, p0, p1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/crash/util/z;->a([Ljava/lang/Object;ILjava/util/ArrayList;Ljava/lang/Runnable;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/crash/util/z;->a([Ljava/lang/Object;ILjava/util/ArrayList;Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method private static b(I)V
    .locals 1

    sget v0, Lcom/bytedance/crash/util/z;->b:I

    or-int/2addr p0, v0

    sput p0, Lcom/bytedance/crash/util/z;->b:I

    return-void
.end method

.method private static b(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 5

    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    const-string v2, "data"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "mainStackFromTrace"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "at"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/2addr v1, v0

    goto :goto_0

    :catchall_0
    const/4 v1, -0x1

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "has_native_stack"

    invoke-static {v2, v3, v4, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    if-ne v1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v0, "filters"

    invoke-static {p0, v0, v4, p1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static c(I)V
    .locals 4

    const/16 v0, 0x200

    sput v0, Lcom/bytedance/crash/util/z;->b:I

    invoke-static {p0}, Lcom/bytedance/crash/util/z;->b(I)V

    invoke-static {}, Lcom/bytedance/crash/java/a;->getInstance()Lcom/bytedance/crash/java/a;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TestMockException:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/bytedance/crash/util/z;->b:I

    invoke-static {v3}, Lcom/bytedance/crash/util/z;->d(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/java/a;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static c(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "miniapp_id"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "plugin_info"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v1, "process_name"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v1, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 7

    const-string v0, "data"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "header"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "UPLOAD_CHECK"

    if-nez v0, :cond_0

    const-string p0, "upload data empty"

    invoke-static {v4, p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_0
    if-nez v1, :cond_1

    const-string p0, "upload header empty"

    invoke-static {v4, p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_1
    instance-of v5, v0, Lorg/json/JSONArray;

    if-eqz v5, :cond_2

    sget-object p0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    const-string v5, "check launch "

    invoke-static {v4, v5}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    check-cast v0, Lorg/json/JSONArray;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/z;->g(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_2
    const-string v0, "is_anr"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_3

    sget-object v0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {p0, v2}, Lcom/bytedance/crash/util/z;->b(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const-string v5, "check anr "

    invoke-static {v4, v5}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    move-object v6, v0

    move-object v0, p0

    move-object p0, v6

    goto :goto_1

    :cond_3
    const-string v0, "is_native_crash"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v5, :cond_4

    sget-object v0, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    const-string v5, "check native "

    invoke-static {v4, v5}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    const-string v0, "is_dart"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v5, :cond_5

    sget-object p0, Lcom/bytedance/crash/CrashType;->DART:Lcom/bytedance/crash/CrashType;

    const-string p0, "check dart "

    invoke-static {v4, p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_5
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    const-string v5, "check java "

    invoke-static {v4, v5}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :goto_1
    const-string v4, "crash_type"

    invoke-static {v2, v4, p0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 p0, -0x1

    const-string v4, "succ_step"

    invoke-virtual {v0, v4, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v2, v4, p0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/z;->f(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v1, v0, v2, v3}, Lcom/bytedance/crash/util/z;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/z;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v0, v2, p1}, Lcom/bytedance/crash/util/z;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Ljava/io/File;)V

    const-string p0, "crash_data_check"

    invoke-static {p0, v2, v3}, Lcom/bytedance/crash/runtime/m;->reportEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static crashFileExist(Ljava/io/File;)Z
    .locals 4

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x80

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static d(I)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v1, p0, 0x100

    if-lez v1, :cond_0

    const-string v1, "RETURN_ANR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    and-int/lit8 v1, p0, 0x2

    if-lez v1, :cond_1

    const-string v1, "RETURN_IS_LAUNCH "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    and-int/lit8 v1, p0, 0x1

    if-lez v1, :cond_2

    const-string v1, "RETURN_CRASH_SIMPLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    and-int/lit8 v1, p0, 0x4

    if-lez v1, :cond_3

    const-string v2, "RETURN_CRASH_STEP "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-lez v1, :cond_4

    const-string v1, "RETURN_CRASH_STEP_1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    and-int/lit8 v1, p0, 0x8

    if-lez v1, :cond_5

    const-string v1, "RETURN_CRASH_STEP_2 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    and-int/lit8 v1, p0, 0x10

    if-lez v1, :cond_6

    const-string v1, "RETURN_CRASH_STEP_3 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    and-int/lit8 v1, p0, 0x20

    if-lez v1, :cond_7

    const-string v1, "RETURN_CRASH_STEP_4 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    and-int/lit8 v1, p0, 0x40

    if-lez v1, :cond_8

    const-string v1, "RETURN_CRASH_STEP_5 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    and-int/lit16 v1, p0, 0x80

    if-lez v1, :cond_9

    const-string v1, "RETURN_CRASH_STEP_6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    and-int/lit16 v1, p0, 0x200

    if-lez v1, :cond_a

    const-string v1, "RETURN_CRASH_DEFAULT "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    and-int/lit16 v1, p0, 0x400

    if-lez v1, :cond_b

    const-string v1, "RETURN_NO_LAUNCH "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    and-int/lit16 v1, p0, 0x800

    if-lez v1, :cond_c

    const-string v1, "RETURN_UPLOAD_DIRECT "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    const/high16 v1, 0x10000

    and-int/2addr v1, p0

    if-lez v1, :cond_d

    const-string v1, "RETURN_NO_LIMIT_CRASH "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    and-int/lit16 v1, p0, 0x1000

    if-lez v1, :cond_e

    const-string v1, "RETURN_IS_OOM "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    and-int/lit16 v1, p0, 0x2000

    if-lez v1, :cond_f

    const-string v1, "RETURN_WRITE_STACK_NPTH_ERR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    and-int/lit16 v1, p0, 0x4000

    if-lez v1, :cond_10

    const-string v1, "RETURN_WRITE_STACK_SYS_ERR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    const v1, 0x8000

    and-int/2addr p0, v1

    if-lez p0, :cond_11

    const-string p0, "RETURN_WRITE_STACK_BASE_ERR "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static d(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "pid"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "app_start_time"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "app_start_time_readable"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "patch_info"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "is_background"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "activity_trace"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "custom_long"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v1, "custom"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v1, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "activity_track"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public static varargs doJavaCrashMulti([Ljava/lang/Integer;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->isEmpty(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v1, Lcom/bytedance/crash/util/z$1;

    invoke-direct {v1, v0}, Lcom/bytedance/crash/util/z$1;-><init>(Ljava/util/ArrayList;)V

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/bytedance/crash/util/z;->a([Ljava/lang/Object;ILjava/util/ArrayList;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static e(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "battery"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "filters"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method private static f(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 3

    const-string v0, "logcat"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {p0, v0}, Lcom/bytedance/crash/util/q;->jsonArrayEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "filters"

    const-string v2, "has_logcat"

    invoke-static {p0, v1, v2, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "crash_time"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "crash_uuid"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v0, "storage"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "sdk_version"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "filters:sdk_version"

    invoke-static {v0, v2, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "is_root"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "filters:is_root"

    invoke-static {v0, v2, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "is_64_devices"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "filters:is_64_devices"

    invoke-static {v0, v2, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "is_64_runtime"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "filters:is_64_runtime"

    invoke-static {v0, v2, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "is_x86_devices"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "filters:is_x86_devices"

    invoke-static {v0, v2, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "kernel_version"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "filters:kernel_version"

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method private static g(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 1

    const-string v0, "launch_did"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/util/z;->a(Ljava/lang/Object;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static isEmpty(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static mapPutOrIncrease(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ")",
            "Ljava/lang/Long;"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    :cond_1
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    :cond_2
    :goto_0
    const-wide/16 p0, -0x1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static mapPutOrIncrease(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Float;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    add-float/2addr v0, p2

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_1
    return-void
.end method

.method public static mapValueSum(Ljava/util/Map;)Ljava/lang/Float;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;)",
            "Ljava/lang/Float;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    add-float/2addr v0, v1

    goto :goto_0

    :cond_1
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public static parseInt(Ljava/lang/Object;I)I
    .locals 1

    if-nez p0, :cond_0

    return p1

    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_2

    :try_start_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    :cond_2
    return p1
.end method

.method public static shouldReturn(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static stepTag(I)I
    .locals 2

    const/4 v0, 0x4

    if-eqz p0, :cond_5

    const/4 v1, 0x1

    if-eq p0, v1, :cond_4

    const/4 v1, 0x2

    if-eq p0, v1, :cond_3

    const/4 v1, 0x3

    if-eq p0, v1, :cond_2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 p0, 0x80

    return p0

    :cond_1
    const/16 p0, 0x40

    return p0

    :cond_2
    const/16 p0, 0x20

    return p0

    :cond_3
    const/16 p0, 0x10

    return p0

    :cond_4
    const/16 p0, 0x8

    return p0

    :cond_5
    return v0
.end method
