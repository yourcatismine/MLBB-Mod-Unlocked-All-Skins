.class public abstract Lcom/bytedance/apm/trace/model/wrapper/a;
.super Ljava/lang/Object;
.source "AbsTracingWrapper.java"

# interfaces
.implements Lcom/bytedance/apm/trace/api/wrapper/a;


# instance fields
.field protected final a:Lcom/bytedance/apm/trace/api/d;

.field protected b:J

.field private c:J


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/trace/api/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    return-void
.end method


# virtual methods
.method protected a(J)V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ITracingWrapper start() should invoke in same thread as end()"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public addTracingTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/trace/api/d;->addTracingTag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cancel()V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->c:J

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/apm/trace/model/wrapper/a;->a(J)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->cancel()V

    return-void
.end method

.method public end()V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->c:J

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/apm/trace/model/wrapper/a;->a(J)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->end()V

    return-void
.end method

.method public end(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->c:J

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/apm/trace/model/wrapper/a;->a(J)V

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/trace/api/d;->end(J)V

    return-void
.end method

.method public start()V
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->b:J

    iput-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->c:J

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->start()V

    return-void
.end method

.method public startWithCross()V
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->b:J

    iput-wide v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->c:J

    iget-object v0, p0, Lcom/bytedance/apm/trace/model/wrapper/a;->a:Lcom/bytedance/apm/trace/api/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/api/d;->startWithCross()V

    return-void
.end method
