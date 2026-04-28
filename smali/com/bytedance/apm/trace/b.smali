.class public final Lcom/bytedance/apm/trace/b;
.super Ljava/lang/Object;
.source "LaunchTrace.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/trace/b$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "AppStartStats"

.field private static b:Lcom/bytedance/apm/trace/f;

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelTrace()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/trace/b;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/b;->stopMonitorEvilMethod()V

    :cond_0
    sget-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/f;->cancelTrace()V

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    :cond_1
    return-void
.end method

.method public static endSpan(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/trace/f;->endSpan(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static endTask(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static endTrace(ILjava/lang/String;J)V
    .locals 6

    const-wide/16 v4, 0x0

    move v0, p0

    move-object v1, p1

    move-wide v2, p2

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/trace/b;->endTrace(ILjava/lang/String;JJ)V

    return-void
.end method

.method public static endTrace(ILjava/lang/String;JJ)V
    .locals 8

    sget-boolean v0, Lcom/bytedance/apm/trace/b;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/b;->stopMonitorEvilMethod()V

    :cond_0
    sget-object v1, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v1, :cond_1

    move v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/apm/trace/f;->endTrace(ILjava/lang/String;JJ)V

    :cond_1
    return-void
.end method

.method public static endTrace(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 6

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/trace/b;->endTrace(Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public static endTrace(Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 8

    sget-boolean v0, Lcom/bytedance/apm/trace/b;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/b;->stopMonitorEvilMethod()V

    :cond_0
    sget-object v1, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v1, :cond_1

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/apm/trace/f;->endTrace(Ljava/lang/String;Ljava/lang/String;JJ)V

    :cond_1
    return-void
.end method

.method public static getDefaultLaunchMode(Ljava/lang/String;)Landroid/util/Pair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/bytedance/apm/launch/a;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/bytedance/apm/launch/g;->getLaunchMode(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static getTraceStartTime()J
    .locals 2

    sget-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/apm/trace/f;->getTraceBeginTimestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public static recordSpan(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/bytedance/apm/trace/f;->recordSpan(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method public static setLaunchCollectExtraInfoFlag(I)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/b;->getConfig()Lcom/bytedance/apm/launch/f;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/f;->isNeedCollectNetData()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-static {v0}, Lcom/bytedance/apm/data/pipeline/d;->setLaunchCollectExtraInfoFlag(Z)V

    return-void
.end method

.method public static setLaunchCollectExtraInfoTimeMs(J)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/bytedance/apm/data/pipeline/d;->setLaunchCollectExtraInfoTimeMs(J)V

    return-void
.end method

.method public static startAndEndTask(Ljava/lang/String;JJ)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static startDetect(Landroid/content/Context;Lcom/bytedance/apm/trace/b$a;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcessSimple()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/apm/launch/d;->startDetect(Landroid/content/Context;Lcom/bytedance/apm/trace/b$a;)V

    :cond_0
    return-void
.end method

.method public static startSpan(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/trace/f;->startSpan(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static startSpan(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/apm/trace/f;->startSpan(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public static startTask(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static startTrace()V
    .locals 3

    new-instance v0, Lcom/bytedance/apm/trace/f;

    const-string v1, "start_trace"

    const-string v2, "launch_stats"

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/trace/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/apm/trace/b;->b:Lcom/bytedance/apm/trace/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/f;->startTrace()V

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcessSimple()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/block/evil/EvilMethodSwitcher;->isOpenLaunchEvilMethod()Z

    move-result v0

    sput-boolean v0, Lcom/bytedance/apm/trace/b;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/launch/evil/b;->startMonitorEvilMethod()V

    :cond_0
    return-void
.end method
