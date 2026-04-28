.class public Lcom/bytedance/watson/assist/utils/a;
.super Ljava/lang/Object;
.source "CpuUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/watson/assist/utils/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "/sys/devices/system/cpu"

.field private static final b:Ljava/lang/String; = "/sys/devices/system/cpu/cpufreq"

.field private static final c:Ljava/lang/String; = "/proc/cpuinfo"

.field private static final d:Ljava/lang/String; = "/scaling_min_freq"

.field private static final e:Ljava/lang/String; = "/scaling_max_freq"

.field private static final f:Ljava/lang/String; = "/scaling_cur_freq"

.field private static g:I = -0x1

.field private static h:Ljava/lang/String; = null

.field private static i:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/watson/assist/utils/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private static j:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final kClockTicksMs:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(IJ)I
    .locals 6

    const/4 v0, -0x1

    if-ltz p0, :cond_5

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuClusterInfoList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v3, p0, 0x1

    if-ge v2, v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/watson/assist/utils/a$a;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/utils/a$a;->getFreqList()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/watson/assist/utils/a$a;->getFreqList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/utils/a$a;->getFreqList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v5, v3, p1

    if-nez v5, :cond_4

    div-int/lit8 v1, v1, 0x4

    div-int/2addr v2, v1

    const/4 p0, 0x3

    if-le v2, p0, :cond_3

    const/4 v2, 0x3

    :cond_3
    return v2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return v0
.end method

.method private static a(ILjava/lang/String;)J
    .locals 5

    const-string v0, "get cluster freq error : "

    const-wide/16 v1, -0x1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    if-ltz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuClusterInfoList()Ljava/util/List;

    move-result-object v2

    const-string v3, "/"

    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, p0, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/watson/assist/utils/a$a;

    invoke-virtual {p0}, Lcom/bytedance/watson/assist/utils/a$a;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_1
    new-instance p0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "/sys/devices/system/cpu/cpufreq"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/watson/assist/utils/c;->openFile(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object p0

    if-nez p0, :cond_2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0

    :cond_2
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_0
    invoke-static {p0}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception v2

    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/watson/assist/utils/b;->w(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0

    :goto_2
    invoke-static {p0}, Lcom/bytedance/watson/assist/utils/c;->closeFile(Ljava/io/BufferedReader;)V

    throw p1

    :cond_4
    :goto_3
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/watson/assist/utils/a;->h:Ljava/lang/String;

    return-object p0
.end method

.method public static getClusterCpuNum()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/watson/assist/utils/a;->j:Ljava/util/List;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/bytedance/watson/assist/utils/a;->getCpuClusterInfoList()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/bytedance/watson/assist/utils/a;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/watson/assist/utils/a$a;

    sget-object v2, Lcom/bytedance/watson/assist/utils/a;->j:Ljava/util/List;

    invoke-virtual {v1}, Lcom/bytedance/watson/assist/utils/a$a;->getAffectedCpuList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/bytedance/watson/assist/utils/a;->j:Ljava/util/List;

    return-object v0
.end method

.method public static getClusterCurrentFreq(I)J
    .locals 2

    const-string v0, "/scaling_cur_freq"

    invoke-static {p0, v0}, Lcom/bytedance/watson/assist/utils/a;->a(ILjava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getClusterCurrentFreqLevel(I)I
    .locals 2

    const-string v0, "/scaling_cur_freq"

    invoke-static {p0, v0}, Lcom/bytedance/watson/assist/utils/a;->a(ILjava/lang/String;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/bytedance/watson/assist/utils/a;->a(IJ)I

    move-result p0

    return p0
.end method

.method public static getClusterMaxFreq(I)J
    .locals 2

    const-string v0, "/scaling_max_freq"

    invoke-static {p0, v0}, Lcom/bytedance/watson/assist/utils/a;->a(ILjava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getClusterMaxFreqLevel(I)I
    .locals 2

    const-string v0, "/scaling_max_freq"

    invoke-static {p0, v0}, Lcom/bytedance/watson/assist/utils/a;->a(ILjava/lang/String;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/bytedance/watson/assist/utils/a;->a(IJ)I

    move-result p0

    return p0
.end method

.method public static getClusterMinFreq(I)J
    .locals 2

    const-string v0, "/scaling_min_freq"

    invoke-static {p0, v0}, Lcom/bytedance/watson/assist/utils/a;->a(ILjava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getClusterMinFreqLevelLevel(I)I
    .locals 2

    const-string v0, "/scaling_min_freq"

    invoke-static {p0, v0}, Lcom/bytedance/watson/assist/utils/a;->a(ILjava/lang/String;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/bytedance/watson/assist/utils/a;->a(IJ)I

    move-result p0

    return p0
.end method

.method public static getCpuClusterInfoList()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/watson/assist/utils/a$a;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/watson/assist/utils/a;->i:Ljava/util/List;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/watson/assist/utils/a;->i:Ljava/util/List;

    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/system/cpu/cpufreq"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/bytedance/watson/assist/utils/a$3;

    invoke-direct {v1}, Lcom/bytedance/watson/assist/utils/a$3;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    new-instance v1, Lcom/bytedance/watson/assist/utils/a$4;

    invoke-direct {v1}, Lcom/bytedance/watson/assist/utils/a$4;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    new-instance v4, Lcom/bytedance/watson/assist/utils/a$a;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/bytedance/watson/assist/utils/a$a;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/scaling_available_frequencies"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/bytedance/watson/assist/utils/a$5;

    invoke-direct {v8, v5}, Lcom/bytedance/watson/assist/utils/a$5;-><init>(Ljava/util/List;)V

    invoke-static {v7, v8}, Lcom/bytedance/watson/assist/utils/c;->readFile(Ljava/lang/String;Lcom/bytedance/watson/assist/utils/c$a;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/affected_cpus"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcom/bytedance/watson/assist/utils/a$6;

    invoke-direct {v7, v6}, Lcom/bytedance/watson/assist/utils/a$6;-><init>(Ljava/util/List;)V

    invoke-static {v3, v7}, Lcom/bytedance/watson/assist/utils/c;->readFile(Ljava/lang/String;Lcom/bytedance/watson/assist/utils/c$a;)V

    invoke-virtual {v4, v5}, Lcom/bytedance/watson/assist/utils/a$a;->setFreqList(Ljava/util/List;)V

    invoke-virtual {v4, v6}, Lcom/bytedance/watson/assist/utils/a$a;->setAffectedCpuList(Ljava/util/List;)V

    sget-object v3, Lcom/bytedance/watson/assist/utils/a;->i:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/bytedance/watson/assist/utils/a;->i:Ljava/util/List;

    return-object v0
.end method

.method public static getCpuCoreNum()I
    .locals 2

    sget v0, Lcom/bytedance/watson/assist/utils/a;->g:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/system/cpu"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/bytedance/watson/assist/utils/a$1;

    invoke-direct {v1}, Lcom/bytedance/watson/assist/utils/a$1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    array-length v0, v0

    sput v0, Lcom/bytedance/watson/assist/utils/a;->g:I

    :cond_0
    sget v0, Lcom/bytedance/watson/assist/utils/a;->g:I

    return v0
.end method

.method public static getCpuHardware()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/watson/assist/utils/a;->h:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lcom/bytedance/watson/assist/utils/a$2;

    invoke-direct {v0}, Lcom/bytedance/watson/assist/utils/a$2;-><init>()V

    const-string v1, "/proc/cpuinfo"

    invoke-static {v1, v0}, Lcom/bytedance/watson/assist/utils/c;->readFile(Ljava/lang/String;Lcom/bytedance/watson/assist/utils/c$a;)V

    sget-object v0, Lcom/bytedance/watson/assist/utils/a;->h:Ljava/lang/String;

    return-object v0
.end method
