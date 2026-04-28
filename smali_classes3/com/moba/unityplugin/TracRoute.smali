.class public Lcom/moba/unityplugin/TracRoute;
.super Ljava/lang/Object;
.source "TracRoute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;
    }
.end annotation


# static fields
.field private static final EXCEED_PING:Ljava/lang/String; = "exceed"

.field private static final FROM_PING:Ljava/lang/String; = "From"

.field private static final ICMP_SEQ:Ljava/lang/String; = "icmp_seq"

.field private static final PARENTHESE_CLOSE_PING:Ljava/lang/String; = ")"

.field private static final PARENTHESE_OPEN_PING:Ljava/lang/String; = "("

.field private static final PING:Ljava/lang/String; = "PING"

.field private static final SMALL_FROM_PING:Ljava/lang/String; = "from"

.field private static TAG:Ljava/lang/String; = "TracRoute"

.field private static final TIME_PING:Ljava/lang/String; = "time="

.field private static final UNREACHABLE_PING:Ljava/lang/String; = "100%"

.field private static isStopAllTask:Z

.field private static listTask:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;",
            ">;"
        }
    .end annotation
.end field

.field private static traces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/TracerouteContainer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final MAX_TTL:I

.field public UnityMessageObj:Ljava/lang/String;

.field private ipToPing:Ljava/lang/String;

.field private ttl:I


# direct methods
.method static bridge synthetic -$$Nest$fgetipToPing(Lcom/moba/unityplugin/TracRoute;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/TracRoute;->ipToPing:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetttl(Lcom/moba/unityplugin/TracRoute;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/TracRoute;->ttl:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputipToPing(Lcom/moba/unityplugin/TracRoute;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/TracRoute;->ipToPing:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputttl(Lcom/moba/unityplugin/TracRoute;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/TracRoute;->ttl:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowResultInLog(Lcom/moba/unityplugin/TracRoute;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/TracRoute;->showResultInLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/TracRoute;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetisStopAllTask()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/TracRoute;->isStopAllTask:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetlistTask()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/TracRoute;->listTask:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgettraces()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/TracRoute;->traces:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smparseIpFromPing(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/TracRoute;->parseIpFromPing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smparseIpToPingFromPing(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/TracRoute;->parseIpToPingFromPing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smparseTimeFromPing(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/TracRoute;->parseTimeFromPing(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/TracRoute;->traces:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/TracRoute;->listTask:Ljava/util/List;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/moba/unityplugin/TracRoute;->isStopAllTask:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    iput v0, p0, Lcom/moba/unityplugin/TracRoute;->MAX_TTL:I

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/TracRoute;->UnityMessageObj:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/moba/unityplugin/TracRoute;->ttl:I

    return-void
.end method

.method private static parseIpFromPing(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, ":"

    const-string v1, "("

    const-string v2, "from"

    const-string v3, ""

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x5

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v3, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_0
    const-string p0, "\n"

    invoke-virtual {v3, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v3, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_1
    const-string p0, " "

    invoke-virtual {v3, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    :goto_0
    invoke-virtual {v3, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/moba/unityplugin/TracRoute;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "parseIpFromPing, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-object v3
.end method

.method private static parseIpToPingFromPing(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    :try_start_0
    const-string v1, "PING"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "("

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, ")"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/moba/unityplugin/TracRoute;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "parseIpToPingFromPing, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method private static parseTimeFromPing(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    :try_start_0
    const-string/jumbo v1, "time="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v1, v1, 0x5

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object p0, v2

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/moba/unityplugin/TracRoute;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "parseTimeFromPing, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method private showResultInLog()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/TracRoute;->UnityMessageObj:Ljava/lang/String;

    const-string v1, "OnTraceFinished"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public StartTrac(Ljava/lang/String;I)V
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/TracRoute;->StopTrac(Z)V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/moba/unityplugin/TracRoute;->isStopAllTask:Z

    new-instance v2, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;

    invoke-direct {v2, p0, p2, p1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;-><init>(Lcom/moba/unityplugin/TracRoute;ILjava/lang/String;)V

    :try_start_0
    new-array p1, v1, [Ljava/lang/Void;

    invoke-virtual {v2, p1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    sget-object p1, Lcom/moba/unityplugin/TracRoute;->listTask:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    invoke-virtual {v2, v0}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    :goto_0
    return-void
.end method

.method public StopTrac(Z)V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/moba/unityplugin/TracRoute;->isStopAllTask:Z

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/moba/unityplugin/TracRoute;->listTask:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/moba/unityplugin/TracRoute;->listTask:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;

    invoke-virtual {v1, p1}, Lcom/moba/unityplugin/TracRoute$ExecuteTracerouteAsyncTask;->stopTask(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/moba/unityplugin/TracRoute;->listTask:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    sget-object p1, Lcom/moba/unityplugin/TracRoute;->traces:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method
