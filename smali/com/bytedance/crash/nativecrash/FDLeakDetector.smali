.class public Lcom/bytedance/crash/nativecrash/FDLeakDetector;
.super Ljava/lang/Object;
.source "FDLeakDetector.java"


# static fields
.field private static final a:Ljava/lang/String; = "timestamp"

.field private static final b:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final c:Ljava/lang/String; = "tombstone.txt"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lorg/json/JSONArray;ILjava/lang/String;)I
    .locals 1

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static a(JJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->doSetAddrs(JJ)V

    return-void
.end method

.method private static a(Ljava/io/File;)V
    .locals 13

    const-string v0, "\\s"

    const-string v1, "pid:"

    new-instance v2, Ljava/io/File;

    const-string v3, "tombstone.txt"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v3, :cond_2

    new-instance v0, Ljava/io/File;

    const-string v1, "timestamp"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    sub-long/2addr v7, v2

    const-wide/32 v2, 0xa4cb800

    cmp-long v4, v7, v2

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x1

    :goto_0
    invoke-static {v1}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    move v6, v5

    goto :goto_2

    :catchall_0
    move-object v0, v4

    :catchall_1
    move-object v4, v1

    goto :goto_1

    :catchall_2
    move-object v0, v4

    :goto_1
    invoke-static {v4}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    :goto_2
    if-eqz v6, :cond_1

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_1
    return-void

    :cond_2
    new-instance v3, Lcom/bytedance/crash/entity/b;

    invoke-direct {v3}, Lcom/bytedance/crash/entity/b;-><init>()V

    :try_start_3
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_3

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_3
    invoke-static {v2, v5, v1}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v7

    if-gez v7, :cond_4

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_4
    invoke-virtual {v2, v7, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    :goto_3
    array-length v10, v8

    if-ge v9, v10, :cond_8

    aget-object v10, v8, v9

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    const-string v10, "pid"

    add-int/lit8 v11, v9, 0x1

    aget-object v11, v8, v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v6

    invoke-virtual {v11, v5, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_5
    const-string v11, "tid:"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    const-string v10, "tid"

    add-int/lit8 v11, v9, 0x1

    aget-object v11, v8, v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v6

    invoke-virtual {v11, v5, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    :cond_6
    const-string v11, "name:"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    const-string v10, "crash_thread_name"

    add-int/lit8 v11, v9, 0x1

    aget-object v11, v8, v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v6

    invoke-virtual {v11, v5, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_7
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_8
    const-string v1, "process_name"

    array-length v9, v8

    add-int/lit8 v9, v9, -0x2

    aget-object v8, v8, v9

    invoke-virtual {v3, v1, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr v7, v6

    const-string v8, "Signal "

    invoke-static {v2, v7, v8}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v7

    if-gez v7, :cond_9

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_9
    invoke-virtual {v2, v7, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0xa

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/2addr v7, v6

    const-string v9, "backtrace:"

    invoke-static {v2, v7, v9}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v7

    if-gez v7, :cond_a

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_a
    add-int/2addr v7, v6

    :goto_5
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_b

    invoke-virtual {v2, v7, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "    #"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_b
    const-string v8, "build id:"

    invoke-static {v2, v7, v8}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v7

    if-lez v7, :cond_e

    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    add-int/2addr v7, v6

    :goto_6
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_d

    invoke-virtual {v2, v7, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "    /"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    const/4 v11, 0x3

    if-lt v10, v11, :cond_c

    aget-object v10, v9, v5

    const/16 v11, 0x2f

    invoke-virtual {v10, v11}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v11

    add-int/2addr v11, v6

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    array-length v11, v9

    sub-int/2addr v11, v6

    aget-object v11, v9, v11

    array-length v12, v9

    sub-int/2addr v12, v6

    aget-object v9, v9, v12

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {v11, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    const-string v12, "lib_name"

    invoke-virtual {v11, v12, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    const-string v11, "lib_uuid"

    invoke-static {v9}, Lcom/bytedance/crash/util/NativeTools;->compatibleBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_c
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_d
    const-string v0, "crash_lib_uuid"

    invoke-virtual {v3, v0, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_e
    const-string v0, "data"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->createHeaderCurrent(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v0

    :try_start_4
    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "aid"

    const/16 v4, 0x115c

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_7

    :catch_0
    nop

    :goto_7
    invoke-virtual {v3, v0}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    const-string v0, "is_native_crash"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "crash_time"

    invoke-virtual {v3, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "detected_fd_leak"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3, v0}, Lcom/bytedance/crash/entity/b;->setFilters(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getNativeCrashUploadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v6, [Lcom/bytedance/crash/util/m$b;

    new-instance v3, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v3, p0, v6}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v3, v2, v5

    const-string v3, "FDLeak"

    invoke-static {v3, v0, v1, v2}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_f
    return-void

    :catchall_3
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :catch_1
    invoke-static {p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method private static native doSetAddrs(JJ)V
.end method

.method private static native doStartDetect(Ljava/lang/String;)V
.end method

.method public static startDetect(Landroid/content/Context;)V
    .locals 10

    const-string v0, "entry FDLeakDetector.startDetect"

    const-string v1, "fld"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "fdleakdetect"

    invoke-static {p0, v2}, Lcom/bytedance/crash/jni/b;->loadLibrary(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string p0, "load fdleakdetect.so failed"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :cond_0
    const-string v2, "load fdleakdetect.so ok"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/hook/Hook;->init(Landroid/content/Context;)V

    const-string p0, "Hook.init ok"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getFDLeakDetectorPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_1

    const-string p0, "FDLeakDetector mkdir failed"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :cond_1
    const-string v2, "mkdir ok"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "FDLeakDetector mkdir failed:"

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :cond_2
    new-instance p0, Ljava/io/File;

    const-string v0, "timestamp"

    invoke-direct {p0, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance p0, Ljava/io/DataOutputStream;

    invoke-direct {p0, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {p0, v5, v6}, Ljava/io/DataOutputStream;->writeLong(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-static {v4}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_1

    :catchall_0
    move-object p0, v0

    :catchall_1
    move-object v0, v4

    goto :goto_0

    :catchall_2
    move-object p0, v0

    :goto_0
    invoke-static {v0}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    :goto_1
    invoke-static {p0}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    new-instance p0, Ljava/io/File;

    const-string v0, "tombstone.txt"

    invoke-direct {p0, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "fdLeakFile="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/nativecrash/hook/Hook;->getAddr_GOTHook_register()J

    move-result-wide v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "register="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/nativecrash/hook/Hook;->getAddr_GOTHook_refresh()J

    move-result-wide v6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "refresh="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-eqz v0, :cond_3

    cmp-long v0, v6, v8

    if-eqz v0, :cond_3

    const-string v0, "before setAddrs"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v4, v5, v6, v7}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->a(JJ)V

    const-string v0, "after setAddrs"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->doStartDetect(Ljava/lang/String;)V

    const-string p0, "after doStartDetect"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_3
    sget-object p0, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-string p0, "obtain addrs error!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    const-string p0, "exit FDLeakDetector.startDetect"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static uploadAll()V
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getFDLeakDetectorPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    invoke-static {v3}, Lcom/bytedance/crash/nativecrash/FDLeakDetector;->a(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v4

    const-string v5, "NPTH_CATCH"

    invoke-virtual {v4, v5, v3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
