.class public Lcom/bytedance/crash/gwpasan/GwpAsan;
.super Ljava/lang/Object;
.source "GwpAsan.java"


# static fields
.field public static final DEBUG:Z = true

.field public static final LOG_TAG:Ljava/lang/String; = "XASAN"

.field private static final a:I = 0x1

.field private static b:Lorg/json/JSONArray; = null

.field private static c:Ljava/lang/String; = null

.field private static d:[Ljava/lang/String; = null

.field private static e:Z = false

.field private static f:Z = false

.field private static h:Z = false

.field private static i:Z = false

.field private static j:Z = false

.field private static k:Ljava/io/File; = null

.field private static l:Landroid/content/Context; = null

.field private static final m:Ljava/lang/String; = "gwp_asan_info"

.field private static final n:Ljava/lang/String; = "gwp_asan_type"

.field private static final o:Ljava/lang/String; = "gwp_asan_app"

.field private static p:Ljava/lang/String;

.field private static q:Ljava/io/File;


# instance fields
.field private g:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZLandroid/content/Context;Ljava/io/File;Lorg/json/JSONArray;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p2, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    :cond_0
    sput-boolean p1, Lcom/bytedance/crash/gwpasan/GwpAsan;->e:Z

    sput-object p2, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    sput-object p3, Lcom/bytedance/crash/gwpasan/GwpAsan;->k:Ljava/io/File;

    sput-object p4, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    const/4 p1, 0x0

    sput-boolean p1, Lcom/bytedance/crash/gwpasan/GwpAsan;->i:Z

    sput-boolean p1, Lcom/bytedance/crash/gwpasan/GwpAsan;->j:Z

    return-void
.end method

.method static synthetic a(I[Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/gwpasan/GwpAsan;->gwpAsanNativeInit(I[Ljava/lang/String;)I

    move-result p0

    return p0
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

.method static synthetic a()Ljava/io/File;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->k:Ljava/io/File;

    return-object v0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    :cond_0
    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xb

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x20

    if-lt v1, v3, :cond_1

    invoke-virtual {v0, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/16 p0, 0x30

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/crash/gwpasan/GwpAsan;)Z
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/gwpasan/GwpAsan;->e()Z

    move-result p0

    return p0
.end method

.method private static a(Ljava/io/File;Ljava/lang/String;)Z
    .locals 8

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-object v2, p0, v1

    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    sput-object v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->q:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method static synthetic a(Z)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/gwpasan/GwpAsan;->c(Z)Z

    move-result p0

    return p0
.end method

.method private static b(Ljava/io/File;Ljava/lang/String;)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "Invalid Free"

    const-string v3, "Buffer Underflow"

    const-string v4, "Buffer Overflow"

    const-string v5, "Double Free"

    const-string v6, "Use After Free"

    const-string v7, "GWP-ASan message:"

    const-string v8, "\\s"

    const-string v9, "pid:"

    const-string v10, "XASAN"

    new-instance v11, Ljava/io/File;

    const-string v12, "tombstone.txt"

    invoke-direct {v11, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Lcom/bytedance/crash/entity/b;

    invoke-direct {v12}, Lcom/bytedance/crash/entity/b;-><init>()V

    :try_start_0
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    if-nez v11, :cond_0

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_0
    const/4 v13, 0x0

    invoke-static {v11, v13, v9}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v14

    if-gez v14, :cond_1

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_1
    const/4 v15, 0x0

    invoke-virtual {v11, v14, v15}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    :goto_0
    array-length v1, v15

    const/16 v17, 0x1

    if-ge v13, v1, :cond_5

    aget-object v1, v15, v13

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_2

    const-string v1, "pid"

    add-int/lit8 v18, v13, 0x1

    move-object/from16 v19, v9

    aget-object v9, v15, v18

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v18
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v20, v10

    add-int/lit8 v10, v18, -0x1

    move-object/from16 v18, v8

    const/4 v8, 0x0

    :try_start_1
    invoke-virtual {v9, v8, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v12, v1, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    move-object/from16 v18, v8

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    const-string v8, "tid:"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v1, "tid"

    add-int/lit8 v8, v13, 0x1

    aget-object v8, v15, v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    const/4 v10, 0x0

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v12, v1, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    const-string v8, "name:"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "crash_thread_name"

    add-int/lit8 v8, v13, 0x1

    aget-object v8, v15, v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    const/4 v10, 0x0

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v1, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    :goto_1
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v8, v18

    move-object/from16 v9, v19

    move-object/from16 v10, v20

    goto :goto_0

    :cond_5
    move-object/from16 v18, v8

    move-object/from16 v20, v10

    const-string v1, "process_name"

    array-length v8, v15

    const/4 v9, 0x2

    sub-int/2addr v8, v9

    aget-object v8, v15, v8

    invoke-virtual {v12, v1, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v14, v14, 0x1

    const-string v8, "Signal "

    invoke-static {v11, v14, v8}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v8

    if-gez v8, :cond_6

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_6
    const/4 v10, 0x0

    invoke-virtual {v11, v8, v10}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    invoke-static {v11, v8, v7}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v8

    if-gez v8, :cond_7

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_7
    const/4 v13, 0x0

    invoke-virtual {v11, v8, v13}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v13, "abort message:"

    invoke-virtual {v14, v7, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_8

    sput-object v6, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    goto :goto_2

    :cond_8
    invoke-virtual {v7, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9

    sput-object v5, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    goto :goto_2

    :cond_9
    invoke-virtual {v7, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a

    sput-object v4, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    goto :goto_2

    :cond_a
    invoke-virtual {v7, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b

    sput-object v3, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    goto :goto_2

    :cond_b
    invoke-virtual {v7, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c

    sput-object v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    goto :goto_2

    :cond_c
    const-string v2, "Unknown"

    sput-object v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    :goto_2
    const-string v2, "gwp_asan_type"

    sget-object v3, Lcom/bytedance/crash/gwpasan/GwpAsan;->c:Ljava/lang/String;

    invoke-virtual {v12, v2, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    add-int/lit8 v8, v8, 0x1

    const-string v2, "backtrace:"

    invoke-static {v11, v8, v2}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v2

    if-gez v2, :cond_d

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :cond_d
    add-int/lit8 v2, v2, 0x1

    :goto_3
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-string v4, "data"

    if-ge v2, v3, :cond_11

    const/4 v3, 0x0

    :try_start_2
    invoke-virtual {v11, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "    #"

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_f

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    const-string v3, "all"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    :cond_e
    sput-boolean v17, Lcom/bytedance/crash/gwpasan/GwpAsan;->j:Z

    goto :goto_4

    :cond_f
    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_10

    sput-boolean v17, Lcom/bytedance/crash/gwpasan/GwpAsan;->j:Z

    :cond_10
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_11
    const-string v0, "build id:"

    invoke-static {v11, v2, v0}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Lorg/json/JSONArray;ILjava/lang/String;)I

    move-result v0

    if-lez v0, :cond_15

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    add-int/lit8 v0, v0, 0x1

    :goto_5
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v11, v0, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "    /"

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v5, v18

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    const/4 v7, 0x3

    if-lt v6, v7, :cond_13

    const/4 v6, 0x0

    aget-object v7, v3, v6

    const/16 v6, 0x2f

    invoke-virtual {v7, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    array-length v7, v3

    add-int/lit8 v7, v7, -0x1

    aget-object v7, v3, v7

    array-length v8, v3

    add-int/lit8 v8, v8, -0x1

    aget-object v3, v3, v8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "lib_name"

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "lib_uuid"

    invoke-static {v3}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6

    :cond_12
    move-object/from16 v5, v18

    :cond_13
    :goto_6
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v18, v5

    goto :goto_5

    :cond_14
    const-string v0, "crash_lib_uuid"

    invoke-virtual {v12, v0, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_15
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v4, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    if-nez v0, :cond_16

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    :cond_16
    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->createHeaderCurrent(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "aid"

    const/16 v3, 0x522

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object/from16 v2, v20

    goto :goto_7

    :catch_0
    move-exception v0

    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "upload KEY_AID JSONException:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object/from16 v2, v20

    :try_start_6
    invoke-static {v2, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_7
    invoke-virtual {v12, v1}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    const-string v0, "is_native_crash"

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "crash_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gwp_asan_app"

    invoke-virtual {v12, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    sput-boolean v17, Lcom/bytedance/crash/gwpasan/GwpAsan;->i:Z

    sget-boolean v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->j:Z

    if-eqz v0, :cond_18

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getNativeCrashUploadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v3, v9, [Ljava/io/File;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    const/4 v4, 0x0

    aput-object v4, v3, v17

    invoke-static {v0, v1, v3}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;[Ljava/io/File;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_18

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "upload success:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    sget-boolean v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->i:Z

    if-eqz v0, :cond_17

    const-string v0, "true"

    goto :goto_8

    :cond_17
    const-string v0, "false"

    :goto_8
    const-string v1, "gwp_asan_info"

    invoke-virtual {v12, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/upload/a;->updateWhenCrash()V

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_18
    return-void

    :catchall_0
    move-exception v0

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object/from16 v2, v20

    :goto_9
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "upload body Throwable:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :catchall_2
    move-exception v0

    move-object/from16 v2, v20

    goto :goto_a

    :catch_1
    move-exception v0

    move-object/from16 v2, v20

    goto :goto_b

    :catchall_3
    move-exception v0

    move-object v2, v10

    :goto_a
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v1, v3, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "upload Throwable:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void

    :catch_2
    move-exception v0

    move-object v2, v10

    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "upload IOException :"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method static synthetic b()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->h:Z

    return v0
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->f:Z

    return p0
.end method

.method private static c(Z)Z
    .locals 13

    const/16 v0, 0x8

    const/4 v1, 0x0

    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->d:[Ljava/lang/String;

    sget-object v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "150"

    const-string v4, "8192"

    const/4 v5, 0x4

    const/4 v6, 0x2

    const-string v7, "XASAN"

    const/4 v8, 0x3

    const/4 v9, 0x1

    const-string v10, "0"

    if-nez v2, :cond_2

    :try_start_1
    sget-boolean v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->e:Z

    if-eqz v2, :cond_1

    if-eqz p0, :cond_0

    aput-object v10, v0, v1

    aput-object v4, v0, v9

    aput-object v3, v0, v6

    aput-object v10, v0, v8

    aput-object v10, v0, v5

    goto :goto_0

    :cond_0
    aput-object v10, v0, v1

    const-string p0, "64"

    aput-object p0, v0, v9

    const-string p0, "5000"

    aput-object p0, v0, v6

    aput-object v10, v0, v8

    const-string p0, "1"

    aput-object p0, v0, v5

    :goto_0
    const-string p0, "Start Init Param"

    invoke-static {v7, p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    return v9

    :cond_1
    const-wide/16 v11, 0x3a98

    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getGwpAsanInitParam()Lorg/json/JSONArray;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    const-string v0, "Get Config Init Param again"

    invoke-static {v7, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_5

    if-eqz p0, :cond_3

    sget-object p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->d:[Ljava/lang/String;

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v1

    sget-object p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->d:[Ljava/lang/String;

    aput-object v4, p0, v9

    aput-object v3, p0, v6

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v8

    sget-object p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->d:[Ljava/lang/String;

    aput-object v10, p0, v5

    goto :goto_2

    :cond_3
    const/4 p0, 0x0

    :goto_1
    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p0, v0, :cond_4

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->d:[Ljava/lang/String;

    sget-object v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->b:Lorg/json/JSONArray;

    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    const-string p0, "Conifig Init Param ok"

    invoke-static {v7, p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v9

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v0, v2, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return v1
.end method

.method static synthetic c()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->d:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic d()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    return-object v0
.end method

.method private e()Z
    .locals 2

    const-string v0, "XASAN"

    const-string v1, "loadLibrary..."

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->g:Z

    if-nez v0, :cond_0

    :try_start_0
    const-string v0, "npth_xasan"

    sget-object v1, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/bytedance/librarian/b;->loadLibraryForModule(Ljava/lang/String;Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->g:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->g:Z

    return v0
.end method

.method private static f()Z
    .locals 15

    const-string v0, "XAsanCheckTime lastTime:"

    const-string v1, "XAsanCheckTime Less than "

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getGwpAsanLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    const-string v5, "gwpfile"

    invoke-static {v2, v5}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_5

    :try_start_0
    sget-object v2, Lcom/bytedance/crash/gwpasan/GwpAsan;->q:Ljava/io/File;

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const/4 v2, 0x7

    invoke-static {v2}, Lcom/bytedance/crash/runtime/b;->getCoreAndGwpAsanCheckTime(I)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-le v8, v2, :cond_2

    goto :goto_0

    :cond_2
    move v2, v8

    :goto_0
    const/4 v8, 0x0

    const-string v9, " currentTime:"

    cmp-long v10, v3, v6

    if-ltz v10, :cond_3

    sub-long v10, v3, v6

    mul-int/lit8 v12, v2, 0x18

    mul-int/lit16 v12, v12, 0xe10

    int-to-long v12, v12

    cmp-long v14, v10, v12

    if-gez v14, :cond_3

    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " days lastTime:"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V

    return v8

    :cond_3
    cmp-long v1, v3, v6

    if-ltz v1, :cond_4

    sub-long v10, v3, v6

    mul-int/lit8 v2, v2, 0x18

    mul-int/lit16 v2, v2, 0xe10

    int-to-long v1, v2

    cmp-long v12, v10, v1

    if-ltz v12, :cond_4

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->q:Ljava/io/File;

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return v5

    :cond_4
    cmp-long v1, v6, v3

    if-lez v1, :cond_5

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v8

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    return v5
.end method

.method public static getNativeLibDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->p:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libnpth_dumper.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    sput-object p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->p:Ljava/lang/String;

    :cond_1
    sget-object p0, Lcom/bytedance/crash/gwpasan/GwpAsan;->p:Ljava/lang/String;

    return-object p0
.end method

.method private static native gwpAsanNativeInit(I[Ljava/lang/String;)I
.end method

.method public static uploadReport(Ljava/lang/String;)V
    .locals 6

    sget-object v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->l:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getGwpAsanLogPath(Landroid/content/Context;)Ljava/io/File;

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
    invoke-static {v3, p0}, Lcom/bytedance/crash/gwpasan/GwpAsan;->b(Ljava/io/File;Ljava/lang/String;)V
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


# virtual methods
.method public gwpAsanExecute()V
    .locals 3

    sget-boolean v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->f:Z

    const-string v1, "XASAN"

    if-eqz v0, :cond_0

    const-string v0, "execute() Already running!"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNpthConfigDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "cfgclose"

    invoke-static {v0, v2}, Lcom/bytedance/crash/gwpasan/GwpAsan;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->h:Z

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->isLocalTest()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/entity/e;->getBytestGwpAsanFlag()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/gwpasan/GwpAsan;->f()Z

    move-result v0

    if-nez v0, :cond_4

    const-string/jumbo v0, "xasan check time"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_3
    :goto_0
    const-string v0, "offline Test Mode"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/gwpasan/GwpAsan;->h:Z

    :cond_4
    new-instance v0, Lcom/bytedance/crash/gwpasan/GwpAsan$1;

    const-string v1, "XAsanTracker"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/crash/gwpasan/GwpAsan$1;-><init>(Lcom/bytedance/crash/gwpasan/GwpAsan;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/gwpasan/GwpAsan$1;->start()V

    return-void
.end method
