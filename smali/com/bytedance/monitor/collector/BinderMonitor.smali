.class public Lcom/bytedance/monitor/collector/BinderMonitor;
.super Lcom/bytedance/monitor/collector/b;
.source "BinderMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/BinderMonitor$a;
    }
.end annotation


# static fields
.field private static final f:I = 0xc8

.field private static final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/BinderMonitor$a;",
            ">;"
        }
    .end annotation
.end field

.field private static final h:Ljava/lang/Object;

.field private static volatile i:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/bytedance/monitor/collector/BinderMonitor;->g:Ljava/util/List;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/collector/BinderMonitor;->h:Ljava/lang/Object;

    const/4 v0, 0x0

    sput v0, Lcom/bytedance/monitor/collector/BinderMonitor;->i:I

    return-void
.end method

.method constructor <init>(I)V
    .locals 1

    const-string v0, "binder_monitor"

    invoke-direct {p0, p1, v0}, Lcom/bytedance/monitor/collector/b;-><init>(ILjava/lang/String;)V

    return-void
.end method

.method private a(JJ)Ljava/lang/String;
    .locals 7

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/BinderMonitor;->getBinderInfoListCopy()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-ltz v2, :cond_3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/monitor/collector/BinderMonitor$a;

    iget-wide v4, v3, Lcom/bytedance/monitor/collector/BinderMonitor$a;->a:J

    cmp-long v6, v4, p3

    if-gtz v6, :cond_0

    iget-wide v4, v3, Lcom/bytedance/monitor/collector/BinderMonitor$a;->b:J

    cmp-long v6, v4, p1

    if-lez v6, :cond_1

    :cond_0
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-wide v3, v3, Lcom/bytedance/monitor/collector/BinderMonitor$a;->b:J

    cmp-long v5, v3, p1

    if-gez v5, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static a(JJJ[Ljava/lang/StackTraceElement;)V
    .locals 4

    sget-object v0, Lcom/bytedance/monitor/collector/BinderMonitor;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/collector/BinderMonitor;->g:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_0

    sget v2, Lcom/bytedance/monitor/collector/BinderMonitor;->i:I

    rem-int/2addr v2, v3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/BinderMonitor$a;

    iput-wide p0, v1, Lcom/bytedance/monitor/collector/BinderMonitor$a;->a:J

    iput-wide p2, v1, Lcom/bytedance/monitor/collector/BinderMonitor$a;->b:J

    iput-wide p4, v1, Lcom/bytedance/monitor/collector/BinderMonitor$a;->c:J

    iput-object p6, v1, Lcom/bytedance/monitor/collector/BinderMonitor$a;->d:[Ljava/lang/StackTraceElement;

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/bytedance/monitor/collector/BinderMonitor$a;

    invoke-direct {v2}, Lcom/bytedance/monitor/collector/BinderMonitor$a;-><init>()V

    iput-wide p0, v2, Lcom/bytedance/monitor/collector/BinderMonitor$a;->a:J

    iput-wide p2, v2, Lcom/bytedance/monitor/collector/BinderMonitor$a;->b:J

    iput-wide p4, v2, Lcom/bytedance/monitor/collector/BinderMonitor$a;->c:J

    iput-object p6, v2, Lcom/bytedance/monitor/collector/BinderMonitor$a;->d:[Ljava/lang/StackTraceElement;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    sget p0, Lcom/bytedance/monitor/collector/BinderMonitor;->i:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/bytedance/monitor/collector/BinderMonitor;->i:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static synthetic a([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;
    .locals 0

    invoke-static {p0}, Lcom/bytedance/monitor/collector/BinderMonitor;->b([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;

    move-result-object p0

    return-object p0
.end method

.method private static b([Ljava/lang/StackTraceElement;)[Ljava/lang/StackTraceElement;
    .locals 4

    if-eqz p0, :cond_3

    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    aget-object v2, p0, v1

    const-string v3, "saveBinderInfo"

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    array-length v1, p0

    if-gt v0, v1, :cond_3

    array-length v1, p0

    invoke-static {p0, v0, v1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/StackTraceElement;

    :cond_3
    :goto_2
    return-object p0
.end method

.method private static getStacktrace()Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static saveBinderInfo(JJJ)V
    .locals 8

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v7

    move-wide v1, p0

    move-wide v3, p2

    move-wide v5, p4

    invoke-static/range {v1 .. v7}, Lcom/bytedance/monitor/collector/BinderMonitor;->a(JJJ[Ljava/lang/StackTraceElement;)V

    return-void
.end method


# virtual methods
.method protected a(I)V
    .locals 0

    return-void
.end method

.method a(JJJ)V
    .locals 3

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "perf"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/monitor/collector/BinderMonitor;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "begin"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    sub-long/2addr p1, p5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/BinderMonitor;->a(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "end"

    invoke-interface {v0, v1, p1}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method c()V
    .locals 0

    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->enableBinderHook()V

    return-void
.end method

.method d()V
    .locals 0

    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->disableBinderHook()V

    return-void
.end method

.method public dumpInfo()Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/BinderMonitor;->a:Ljava/lang/String;

    sget-object v2, Lcom/bytedance/monitor/collector/BinderMonitor;->g:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public dumpInfosRange(JJ)Landroid/util/Pair;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    :try_start_0
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Lcom/bytedance/monitor/collector/BinderMonitor;->a:Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/BinderMonitor;->a(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getBinderInfoListCopy()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/BinderMonitor$a;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lcom/bytedance/monitor/collector/BinderMonitor;->h:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xc8

    if-ge v2, v3, :cond_0

    :try_start_0
    sget v4, Lcom/bytedance/monitor/collector/BinderMonitor;->i:I

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v4, v2

    rem-int/2addr v4, v3

    sget-object v5, Lcom/bytedance/monitor/collector/BinderMonitor;->g:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_0

    sget v4, Lcom/bytedance/monitor/collector/BinderMonitor;->i:I

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v4, v2

    rem-int/2addr v4, v3

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method
