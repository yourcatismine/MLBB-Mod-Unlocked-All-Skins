.class public Lcom/bytedance/crash/runtime/config/c;
.super Ljava/lang/Object;
.source "NpthConfig.java"


# static fields
.field protected static a:Lorg/json/JSONObject; = null

.field private static final b:Ljava/lang/String; = "NPTHCFG"

.field private static final c:Ljava/lang/String; = "header_"

.field private static final d:Ljava/lang/String; = "java_"

.field private static e:Ljava/io/File;

.field private static f:Lorg/json/JSONArray;

.field private static g:[Ljava/lang/String;

.field private static h:Landroid/content/Context;

.field private static i:Z

.field private static j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/bytedance/crash/runtime/config/c;->a:Lorg/json/JSONObject;

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/runtime/config/c;->i:Z

    sput-boolean v0, Lcom/bytedance/crash/runtime/config/c;->j:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/runtime/config/c;->h:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getCoreDumpDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/runtime/config/c;->e:Ljava/io/File;

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/runtime/config/c;->i:Z

    const/16 v1, 0xa

    new-array v1, v1, [Ljava/lang/String;

    sput-object v1, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    if-lez p0, :cond_1

    sput-boolean v0, Lcom/bytedance/crash/runtime/config/c;->j:Z

    :cond_1
    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a(I)V

    return-void
.end method

.method public static a()Z
    .locals 4

    const/4 v0, 0x1

    :try_start_0
    sget-boolean v1, Lcom/bytedance/crash/runtime/config/c;->i:Z

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/runtime/config/c;->h:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getCoreDumpDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/runtime/config/c;->e:Ljava/io/File;

    sput-boolean v0, Lcom/bytedance/crash/runtime/config/c;->i:Z

    const/16 v1, 0xa

    new-array v1, v1, [Ljava/lang/String;

    sput-object v1, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    :cond_0
    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->e:Ljava/io/File;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->e:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getNpthConfigDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v3, "corecheck"

    invoke-static {v1, v3}, Lcom/bytedance/crash/runtime/config/c;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/runtime/config/c;->c()Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/runtime/config/c;->d()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_5

    return v2

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return v0
.end method

.method private static a(Ljava/io/File;Ljava/lang/String;)Z
    .locals 14

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    array-length v5, p0

    if-ge v4, v5, :cond_4

    aget-object v5, p0, v4

    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_3

    const/4 v6, 0x7

    invoke-static {v6}, Lcom/bytedance/crash/runtime/b;->getCoreAndGwpAsanCheckTime(I)I

    move-result v7

    if-le v7, v6, :cond_1

    goto :goto_1

    :cond_1
    move v6, v7

    :goto_1
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-lez v11, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v7

    invoke-static {v7}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v9, v1, v7

    if-lez v9, :cond_2

    sub-long v9, v1, v7

    mul-int/lit8 v11, v6, 0x18

    mul-int/lit16 v11, v11, 0xe10

    int-to-long v11, v11

    cmp-long v13, v9, v11

    if-gez v13, :cond_2

    return v3

    :cond_2
    cmp-long v9, v1, v7

    if-lez v9, :cond_3

    sub-long v7, v1, v7

    mul-int/lit8 v6, v6, 0x18

    mul-int/lit16 v6, v6, 0xe10

    int-to-long v9, v6

    cmp-long v6, v7, v9

    if-ltz v6, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v5

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v6

    const-string v7, "NPTH_CATCH"

    invoke-virtual {v6, v7, v5}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method private static a(Lorg/json/JSONArray;Lcom/bytedance/crash/runtime/config/b;)Z
    .locals 6

    invoke-static {p0}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "err config: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v2, v4, v3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-static {v2, p1}, Lcom/bytedance/crash/runtime/config/c;->a(Lorg/json/JSONObject;Lcom/bytedance/crash/runtime/config/b;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static a(Lorg/json/JSONObject;Lcom/bytedance/crash/runtime/config/b;)Z
    .locals 5

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "header_"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/bytedance/crash/runtime/config/b;->getHeaderValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/runtime/config/c;->a(Lorg/json/JSONObject;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_1
    const-string v2, "java_"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/bytedance/crash/runtime/config/b;->getJavaInfo(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/runtime/config/c;->a(Lorg/json/JSONObject;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/Object;)Z
    .locals 3

    const-string/jumbo v0, "values"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    const-string v1, "op"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const-string v1, "in"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p0, v1, :cond_3

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method public static b()Z
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/crash/runtime/config/c;->j:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    return v2

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/config/c;->a()Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getNativeCrashFeature()Lorg/json/JSONArray;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v3, 0x6

    if-lt v1, v3, :cond_8

    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v4, 0x8

    if-ge v1, v4, :cond_8

    const/4 v1, 0x0

    :goto_0
    const-string v4, "1"

    const/4 v5, 0x2

    const-string v6, "0"

    if-ge v1, v5, :cond_4

    :try_start_1
    sget-object v5, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    sget-object v4, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    aput-object v6, v4, v1

    goto :goto_2

    :cond_3
    :goto_1
    sget-object v4, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    sget-object v5, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v5, v1, :cond_6

    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    const-string v7, "null"

    aput-object v7, v1, v5

    goto :goto_4

    :cond_5
    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    sget-object v7, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v1, v5

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_6
    sget-object v1, Lcom/bytedance/crash/runtime/config/c;->g:[Ljava/lang/String;

    if-eqz v1, :cond_7

    aput-object v4, v1, v3

    invoke-static {v1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a([Ljava/lang/String;)V

    return v2

    :cond_7
    return v0

    :cond_8
    const/4 v1, 0x0

    sput-object v1, Lcom/bytedance/crash/runtime/config/c;->f:Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_9
    return v0
.end method

.method public static c()Z
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getEnableApiLevelArray()Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_3

    const-string v2, "none"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    const-string v2, "all"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    return v3

    :cond_1
    const/4 v2, 0x1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_3

    :try_start_0
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v4, v5, :cond_2

    return v3

    :catchall_0
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public static configEnable(Ljava/lang/String;Lcom/bytedance/crash/runtime/config/b;)Z
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/config/c;->a:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-nez p1, :cond_1

    new-instance p1, Lcom/bytedance/crash/runtime/config/b;

    invoke-direct {p1}, Lcom/bytedance/crash/runtime/config/b;-><init>()V

    :cond_1
    sget-object v0, Lcom/bytedance/crash/runtime/config/c;->a:Lorg/json/JSONObject;

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    const-string v0, "disable"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/crash/runtime/config/c;->a(Lorg/json/JSONArray;Lcom/bytedance/crash/runtime/config/b;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    :cond_3
    const-string v0, "enable"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/bytedance/crash/runtime/config/c;->a(Lorg/json/JSONArray;Lcom/bytedance/crash/runtime/config/b;)Z

    move-result p0

    return p0
.end method

.method public static d()Z
    .locals 6

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getEnableDeviceBrandArray()Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_4

    const-string v2, "none"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    const-string v2, "all"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    return v3

    :cond_2
    const/4 v2, 0x1

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_4

    :try_start_0
    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_3

    return v3

    :catchall_0
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method
