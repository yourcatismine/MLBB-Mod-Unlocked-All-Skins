.class public Lcom/bytedance/apm/agent/instrumentation/g;
.super Ljava/lang/Object;
.source "ThreadMonitor.java"


# static fields
.field private static final a:Ljava/lang/String; = "ThreadMonitor"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/b;->isDebug(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private static b()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isLocalChannel()Z

    move-result v0

    return v0
.end method

.method public static sleepMonitor(J)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/util/ai;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0xa

    cmp-long v2, p0, v0

    if-lez v2, :cond_0

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/g;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/g;->b()Z

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V

    return-void
.end method
