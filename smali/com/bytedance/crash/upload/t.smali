.class public Lcom/bytedance/crash/upload/t;
.super Ljava/lang/Object;
.source "NetworkDisasterManager.java"


# static fields
.field private static A:Lcom/bytedance/crash/upload/t; = null

.field static final a:Ljava/lang/String; = "message"

.field static final b:Ljava/lang/String; = "redirect"

.field static final c:Ljava/lang/String; = "delay"

.field static final d:Ljava/lang/String; = "Alog_quota"

.field static final e:Ljava/lang/String; = "quota_status"

.field static final f:Ljava/lang/String; = "drop all data"

.field static final g:Ljava/lang/String; = "drop data"

.field static final h:Ljava/lang/String; = "long escape"

.field static final i:Ljava/lang/String; = "ignore data"

.field static final j:Ljava/lang/String; = "success"

.field static final k:I = 0x0

.field static final l:I = 0x1

.field static final m:I = 0x2

.field static final n:I = 0x3

.field static final o:I = 0x4

.field static final p:I = 0x5

.field static final q:I = 0x6

.field static final r:I = -0x1

.field static final s:I = -0x2

.field static final t:J = 0x1b7740L


# instance fields
.field private final u:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/upload/s;",
            ">;"
        }
    .end annotation
.end field

.field private final v:Ljava/io/File;

.field private w:Z

.field private volatile x:Z

.field private y:Landroid/os/FileObserver;

.field private z:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Disaster:init"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/constants/a;->c:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/crash/upload/t;->w:Z

    iput-boolean v1, p0, Lcom/bytedance/crash/upload/t;->x:Z

    :try_start_0
    new-instance v1, Lcom/bytedance/crash/upload/t$1;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x408

    invoke-direct {v1, p0, v0, v2}, Lcom/bytedance/crash/upload/t$1;-><init>(Lcom/bytedance/crash/upload/t;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/bytedance/crash/upload/t;->y:Landroid/os/FileObserver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->CONFIG_DIR:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "disasterLock"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/t;->z:Ljava/io/File;

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/crash/upload/p;)I
    .locals 19

    move-object/from16 v7, p0

    move-object/from16 v2, p2

    const-string v0, "Disaster:updateNetworkStateInner keyId:"

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v8, -0x1

    if-nez v1, :cond_13

    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    if-nez p3, :cond_0

    goto/16 :goto_8

    :cond_0
    :try_start_0
    invoke-static/range {p1 .. p2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_7

    :cond_1
    new-instance v1, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/ConfigManager;->getApmConfigUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v10, 0x0

    if-eqz v1, :cond_2

    return v10

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " rsp:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Lcom/bytedance/crash/upload/p;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    invoke-direct {v7, v9}, Lcom/bytedance/crash/upload/t;->c(Ljava/lang/String;)I

    move-result v0

    const/4 v6, 0x0

    invoke-virtual/range {p3 .. p3}, Lcom/bytedance/crash/upload/p;->b()I

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lcom/bytedance/crash/upload/p;->getServerJson()Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedance/crash/runtime/ConfigManager;->getQuotaStateUrl()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v5, 0xc8

    const/4 v11, 0x1

    const/4 v12, 0x3

    const/4 v13, -0x2

    if-ne v1, v5, :cond_d

    const-string v14, "DST_NET_ERROR"

    if-nez v3, :cond_3

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    :try_start_1
    invoke-direct/range {v0 .. v6}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;IJI)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " json is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v10

    :cond_3
    const-string v1, "message"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "redirect"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v15, "delay"

    invoke-virtual {v3, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v15

    const-string v6, "Alog_quota"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "quota_status"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v4, :cond_4

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_4

    move-object v1, v3

    :cond_4
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v10, "long escape"

    if-nez v3, :cond_a

    :try_start_2
    const-string v3, "success"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v1, 0x3

    goto :goto_2

    :cond_6
    const-string v3, "ignore data"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    :goto_0
    const/4 v1, -0x2

    goto :goto_2

    :cond_7
    const-string v3, "drop data"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v1, 0x4

    goto :goto_2

    :cond_8
    const-string v3, "drop all data"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const/4 v1, 0x5

    goto :goto_2

    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_a
    :goto_1
    const/4 v1, 0x0

    :goto_2
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    const/4 v10, 0x3

    goto :goto_3

    :cond_b
    const/4 v10, 0x0

    :goto_3
    const/16 v18, 0x1

    goto :goto_4

    :cond_c
    const/4 v10, 0x0

    const/16 v18, 0x0

    :goto_4
    move v12, v1

    move/from16 v17, v10

    move/from16 v10, v18

    goto :goto_6

    :cond_d
    const/16 v3, 0x1f4

    const-wide/16 v5, 0x0

    if-gt v3, v1, :cond_e

    const/16 v3, 0x258

    if-gt v1, v3, :cond_e

    move-wide v15, v5

    const/4 v10, 0x0

    goto :goto_5

    :cond_e
    move-wide v15, v5

    const/4 v10, 0x0

    const/4 v12, -0x2

    :goto_5
    const/16 v17, 0x0

    :goto_6
    if-ne v12, v13, :cond_10

    if-eqz v4, :cond_f

    const-string v1, "Disaster:quota path error!!!"

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    iput-boolean v11, v7, Lcom/bytedance/crash/upload/t;->w:Z

    :cond_f
    return v0

    :cond_10
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v3, v12

    move-wide v4, v15

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;IJI)V

    if-eqz v10, :cond_11

    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getAlogUploadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, v17

    move-wide v4, v15

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;IJI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_11
    return v12

    :catchall_0
    :cond_12
    :goto_7
    return v8

    :cond_13
    :goto_8
    const-string v0, "Disaster:updateNetworkStateInner param is invalid"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    return v8
.end method

.method public static a(Ljava/net/URL;Lcom/bytedance/crash/upload/p;)I
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/upload/t;->c()Lcom/bytedance/crash/upload/t;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    const/4 v1, -0x1

    if-eqz p0, :cond_4

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Disaster:updateNetworkState url="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    :try_start_0
    const-string v2, "aid"

    invoke-static {p0, v2}, Lcom/bytedance/crash/upload/t;->a(Ljava/net/URL;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v1

    :cond_3
    invoke-direct {v0, v2, p0, p1}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/crash/upload/p;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v1

    :cond_4
    :goto_0
    const-string p0, "Disaster:updateNetworkState param is invalid"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    return v1
.end method

.method private a(Lcom/bytedance/crash/upload/s;)J
    .locals 4

    const-wide/16 v0, 0x0

    if-nez p1, :cond_0

    return-wide v0

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/crash/upload/s;->c()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/s;->e()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const/4 v3, 0x3

    if-eq v2, v3, :cond_2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_3

    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/crash/upload/s;->b()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/t;->b(I)J

    move-result-wide v0

    :cond_3
    :goto_0
    return-wide v0
.end method

.method public static a(Ljava/lang/String;Ljava/net/URL;)J
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/t;->c()Lcom/bytedance/crash/upload/t;

    move-result-object v0

    if-nez v0, :cond_0

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_0
    invoke-direct {v0, p0, p1}, Lcom/bytedance/crash/upload/t;->b(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static a(Ljava/net/URL;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "UTF-8"

    const-string v1, "="

    const-string v2, "&"

    const-string v3, ""

    :try_start_0
    invoke-virtual {p0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_1

    aget-object v6, p0, v5

    invoke-virtual {v6, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    array-length v7, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v8, 0x2

    if-lt v7, v8, :cond_0

    :try_start_1
    aget-object v7, v6, v4

    invoke-static {v7, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x1

    aget-object v6, v6, v7

    invoke-static {v6, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getQueryParams value = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v6

    :try_start_2
    invoke-static {v6}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return-object v3
.end method

.method public static a()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/upload/t;->c()Lcom/bytedance/crash/upload/t;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {v0}, Lcom/bytedance/crash/upload/t;->h()V

    invoke-direct {v0}, Lcom/bytedance/crash/upload/t;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {v0}, Lcom/bytedance/crash/upload/t;->i()V

    invoke-direct {v0}, Lcom/bytedance/crash/upload/t;->b()V

    invoke-direct {v0}, Lcom/bytedance/crash/upload/t;->k()V

    :cond_0
    invoke-direct {v0}, Lcom/bytedance/crash/upload/t;->d()V

    :cond_1
    return-void
.end method

.method private a(I)V
    .locals 1

    if-lez p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/util/NativeTools;->unlockFile(I)I

    :cond_0
    return-void
.end method

.method private a(J)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/s;

    invoke-virtual {v1, p1, p2}, Lcom/bytedance/crash/upload/s;->b(J)V

    goto :goto_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public static a(Lcom/bytedance/crash/CrashType;I)V
    .locals 2

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "crashType"

    invoke-virtual {p0}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "dropType"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p0, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "drop_crash"

    const/4 p1, 0x0

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/runtime/m;->reportEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 5

    const-string v0, "disaster: clearCacheLog"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x1

    add-int/2addr v1, v2

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->n()I

    move-result v3

    if-lez v3, :cond_1

    const-string v2, "disaster: got flock"

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->a(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/bytedance/crash/upload/t;->a(I)V

    goto :goto_0

    :cond_1
    const-string v3, "disaster: did not got flock, sleep 500ms and retry"

    invoke-static {v3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-wide/16 v3, 0x32

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    const/16 v2, 0xa

    if-lt v1, v2, :cond_0

    :cond_2
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;IJI)V
    .locals 3

    invoke-static {p1, p2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    monitor-enter p0

    const/4 v1, 0x1

    if-nez p3, :cond_1

    :try_start_0
    iget-object p3, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {p3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/t;->b(Ljava/lang/String;)V

    const/4 p3, -0x1

    invoke-static {p1, p2, v1, p3}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;ZI)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/upload/s;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    invoke-static {p1, p2, v2, p3}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;ZI)V

    new-instance v2, Lcom/bytedance/crash/upload/s;

    invoke-direct {v2, p1, p2}, Lcom/bytedance/crash/upload/s;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v2, p3}, Lcom/bytedance/crash/upload/s;->a(I)V

    invoke-virtual {v2, p6}, Lcom/bytedance/crash/upload/s;->b(I)V

    if-ne p3, v1, :cond_3

    invoke-virtual {v2, p4, p5}, Lcom/bytedance/crash/upload/s;->a(J)V

    :cond_3
    const/4 p1, 0x5

    if-ne p3, p1, :cond_4

    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;)V

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    invoke-virtual {v2, p3, p4}, Lcom/bytedance/crash/upload/s;->b(J)V

    iget-object p1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->j()V

    const-string p1, "DST_STRATEGY"

    invoke-virtual {v2}, Lcom/bytedance/crash/upload/s;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance p1, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getNativeUploadUrl()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->i()V
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_5
    :goto_0
    :try_start_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 5

    const-string v0, "disaster:reportEvent aid="

    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "2010"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/util/b;->getCurProcessName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "path"

    invoke-static {v3, v4, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "state"

    if-eqz p2, :cond_1

    :try_start_1
    const-string v4, "exit"

    invoke-static {v3, v1, v4}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    const-string v4, "enter"

    invoke-static {v3, v1, v4}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    const-string v1, "strategy"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "pname"

    invoke-static {v3, v1, v2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " path="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " isRestore"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " strategy="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-string p0, "net_disaster"

    const/4 p1, 0x0

    invoke-static {p0, v3, p1}, Lcom/bytedance/crash/runtime/m;->reportEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method private a(Lorg/json/JSONArray;)V
    .locals 6

    const-string v0, "disaster: writeToFile"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x1

    add-int/2addr v1, v2

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->n()I

    move-result v3

    if-lez v3, :cond_4

    const-string v4, "disaster:write got flock"

    invoke-static {v4}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    iput-boolean v2, p0, Lcom/bytedance/crash/upload/t;->x:Z

    if-nez p1, :cond_1

    iget-object v4, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-static {v4}, Lcom/bytedance/crash/util/m;->b(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-static {v4, p1, v0}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONArray;Z)V

    :goto_0
    invoke-direct {p0, v3}, Lcom/bytedance/crash/upload/t;->a(I)V

    const-string v3, "disaster:write unlock flock"

    invoke-static {v3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v3, 0x0

    :cond_2
    iget-boolean v4, p0, Lcom/bytedance/crash/upload/t;->x:Z

    if-eqz v4, :cond_3

    const-string v4, "disaster:waiting 20ms"

    invoke-static {v4}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-wide/16 v4, 0x14

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const-string v2, "disaster: breakout"

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_5

    const/16 v4, 0x32

    if-lt v3, v4, :cond_2

    goto :goto_2

    :cond_4
    const-string v3, "disaster:write did not got flock, sleep 50ms and retry"

    invoke-static {v3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-wide/16 v3, 0x32

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    nop

    :cond_5
    :goto_2
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_6

    const/16 v2, 0x14

    if-lt v1, v2, :cond_0

    :cond_6
    iput-boolean v0, p0, Lcom/bytedance/crash/upload/t;->x:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/t;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/crash/upload/t;->x:Z

    return p0
.end method

.method static synthetic a(Lcom/bytedance/crash/upload/t;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/t;->x:Z

    return p1
.end method

.method public static a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/t;->c()Lcom/bytedance/crash/upload/t;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-direct {v0, p0, p1}, Lcom/bytedance/crash/upload/t;->b(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z

    move-result p0

    return p0
.end method

.method private b(I)J
    .locals 2

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    const/4 v0, 0x6

    if-gt p1, v0, :cond_1

    mul-int/lit8 p1, p1, 0x5

    mul-int/lit8 p1, p1, 0x3c

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v0, p1

    goto :goto_0

    :cond_1
    const-wide/32 v0, 0x1b7740

    :goto_0
    return-wide v0
.end method

.method private b(Lcom/bytedance/crash/upload/s;)J
    .locals 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/s;->f()J

    move-result-wide v2

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/t;->a(Lcom/bytedance/crash/upload/s;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-nez p1, :cond_0

    return-wide v6

    :cond_0
    cmp-long p1, v0, v2

    if-gez p1, :cond_1

    invoke-direct {p0, v0, v1}, Lcom/bytedance/crash/upload/t;->a(J)V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->j()V

    move-wide v2, v0

    :cond_1
    sub-long/2addr v0, v2

    cmp-long p1, v0, v4

    if-gez p1, :cond_2

    sub-long v6, v4, v0

    :cond_2
    return-wide v6
.end method

.method private b(Ljava/lang/String;Ljava/net/URL;)J
    .locals 6

    const-string v0, ""

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->e()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_5

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Disaster:checkPermission url="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p1, "aid"

    invoke-static {p2, p1}, Lcom/bytedance/crash/upload/t;->a(Ljava/net/URL;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p1, "Disaster:checkPermission aid==null"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_2
    invoke-virtual {p2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object p2, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/crash/upload/s;

    if-nez p2, :cond_3

    const-string p2, "Disaster:checkPermission normal"

    invoke-static {p2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    monitor-exit p1

    return-wide v2

    :cond_3
    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/t;->b(Lcom/bytedance/crash/upload/s;)J

    move-result-wide v4

    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    move-wide v4, v2

    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Disaster:checkPermission return timeout="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    cmp-long p1, v4, v2

    if-eqz p1, :cond_4

    const-string p1, "DST_CHECK_PERMISSION"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-wide v4

    :cond_5
    :goto_1
    return-wide v2
.end method

.method private b()V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Disaster:disable network disaster!!!"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->m()V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->i()V

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/bytedance/crash/upload/t;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->f()V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->j()V

    const-string v0, "DST_RESTORE"

    invoke-static {v0, p1}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    :try_start_1
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Disaster:syncNetworkStateByNet path="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/bytedance/crash/upload/t;->c(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Disaster:syncNetworkStateByNet rsp="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/crash/upload/p;)I

    iget-boolean p1, p0, Lcom/bytedance/crash/upload/t;->w:Z

    if-nez p1, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->errorCode()I

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/crash/upload/t;->w:Z

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->m()V

    const-string p1, "DST_QUOTA_PATH_ERROR"

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "disaster:syncNetworkStateByNet, quota path error"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    const-string p1, "Disaster:syncNetworkStateByNet aid or path is null"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->e()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object p1

    :cond_1
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    if-eq p2, v0, :cond_8

    sget-object v0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    if-eq p2, v0, :cond_8

    sget-object v0, Lcom/bytedance/crash/CrashType;->DART:Lcom/bytedance/crash/CrashType;

    if-eq p2, v0, :cond_8

    sget-object v0, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_2

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    if-eq p2, v0, :cond_7

    sget-object v0, Lcom/bytedance/crash/CrashType;->CUSTOM_NATIVE:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_3

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_4

    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getNativeUploadUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    sget-object v0, Lcom/bytedance/crash/CrashType;->CUSTOM_JAVA:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_5

    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getExceptionUploadUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    sget-object v0, Lcom/bytedance/crash/CrashType;->EVENT:Lcom/bytedance/crash/CrashType;

    if-ne p2, v0, :cond_6

    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->a()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_6
    const-string v0, ""

    goto :goto_2

    :cond_7
    :goto_0
    :try_start_1
    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getLaunchUploadUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_8
    :goto_1
    new-instance v0, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-static {p1, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/t;->c(Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x4

    if-eq p1, v0, :cond_9

    const/4 v0, 0x5

    if-ne p1, v0, :cond_a

    :cond_9
    const/4 v1, 0x1

    goto :goto_3

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_a
    :goto_3
    if-eqz v1, :cond_b

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "DST_DROP_DATA"

    invoke-static {p2, p1}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_4
    return v1
.end method

.method private c(Ljava/lang/String;)I
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/crash/upload/s;

    if-nez p1, :cond_1

    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/crash/upload/s;->c()I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private c(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getQuotaStateUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/entity/Header;->createHeaderCurrent(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "aid"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "os"

    const-string v2, "Android"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "path"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/crash/upload/g;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    new-instance p1, Lcom/bytedance/crash/upload/p;

    const/16 p2, 0xcf

    invoke-direct {p1, p2}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p1
.end method

.method private static c()Lcom/bytedance/crash/upload/t;
    .locals 2

    const-class v0, Lcom/bytedance/crash/upload/t;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/upload/t;->A:Lcom/bytedance/crash/upload/t;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/upload/t;

    invoke-direct {v1}, Lcom/bytedance/crash/upload/t;-><init>()V

    sput-object v1, Lcom/bytedance/crash/upload/t;->A:Lcom/bytedance/crash/upload/t;

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/bytedance/crash/upload/t;->A:Lcom/bytedance/crash/upload/t;

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static synthetic c(Lcom/bytedance/crash/upload/t;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->l()V

    return-void
.end method

.method private d()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->y:Landroid/os/FileObserver;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/FileObserver;->startWatching()V

    :cond_1
    return-void
.end method

.method private e()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private f()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->h()V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->i()V

    return-void
.end method

.method private g()Ljava/lang/String;
    .locals 6

    const-string v0, "disaster: readFromFile"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    const/4 v3, 0x1

    add-int/2addr v2, v3

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->n()I

    move-result v4

    if-lez v4, :cond_1

    const-string v3, "disaster: read got flock"

    invoke-static {v3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v4}, Lcom/bytedance/crash/upload/t;->a(I)V

    const-string v3, "disaster: read unlock flock"

    invoke-static {v3}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string v4, "disaster:read did not got flock, sleep 500ms and retry"

    invoke-static {v4}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-wide/16 v4, 0x32

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :goto_0
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_2

    const/16 v3, 0xa

    if-lt v2, v3, :cond_0

    :cond_2
    return-object v0
.end method

.method private h()V
    .locals 6

    const-string v0, "Disaster:syncNetworkStateFromFile mJsonArray="

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->v:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->g()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Lcom/bytedance/crash/upload/s;

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/bytedance/crash/upload/s;-><init>(Lorg/json/JSONObject;)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v5, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/bytedance/crash/upload/t;->a(Lorg/json/JSONArray;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_2
    return-void

    :catchall_3
    move-exception v0

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method private i()V
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/net/URL;

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getNativeUploadUrl()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/t;->c(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_2

    const/4 v3, 0x1

    :cond_2
    invoke-static {v3}, Lcom/bytedance/crash/nativecrash/NativeImpl;->b(I)V

    if-eqz v1, :cond_3

    const-string v2, "DST_SYNC_NATIVE_DROP"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private j()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    :try_start_1
    iget-object v3, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/crash/upload/s;

    invoke-virtual {v4}, Lcom/bytedance/crash/upload/s;->a()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-gtz v3, :cond_2

    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/upload/t;->a(Lorg/json/JSONArray;)V

    const-string v1, "Disaster:syncNetworkStateToFile delete strategy file"

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-direct {p0, v1}, Lcom/bytedance/crash/upload/t;->a(Lorg/json/JSONArray;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Disaster:syncNetworkStateToFile mJsonArray="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_2
    iget-object v3, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    invoke-direct {p0, v2}, Lcom/bytedance/crash/upload/t;->a(Lorg/json/JSONArray;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method private k()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "disaster:not main process"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_0
    new-instance v0, Lcom/bytedance/crash/upload/t$2;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/upload/t$2;-><init>(Lcom/bytedance/crash/upload/t;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private l()V
    .locals 9

    const-string v0, "disaster:checkNetworkRestore"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-gtz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v2, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/crash/upload/s;

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    invoke-direct {p0, v3}, Lcom/bytedance/crash/upload/t;->b(Lcom/bytedance/crash/upload/s;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-gtz v8, :cond_1

    invoke-virtual {v3}, Lcom/bytedance/crash/upload/s;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/bytedance/crash/upload/s;->h()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v3, v2}, Lcom/bytedance/crash/upload/t;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v0, "DST_CHECK_RESTORE"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :goto_2
    return-void
.end method

.method private m()V
    .locals 2

    :try_start_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->u:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-direct {p0}, Lcom/bytedance/crash/upload/t;->j()V

    const-string v0, "DST_RESTORE"

    const-string v1, "All"

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/u;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_0
    return-void
.end method

.method private n()I
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->z:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/t;->z:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    return v1

    :cond_0
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/crash/upload/t;->z:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/util/NativeTools;->lockFile(Ljava/lang/String;)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return v1
.end method
