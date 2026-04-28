.class public final Lorg/apache/commons/net/io/DotTerminatedMessageReader;
.super Ljava/io/Reader;
.source "DotTerminatedMessageReader.java"


# static fields
.field private static final LS:Ljava/lang/String;

.field private static final LS_CHARS:[C


# instance fields
.field private atBeginning:Z

.field private eof:Z

.field private internalBuffer:[C

.field private internalReader:Ljava/io/PushbackReader;

.field private pos:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->LS:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->LS_CHARS:[C

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1

    invoke-direct {p0, p1}, Ljava/io/Reader;-><init>(Ljava/lang/Object;)V

    sget-object v0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->LS_CHARS:[C

    array-length v0, v0

    add-int/lit8 v0, v0, 0x3

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    array-length v0, v0

    iput v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->atBeginning:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    new-instance v0, Ljava/io/PushbackReader;

    invoke-direct {v0, p1}, Ljava/io/PushbackReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    iget-boolean v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    if-nez v1, :cond_1

    :goto_0
    invoke-virtual {p0}, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->atBeginning:Z

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    array-length v1, v1

    iput v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public read()I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    iget-object v2, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    array-length v3, v2

    if-ge v1, v3, :cond_0

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    aget-char v1, v2, v1

    monitor-exit v0

    return v1

    :cond_0
    iget-boolean v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_1

    monitor-exit v0

    return v2

    :cond_1
    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v2, :cond_2

    iput-boolean v3, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    monitor-exit v0

    return v2

    :cond_2
    iget-boolean v4, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->atBeginning:Z

    const/4 v5, 0x0

    const/16 v6, 0x2e

    if-eqz v4, :cond_4

    iput-boolean v5, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->atBeginning:Z

    if-ne v1, v6, :cond_4

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    move-result v1

    if-eq v1, v6, :cond_3

    iput-boolean v3, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    monitor-exit v0

    return v2

    :cond_3
    monitor-exit v0

    return v6

    :cond_4
    const/16 v2, 0xd

    if-ne v1, v2, :cond_8

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    move-result v1

    const/16 v4, 0xa

    if-ne v1, v4, :cond_7

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    move-result v1

    if-ne v1, v6, :cond_6

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    move-result v1

    if-eq v1, v6, :cond_5

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->read()I

    iput-boolean v3, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->eof:Z

    goto :goto_0

    :cond_5
    iget-object v2, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    iget v4, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    sub-int/2addr v4, v3

    iput v4, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    int-to-char v1, v1

    aput-char v1, v2, v4

    goto :goto_0

    :cond_6
    iget-object v2, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v2, v1}, Ljava/io/PushbackReader;->unread(I)V

    :goto_0
    iget v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    sget-object v2, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->LS_CHARS:[C

    array-length v3, v2

    sub-int/2addr v1, v3

    iput v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    iget-object v3, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    array-length v4, v2

    invoke-static {v2, v5, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    iget v2, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    aget-char v1, v1, v2

    goto :goto_1

    :cond_7
    iget-object v4, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    iget v5, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    sub-int/2addr v5, v3

    iput v5, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    int-to-char v1, v1

    aput-char v1, v4, v5

    monitor-exit v0

    return v2

    :cond_8
    :goto_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public read([C)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->read([CII)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    if-ge p3, v1, :cond_0

    :try_start_0
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p0}, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    monitor-exit v0

    return v2

    :cond_1
    move v3, p2

    :goto_0
    add-int/lit8 v4, v3, 0x1

    int-to-char v1, v1

    aput-char v1, p1, v3

    add-int/2addr p3, v2

    if-lez p3, :cond_3

    invoke-virtual {p0}, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->read()I

    move-result v1

    if-ne v1, v2, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    goto :goto_0

    :cond_3
    :goto_1
    sub-int/2addr v4, p2

    monitor-exit v0

    return v4

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public ready()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->pos:I

    iget-object v2, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalBuffer:[C

    array-length v2, v2

    if-lt v1, v2, :cond_1

    iget-object v1, p0, Lorg/apache/commons/net/io/DotTerminatedMessageReader;->internalReader:Ljava/io/PushbackReader;

    invoke-virtual {v1}, Ljava/io/PushbackReader;->ready()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
