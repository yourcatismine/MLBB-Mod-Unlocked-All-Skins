.class public final Lcom/bytedance/apm/agent/instrumentation/io/a;
.super Ljava/io/InputStream;
.source "CountingInputStream.java"

# interfaces
.implements Lcom/bytedance/apm/agent/instrumentation/io/f;


# static fields
.field private static final f:I = 0x800

.field private static final g:Lcom/bytedance/apm/agent/logging/a;


# instance fields
.field private final a:Ljava/io/InputStream;

.field private b:J

.field private final c:Lcom/bytedance/apm/agent/instrumentation/io/e;

.field private final d:Ljava/nio/ByteBuffer;

.field private e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/agent/logging/b;->getAgentLog()Lcom/bytedance/apm/agent/logging/a;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/agent/instrumentation/io/a;->g:Lcom/bytedance/apm/agent/logging/a;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 2

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Z)V
    .locals 2

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    iput-boolean p2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    if-eqz p2, :cond_0

    const/16 p1, 0x800

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->fillBuffer()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    :goto_0
    return-void
.end method

.method private a()I
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    return v0
.end method

.method private a([B)I
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a([BII)I

    move-result p1

    return p1
.end method

.method private a([BII)I
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private a(Ljava/lang/Exception;)V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/io/c;

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    invoke-direct {v1, p0, v2, v3, p1}, Lcom/bytedance/apm/agent/instrumentation/io/c;-><init>(Ljava/lang/Object;JLjava/lang/Exception;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->notifyStreamError(Lcom/bytedance/apm/agent/instrumentation/io/c;)V

    :cond_0
    return-void
.end method

.method private a(J)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    int-to-long v0, v0

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private b()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private c()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/io/e;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/io/c;

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    invoke-direct {v1, p0, v2, v3}, Lcom/bytedance/apm/agent/instrumentation/io/c;-><init>(Ljava/lang/Object;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->notifyStreamComplete(Lcom/bytedance/apm/agent/instrumentation/io/c;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->addStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V

    return-void
.end method

.method public available()I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr v0, v1

    return v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public close()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->c()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public fillBuffer()V
    .locals 5

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v2

    :try_start_1
    sget-object v3, Lcom/bytedance/apm/agent/instrumentation/io/a;->g:Lcom/bytedance/apm/agent/logging/a;

    invoke-virtual {v2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_0
    if-gtz v2, :cond_1

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    if-ge v2, v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :cond_2
    :goto_1
    monitor-exit v0

    goto :goto_3

    :goto_2
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_3
    :goto_3
    return-void
.end method

.method public getBufferAsString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    new-array v1, v1, [B

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public mark(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->markSupported()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->mark(I)V

    return-void
.end method

.method public markSupported()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    return v0
.end method

.method public read()I
    .locals 6

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    const-wide/16 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0, v1, v2}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(J)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a()I

    move-result v3

    if-ltz v3, :cond_0

    iget-wide v4, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    add-long/2addr v4, v1

    iput-wide v4, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    :cond_0
    monitor-exit v0

    return v3

    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_2
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_3

    iget-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    goto :goto_1

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->c()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_1
    return v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public read([B)I
    .locals 7

    array-length v0, p1

    iget-boolean v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    monitor-enter v1

    int-to-long v3, v0

    :try_start_0
    invoke-direct {p0, v3, v4}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(J)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a([B)I

    move-result p1

    if-ltz p1, :cond_0

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    monitor-exit v1

    return p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "readBufferBytes failed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-lez v3, :cond_3

    invoke-direct {p0, p1, v2, v3}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a([BII)I

    move-result v2

    if-ltz v2, :cond_2

    sub-int/2addr v0, v2

    iget-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "partial read from buffer failed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v1, p1, v2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ltz p1, :cond_5

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    int-to-long v3, p1

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    add-int/2addr p1, v2

    return p1

    :cond_5
    if-gtz v2, :cond_6

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->c()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    :cond_6
    return v2

    :catch_0
    move-exception p1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/io/a;->g:Lcom/bytedance/apm/agent/logging/a;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NOTIFY STREAM ERROR: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw p1
.end method

.method public read([BII)I
    .locals 6

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    monitor-enter v0

    int-to-long v2, p3

    :try_start_0
    invoke-direct {p0, v2, v3}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(J)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a([BII)I

    move-result p1

    if-ltz p1, :cond_0

    iget-wide p2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    int-to-long v1, p1

    add-long/2addr p2, v1

    iput-wide p2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    monitor-exit v0

    return p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "readBufferBytes failed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-lez v2, :cond_3

    invoke-direct {p0, p1, p2, v2}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a([BII)I

    move-result v1

    if-ltz v1, :cond_2

    sub-int/2addr p3, v1

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "partial read from buffer failed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    :goto_1
    :try_start_1
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    add-int/2addr p2, v1

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result p1

    if-ltz p1, :cond_5

    iget-wide p2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    int-to-long v2, p1

    add-long/2addr p2, v2

    iput-wide p2, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    add-int/2addr p1, v1

    return p1

    :cond_5
    if-gtz v1, :cond_6

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->c()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return p1

    :cond_6
    return v1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw p1
.end method

.method public removeStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->c:Lcom/bytedance/apm/agent/instrumentation/io/e;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/e;->removeStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V

    return-void
.end method

.method public reset()V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->markSupported()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public setBufferingEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    return-void
.end method

.method public skip(J)J
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->e:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(J)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    long-to-int v2, p1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    add-long/2addr v1, p1

    iput-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    monitor-exit v0

    return-wide p1

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    int-to-long v1, v1

    sub-long/2addr p1, v1

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-lez v3, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->d:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    monitor-exit v0

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "partial read from buffer (skip) failed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->a:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/io/a;->b:J
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return-wide p1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/io/a;->a(Ljava/lang/Exception;)V

    throw p1
.end method
