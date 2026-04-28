.class public Lcom/bytedance/apm/util/ae;
.super Ljava/lang/Object;
.source "SlardarProperties.java"


# static fields
.field private static final a:Ljava/lang/String; = "slardar.properties"

.field private static final b:Ljava/lang/String; = "release_build"

.field private static c:Ljava/util/Properties;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/util/ae;->a()V

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/util/ae;->c:Ljava/util/Properties;

    invoke-virtual {v1, p0}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm/util/ae;->c:Ljava/util/Properties;

    invoke-virtual {v1, p0}, Ljava/util/Properties;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method private static a()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm/util/ae;->c:Ljava/util/Properties;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    sput-object v1, Lcom/bytedance/apm/util/ae;->c:Ljava/util/Properties;

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "slardar.properties"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    sget-object v0, Lcom/bytedance/apm/util/ae;->c:Ljava/util/Properties;

    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-static {v1}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    :cond_0
    return-void
.end method

.method public static getReleaseBuild()Ljava/lang/String;
    .locals 1

    const-string v0, "release_build"

    invoke-static {v0}, Lcom/bytedance/apm/util/ae;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
