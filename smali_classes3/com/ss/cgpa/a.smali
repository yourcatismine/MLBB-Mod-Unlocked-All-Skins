.class public Lcom/ss/cgpa/a;
.super Ljava/lang/Object;
.source ""


# instance fields
.field private a:Ljava/nio/channels/Selector;

.field private b:Z

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/cgpa/a;->b:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    return-void
.end method

.method private a(Ljava/nio/channels/SelectionKey;)Lcom/ss/cgpa/SocketChannelStream;
    .locals 1

    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->attachment()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    instance-of v0, p1, Lcom/ss/cgpa/SocketChannelStream;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/ss/cgpa/SocketChannelStream;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method protected a(I)I
    .locals 3

    iget-boolean v0, p0, Lcom/ss/cgpa/a;->b:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    if-eqz v0, :cond_0

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/Selector;->select(J)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method protected a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    return-void
.end method

.method protected a()Z
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/nio/channels/Selector;->open()Ljava/nio/channels/Selector;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/ss/cgpa/a;->b()V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method protected b()V
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/nio/channels/Selector;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    :cond_0
    return-void
.end method

.method protected b(Ljava/nio/channels/SelectionKey;)Z
    .locals 6

    invoke-direct {p0, p1}, Lcom/ss/cgpa/a;->a(Ljava/nio/channels/SelectionKey;)Lcom/ss/cgpa/SocketChannelStream;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->channel()Ljava/nio/channels/SelectableChannel;

    move-result-object v2

    check-cast v2, Ljava/nio/channels/SocketChannel;

    invoke-interface {v0}, Lcom/ss/cgpa/SocketChannelStream;->getReadByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {v2, v3}, Ljava/nio/channels/SocketChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v5

    if-lez v5, :cond_1

    invoke-interface {v0}, Lcom/ss/cgpa/SocketChannelStream;->procByteBuffer()Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    :cond_1
    if-nez v5, :cond_2

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_3

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v3, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->cancel()V

    :try_start_1
    invoke-virtual {v2}, Ljava/nio/channels/SocketChannel;->close()V

    invoke-interface {v0}, Lcom/ss/cgpa/SocketChannelStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    iget-object v0, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_4
    invoke-interface {v0}, Lcom/ss/cgpa/SocketChannelStream;->getWriteByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    if-lez v0, :cond_5

    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->interestOps()I

    move-result v0

    or-int/lit8 v0, v0, 0x4

    invoke-virtual {p1, v0}, Ljava/nio/channels/SelectionKey;->interestOps(I)Ljava/nio/channels/SelectionKey;

    :cond_5
    :goto_1
    xor-int/lit8 p1, v1, 0x1

    return p1
.end method

.method protected c()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/nio/channels/SelectionKey;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    invoke-virtual {v0}, Ljava/nio/channels/Selector;->selectedKeys()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method protected c(Ljava/nio/channels/SelectionKey;)Z
    .locals 5

    invoke-direct {p0, p1}, Lcom/ss/cgpa/a;->a(Ljava/nio/channels/SelectionKey;)Lcom/ss/cgpa/SocketChannelStream;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->channel()Ljava/nio/channels/SelectableChannel;

    move-result-object v2

    check-cast v2, Ljava/nio/channels/SocketChannel;

    invoke-interface {v0}, Lcom/ss/cgpa/SocketChannelStream;->getWriteByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {v2, v0}, Ljava/nio/channels/SocketChannel;->write(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->interestOps()I

    move-result v2

    or-int/lit8 v2, v2, 0x4

    invoke-virtual {p1, v2}, Ljava/nio/channels/SelectionKey;->interestOps(I)Ljava/nio/channels/SelectionKey;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    move v3, v1

    const/4 v1, 0x1

    goto :goto_1

    :catch_0
    move-exception v2

    iget-object v4, p0, Lcom/ss/cgpa/a;->c:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->compact()Ljava/nio/ByteBuffer;

    if-eqz v3, :cond_2

    invoke-virtual {p1}, Ljava/nio/channels/SelectionKey;->interestOps()I

    move-result v0

    and-int/lit8 v0, v0, -0x5

    invoke-virtual {p1, v0}, Ljava/nio/channels/SelectionKey;->interestOps(I)Ljava/nio/channels/SelectionKey;

    :cond_2
    return v1
.end method

.method protected d()Ljava/nio/channels/Selector;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/a;->a:Ljava/nio/channels/Selector;

    return-object v0
.end method
