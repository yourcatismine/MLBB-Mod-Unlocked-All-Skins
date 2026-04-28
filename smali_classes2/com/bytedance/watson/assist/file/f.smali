.class public Lcom/bytedance/watson/assist/file/f;
.super Lcom/bytedance/watson/assist/file/a;
.source "SystemTimeInStateFile.java"


# static fields
.field private static final b:Ljava/lang/String; = "/sys/devices/system/cpu/cpu"

.field private static final c:Ljava/lang/String; = "/cpufreq/stats/time_in_state"

.field private static final d:I = 0x0

.field private static final e:I = 0x1


# instance fields
.field private f:I

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/bytedance/watson/assist/file/a;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuCoreNum()I

    move-result v0

    iput v0, p0, Lcom/bytedance/watson/assist/file/f;->f:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/watson/assist/file/f;->g:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/watson/assist/file/a;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuCoreNum()I

    move-result p1

    iput p1, p0, Lcom/bytedance/watson/assist/file/f;->f:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/watson/assist/file/f;->g:Ljava/util/List;

    return-void
.end method

.method private a(Ljava/util/List;)Lcom/bytedance/watson/assist/file/b;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Lcom/bytedance/watson/assist/file/b;"
        }
    .end annotation

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Lcom/bytedance/watson/assist/core/cpu/b;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/core/cpu/b;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-direct {p0, v1}, Lcom/bytedance/watson/assist/file/f;->b(Ljava/io/File;)Ljava/util/LinkedHashMap;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lcom/bytedance/watson/assist/core/cpu/b;->putFreqTimeMap(Ljava/util/LinkedHashMap;)V

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private b(Ljava/io/File;)Ljava/util/LinkedHashMap;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->openFile(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x1

    if-gt v2, v3, :cond_2

    goto :goto_1

    :cond_2
    if-nez v0, :cond_3

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v0, v2

    :cond_3
    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aget-object v1, v1, v3

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0xa

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_4
    :goto_1
    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object v0

    :catch_0
    move-exception v1

    :try_start_1
    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/watson/assist/utils/b;->e(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object v0

    :catchall_0
    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    return-object v0
.end method


# virtual methods
.method public refresh()Lcom/bytedance/watson/assist/file/b;
    .locals 5

    iget-object v0, p0, Lcom/bytedance/watson/assist/file/f;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/bytedance/watson/assist/file/f;->f:I

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/watson/assist/file/f;->g:Ljava/util/List;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/sys/devices/system/cpu/cpu"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/cpufreq/stats/time_in_state"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/watson/assist/file/f;->g:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/bytedance/watson/assist/file/f;->a(Ljava/util/List;)Lcom/bytedance/watson/assist/file/b;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/watson/assist/file/f;->a:Lcom/bytedance/watson/assist/file/b;

    iget-object v0, p0, Lcom/bytedance/watson/assist/file/f;->a:Lcom/bytedance/watson/assist/file/b;

    return-object v0
.end method
