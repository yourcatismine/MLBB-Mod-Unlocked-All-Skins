.class public final Lcom/bytedance/apm/agent/instrumentation/io/b;
.super Ljava/io/OutputStream;
.source "CountingOutputStream.java"

# interfaces
.implements Lcom/bytedance/apm/agent/instrumentation/io/f;


# instance fields
.field private final a:Ljava/io/OutputStream;

.field private b:J

.field private final c:Lcom/bytedance/apm/agent/instrumentation/io/e;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->a:Ljava/io/OutputStream;

    return-void
.end method

.method private a()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/io/c;

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    invoke-direct {v1, p0, v2, v3}, Lcom/bytedance/apm/agent/instrumentation/io/c;-><init>(Ljava/lang/Object;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->notifyStreamComplete(Lcom/bytedance/apm/agent/instrumentation/io/c;)V

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/Exception;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/io/c;

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    invoke-direct {v1, p0, v2, v3, p1}, Lcom/bytedance/apm/agent/instrumentation/io/c;-><init>(Ljava/lang/Object;JLjava/lang/Exception;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->notifyStreamError(Lcom/bytedance/apm/agent/instrumentation/io/c;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->addStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V

    return-void
.end method

.method public close()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/b;->a()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/io/b;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public flush()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/io/b;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getCount()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    return-wide v0
.end method

.method public removeStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->removeStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V

    return-void
.end method

.method public write(I)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->a:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/b;->a(Ljava/lang/Exception;)V

    throw p1
.end method

.method public write([B)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->a:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    array-length p1, p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/b;->a(Ljava/lang/Exception;)V

    throw p1
.end method

.method public write([BII)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->a:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    iget-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/b;->b:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/b;->a(Ljava/lang/Exception;)V

    throw p1
.end method
