.class public Lcom/bytedance/crash/util/af;
.super Ljava/lang/Object;
.source "Storage.java"


# static fields
.field public static final INNER_APP_USED:Ljava/lang/String; = "inner_app_used"

.field public static final INNER_FREE:Ljava/lang/String; = "inner_free"

.field public static final INNER_FREE_REAL:Ljava/lang/String; = "inner_free_real"

.field public static final SDCARD_APP_USED:Ljava/lang/String; = "sdcard_app_used"

.field public static final SDCARD_FREE:Ljava/lang/String; = "sdcard_free"

.field private static final a:Ljava/lang/String; = "sdcard_total"

.field private static final b:Ljava/lang/String; = "inner_total"

.field private static final c:Ljava/lang/String; = "inner_total_real"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/af;->a(Ljava/io/File;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static a(J)J
    .locals 0

    return-wide p0
.end method

.method private static a(Ljava/io/File;)J
    .locals 2

    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static b(Ljava/io/File;)J
    .locals 2

    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getFreeBytes()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static getInnerFreeSizeReal()J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/af;->b(Ljava/io/File;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getStorageData(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 3

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "inner_free_real"

    invoke-static {}, Lcom/bytedance/crash/util/af;->getInnerFreeSizeReal()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/af;->a(J)J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "inner_total_real"

    invoke-static {}, Lcom/bytedance/crash/util/af;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/af;->a(J)J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method
