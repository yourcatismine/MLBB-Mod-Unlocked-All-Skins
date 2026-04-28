.class public Lcom/bytedance/crash/runtime/q;
.super Ljava/lang/Object;
.source "RuntimeContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/q$a;
    }
.end annotation


# static fields
.field public static final FIRST_LAUNCH_NEW:I = 0x2

.field public static final FIRST_LAUNCH_NONE:I = 0x0

.field public static final FIRST_LAUNCH_UPDATE:I = 0x1

.field private static final a:I = 0x10

.field private static final b:J = 0x240c8400L

.field private static c:Lcom/bytedance/crash/runtime/q; = null

.field private static final j:Ljava/lang/String; = ".ctx2"

.field private static final k:Ljava/lang/String; = ".ctx"

.field private static final l:Ljava/lang/String; = ".allData"

.field private static final m:I = 0x0

.field private static final n:I = 0x1

.field private static final o:I = 0x2

.field private static final p:I = 0x3


# instance fields
.field private final d:Ljava/io/File;

.field private final e:Ljava/io/File;

.field private final f:Ljava/io/File;

.field private final g:Landroid/content/Context;

.field private h:I

.field private i:Lcom/bytedance/crash/runtime/q$a;

.field private q:[Ljava/io/File;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/crash/runtime/q;->h:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/runtime/q;->q:[Ljava/io/File;

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getRuntimeContextDirectory(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->markFirstLaunch()V

    :cond_1
    iput-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    const-string v3, "did"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/bytedance/crash/runtime/q;->e:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    const-string v2, "device_uuid"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/bytedance/crash/runtime/q;->f:Ljava/io/File;

    iput-object p1, p0, Lcom/bytedance/crash/runtime/q;->g:Landroid/content/Context;

    return-void
.end method

.method private static a(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 2

    invoke-static {p0}, Lcom/bytedance/crash/entity/Header;->unavailableHeader(Lorg/json/JSONObject;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->unavailableHeader(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    const-string v0, "update_version_code"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {p0}, Lcom/bytedance/crash/entity/Header;->unavailableAid(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method private a(Ljava/io/File;JJ)Lcom/bytedance/crash/runtime/q$a;
    .locals 5

    const-string v0, ".ctx2"

    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/runtime/q$a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/q$a;->d(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v2

    cmp-long v4, p2, v2

    if-nez v4, :cond_2

    if-nez v0, :cond_1

    move-object v0, v1

    :cond_1
    invoke-static {v1}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v2

    cmp-long v4, p4, v2

    if-ltz v4, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_0

    :cond_3
    return-object v0
.end method

.method private a(Ljava/io/File;JLjava/lang/String;)Lcom/bytedance/crash/runtime/q$a;
    .locals 4

    invoke-direct {p0, p1, p4}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p4, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/runtime/q$a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v1

    cmp-long v3, p2, v1

    if-lez v3, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/crash/runtime/q$a;->a:J

    move-object p4, v0

    goto :goto_0

    :cond_0
    if-nez p4, :cond_1

    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide p1

    iput-wide p1, v0, Lcom/bytedance/crash/runtime/q$a;->a:J

    move-object p4, v0

    :cond_1
    return-object p4
.end method

.method private a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/crash/runtime/q$a;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/bytedance/crash/runtime/q$2;

    invoke-direct {v0, p0, p2}, Lcom/bytedance/crash/runtime/q$2;-><init>(Lcom/bytedance/crash/runtime/q;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "foundRuntimeContextFiles "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v5, p1, v3

    :try_start_0
    new-instance v6, Lcom/bytedance/crash/runtime/q$a;

    invoke-direct {v6, v5, v2}, Lcom/bytedance/crash/runtime/q$a;-><init>(Ljava/io/File;Lcom/bytedance/crash/runtime/q$1;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, p0, Lcom/bytedance/crash/runtime/q;->i:Lcom/bytedance/crash/runtime/q$a;

    if-nez v5, :cond_2

    const-string v5, ".ctx2"

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v6}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v7

    invoke-static {v4}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v5, v7, v9

    if-ltz v5, :cond_2

    :goto_1
    move-object v4, v6

    goto :goto_2

    :catchall_0
    move-exception v5

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v6

    const-string v7, "NPTH_CATCH"

    invoke-virtual {v6, v7, v5}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/bytedance/crash/runtime/q;->i:Lcom/bytedance/crash/runtime/q$a;

    if-nez p1, :cond_4

    if-eqz v4, :cond_4

    iput-object v4, p0, Lcom/bytedance/crash/runtime/q;->i:Lcom/bytedance/crash/runtime/q$a;

    :cond_4
    new-instance p1, Lcom/bytedance/crash/runtime/q$3;

    invoke-direct {p1, p0}, Lcom/bytedance/crash/runtime/q$3;-><init>(Lcom/bytedance/crash/runtime/q;)V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private a(JJLorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 5

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".ctx2"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ".allData"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x0

    :try_start_0
    invoke-static {v0, p5, p1}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V

    invoke-static {v1, p6, p1}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONArray;Z)V

    new-instance p1, Lcom/bytedance/crash/runtime/q$a;

    const/4 p2, 0x0

    invoke-direct {p1, v0, p2}, Lcom/bytedance/crash/runtime/q$a;-><init>(Ljava/io/File;Lcom/bytedance/crash/runtime/q$1;)V

    iput-object p1, p0, Lcom/bytedance/crash/runtime/q;->i:Lcom/bytedance/crash/runtime/q$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p2

    const-string p3, "NPTH_CATCH"

    invoke-virtual {p2, p3, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private a(Ljava/io/File;J)V
    .locals 0

    :try_start_0
    const-string p2, ""

    invoke-direct {p0, p1, p2}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/16 p3, 0x10

    if-gt p2, p3, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/lit8 p3, p3, -0x8

    if-ge p2, p3, :cond_1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/crash/runtime/q$a;

    invoke-static {p3}, Lcom/bytedance/crash/runtime/q$a;->e(Lcom/bytedance/crash/runtime/q$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p2

    const-string p3, "NPTH_CATCH"

    invoke-virtual {p2, p3, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method private a(Ljava/io/File;)[Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->q:[Ljava/io/File;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/runtime/q$1;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/runtime/q$1;-><init>(Lcom/bytedance/crash/runtime/q;)V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/q;->q:[Ljava/io/File;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/io/File;

    iput-object p1, p0, Lcom/bytedance/crash/runtime/q;->q:[Ljava/io/File;

    :cond_0
    iget-object p1, p0, Lcom/bytedance/crash/runtime/q;->q:[Ljava/io/File;

    return-object p1
.end method

.method private b()Lcom/bytedance/crash/runtime/q$a;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->i:Lcom/bytedance/crash/runtime/q$a;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    const-string v1, ".ctx2"

    invoke-direct {p0, v0, v1}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->i:Lcom/bytedance/crash/runtime/q$a;

    return-object v0
.end method

.method private b(Ljava/io/File;J)Lcom/bytedance/crash/runtime/q$a;
    .locals 4

    const-string v0, ".allData"

    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/runtime/q$a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->d(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v1

    cmp-long v3, p2, v1

    if-ltz v3, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->f(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v1

    cmp-long v3, p2, v1

    if-gtz v3, :cond_0

    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private c(Ljava/io/File;J)Lcom/bytedance/crash/runtime/q$a;
    .locals 1

    const-string v0, ".ctx2"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;JLjava/lang/String;)Lcom/bytedance/crash/runtime/q$a;

    move-result-object p1

    return-object p1
.end method

.method private d(Ljava/io/File;J)Lcom/bytedance/crash/runtime/q$a;
    .locals 1

    const-string v0, ".allData"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;JLjava/lang/String;)Lcom/bytedance/crash/runtime/q$a;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance()Lcom/bytedance/crash/runtime/q;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/q;->c:Lcom/bytedance/crash/runtime/q;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/runtime/q;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/crash/runtime/q;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/bytedance/crash/runtime/q;->c:Lcom/bytedance/crash/runtime/q;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/runtime/q;->c:Lcom/bytedance/crash/runtime/q;

    return-object v0
.end method


# virtual methods
.method a()Ljava/lang/String;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->e:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const-string v0, "0"

    return-object v0
.end method

.method a(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->e:Ljava/io/File;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public checkIsUpdate(Ljava/lang/String;)I
    .locals 13

    iget v0, p0, Lcom/bytedance/crash/runtime/q;->h:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;)[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x2

    if-eqz v0, :cond_6

    array-length v2, v0

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, -0x1

    move-object v8, v4

    const/4 v7, 0x0

    :goto_0
    const/4 v9, 0x1

    if-ge v7, v2, :cond_3

    aget-object v10, v0, v7

    :try_start_0
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "-|\\."

    invoke-virtual {v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    aget-object v9, v11, v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v9, v11, v5

    if-lez v9, :cond_2

    move-object v8, v10

    move-wide v5, v11

    goto :goto_1

    :catchall_0
    nop

    if-nez v8, :cond_2

    move-object v8, v10

    :cond_2
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    if-nez v8, :cond_4

    iput v1, p0, Lcom/bytedance/crash/runtime/q;->h:I

    return v1

    :cond_4
    :try_start_1
    new-instance v0, Lcom/bytedance/crash/runtime/q$a;

    invoke-direct {v0, v8, v4}, Lcom/bytedance/crash/runtime/q$a;-><init>(Ljava/io/File;Lcom/bytedance/crash/runtime/q$1;)V

    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->b(Lcom/bytedance/crash/runtime/q$a;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    iput v9, p0, Lcom/bytedance/crash/runtime/q;->h:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return v9

    :catchall_1
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_5
    iput v3, p0, Lcom/bytedance/crash/runtime/q;->h:I

    return v3

    :cond_6
    :goto_2
    iput v1, p0, Lcom/bytedance/crash/runtime/q;->h:I

    return v1
.end method

.method public checkIsUpdateStartUp()V
    .locals 2

    iget v0, p0, Lcom/bytedance/crash/runtime/q;->h:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    invoke-direct {p0, v0}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v0, v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x2

    iput v0, p0, Lcom/bytedance/crash/runtime/q;->h:I

    :cond_2
    return-void
.end method

.method public getDeviceUuid(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->f:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p1
.end method

.method public read(Ljava/lang/String;JJ)Lorg/json/JSONObject;
    .locals 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->g:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string p1, "main"

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->g:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/bytedance/crash/util/u;->getRuntimeContextDirectory(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;JJ)Lcom/bytedance/crash/runtime/q$a;

    move-result-object p2

    if-nez p2, :cond_2

    invoke-direct {p0, p1, p4, p5}, Lcom/bytedance/crash/runtime/q;->c(Ljava/io/File;J)Lcom/bytedance/crash/runtime/q$a;

    move-result-object p2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    const/4 p3, 0x0

    if-eqz p2, :cond_4

    :try_start_0
    invoke-static {p2}, Lcom/bytedance/crash/runtime/q$a;->a(Lcom/bytedance/crash/runtime/q$a;)Ljava/io/File;

    move-result-object p4

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    new-instance p5, Lorg/json/JSONObject;

    invoke-direct {p5, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p3, p5

    goto :goto_1

    :catchall_0
    nop

    :goto_1
    iget-wide p4, p2, Lcom/bytedance/crash/runtime/q$a;->a:J

    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-eqz v2, :cond_3

    const-string/jumbo p4, "version_get_time"

    iget-wide v0, p2, Lcom/bytedance/crash/runtime/q$a;->a:J

    const-string p2, "header"

    invoke-static {p3, p2, p4, v0, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)V

    :cond_3
    if-eqz p1, :cond_4

    if-eqz p3, :cond_4

    const-string p1, "filters"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_4
    return-object p3
.end method

.method public readAllData(J)Lorg/json/JSONArray;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    invoke-direct {p0, v0, p1, p2}, Lcom/bytedance/crash/runtime/q;->b(Ljava/io/File;J)Lcom/bytedance/crash/runtime/q$a;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    invoke-direct {p0, v0, p1, p2}, Lcom/bytedance/crash/runtime/q;->d(Ljava/io/File;J)Lcom/bytedance/crash/runtime/q$a;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {v0}, Lcom/bytedance/crash/runtime/q$a;->a(Lcom/bytedance/crash/runtime/q$a;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public setDeviceUuid(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->f:Ljava/io/File;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public update(Ljava/util/Map;Lorg/json/JSONArray;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lorg/json/JSONArray;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/util/ac;->getAllValues()Ljava/util/Map;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/q;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/crash/entity/Header;->createHeader(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bytedance/crash/entity/Header;->expandHeader(Ljava/util/Map;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->unavailableHeader(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    new-instance v1, Lcom/bytedance/crash/entity/b;

    invoke-direct {v1}, Lcom/bytedance/crash/entity/b;-><init>()V

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/entity/b;->setHeader(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getCommonParams()Lcom/bytedance/crash/ICommonParams;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/entity/b;->setPluginInfo(Lcom/bytedance/crash/ICommonParams;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/AppDataCenter;->getTagMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/entity/b;->setFilters(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getMiniAppId()I

    move-result v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getMiniAppVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/crash/entity/b;->setMiniAppInfo(ILjava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/q;->b()Lcom/bytedance/crash/runtime/q$a;

    move-result-object v9

    if-nez v9, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    move-object v0, p0

    move-wide v1, v2

    move-wide v3, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/crash/runtime/q;->a(JJLorg/json/JSONObject;Lorg/json/JSONArray;)V

    return-void

    :cond_2
    invoke-static {v9}, Lcom/bytedance/crash/runtime/q$a;->c(Lcom/bytedance/crash/runtime/q$a;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/bytedance/crash/runtime/q;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result v0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_5

    const/4 v4, 0x2

    if-eq v0, v4, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {v9, v7, v8}, Lcom/bytedance/crash/runtime/q$a;->a(Lcom/bytedance/crash/runtime/q$a;J)V

    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    move-object v0, p0

    move-wide v1, v2

    move-wide v3, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/crash/runtime/q;->a(JJLorg/json/JSONObject;Lorg/json/JSONArray;)V

    goto :goto_0

    :cond_5
    invoke-static {v9}, Lcom/bytedance/crash/runtime/q$a;->d(Lcom/bytedance/crash/runtime/q$a;)J

    move-result-wide v2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v5

    move-object v0, p0

    move-wide v1, v2

    move-wide v3, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/crash/runtime/q;->a(JJLorg/json/JSONObject;Lorg/json/JSONArray;)V

    invoke-static {v9}, Lcom/bytedance/crash/runtime/q$a;->a(Lcom/bytedance/crash/runtime/q$a;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :goto_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/q;->d:Ljava/io/File;

    invoke-direct {p0, v0, v7, v8}, Lcom/bytedance/crash/runtime/q;->a(Ljava/io/File;J)V

    return-void
.end method
