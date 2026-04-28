.class public Lcom/ss/cgpa/c;
.super Lcom/ss/cgpa/a;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/cgpa/c$b;
    }
.end annotation


# instance fields
.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:Ljava/nio/channels/SelectionKey;

.field private j:Ljava/nio/channels/SocketChannel;

.field private k:Lcom/ss/cgpa/DataClientHelp;

.field private l:Ljava/lang/String;

.field private m:Z

.field private n:Ljava/lang/String;


# direct methods
.method private constructor <init>(III)V
    .locals 1

    add-int/lit8 v0, p3, 0xa

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ss/cgpa/c;-><init>(IIII)V

    return-void
.end method

.method private constructor <init>(IIII)V
    .locals 1

    invoke-direct {p0}, Lcom/ss/cgpa/a;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    iput-object v0, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    iput-object v0, p0, Lcom/ss/cgpa/c;->k:Lcom/ss/cgpa/DataClientHelp;

    iput-object v0, p0, Lcom/ss/cgpa/c;->l:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/cgpa/c;->m:Z

    const-class v0, Lcom/ss/cgpa/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/c;->n:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/ss/cgpa/c;->b(II)V

    invoke-virtual {p0, p3, p4}, Lcom/ss/cgpa/c;->a(II)V

    iget-object p1, p0, Lcom/ss/cgpa/c;->n:Ljava/lang/String;

    invoke-super {p0, p1}, Lcom/ss/cgpa/a;->a(Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(IIILcom/ss/cgpa/c$a;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/ss/cgpa/c;-><init>(III)V

    return-void
.end method

.method private e()I
    .locals 4

    :cond_0
    :goto_0
    iget v0, p0, Lcom/ss/cgpa/c;->h:I

    iget v1, p0, Lcom/ss/cgpa/c;->g:I

    if-ge v0, v1, :cond_3

    :try_start_0
    invoke-direct {p0}, Lcom/ss/cgpa/c;->f()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    new-instance v1, Ljava/net/InetSocketAddress;

    iget v2, p0, Lcom/ss/cgpa/c;->h:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ss/cgpa/c;->h:I

    invoke-direct {v1, v2}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/nio/channels/SocketChannel;->connect(Ljava/net/SocketAddress;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    invoke-virtual {p0}, Lcom/ss/cgpa/a;->d()Ljava/nio/channels/Selector;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/SocketChannel;->register(Ljava/nio/channels/Selector;I)Ljava/nio/channels/SelectionKey;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    const/4 v0, 0x0

    return v0

    :cond_2
    invoke-direct {p0}, Lcom/ss/cgpa/c;->i()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/ss/cgpa/c;->n:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/ss/cgpa/c;->g()V

    goto :goto_0

    :cond_3
    :goto_1
    const/4 v0, -0x1

    return v0
.end method

.method private f()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    if-nez v1, :cond_0

    invoke-static {}, Ljava/nio/channels/SocketChannel;->open()Ljava/nio/channels/SocketChannel;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v1, v0}, Ljava/nio/channels/SocketChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v2, p0, Lcom/ss/cgpa/c;->n:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/ss/cgpa/c;->g()V

    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private g()V
    .locals 2

    iget-object v0, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/nio/channels/SocketChannel;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/ss/cgpa/c;->n:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    :cond_0
    return-void
.end method

.method public static final h()Lcom/ss/cgpa/c;
    .locals 1

    invoke-static {}, Lcom/ss/cgpa/c$b;->a()Lcom/ss/cgpa/c;

    move-result-object v0

    return-object v0
.end method

.method private i()Z
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/c;->j:Ljava/nio/channels/SocketChannel;

    invoke-virtual {v0}, Ljava/nio/channels/SocketChannel;->finishConnect()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/ss/cgpa/DataClientHelp;

    iget-object v1, p0, Lcom/ss/cgpa/c;->l:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/ss/cgpa/DataClientHelp;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/nio/channels/SelectionKey;->interestOps(I)Ljava/nio/channels/SelectionKey;

    iget-object v1, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    invoke-virtual {v1, v0}, Ljava/nio/channels/SelectionKey;->attach(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, p0, Lcom/ss/cgpa/c;->k:Lcom/ss/cgpa/DataClientHelp;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/ss/cgpa/c;->n:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-direct {p0}, Lcom/ss/cgpa/c;->g()V

    const/4 v0, 0x0

    return v0
.end method

.method private k()Z
    .locals 4

    iget v0, p0, Lcom/ss/cgpa/c;->f:I

    iput v0, p0, Lcom/ss/cgpa/c;->h:I

    :goto_0
    invoke-direct {p0}, Lcom/ss/cgpa/c;->e()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    return v1

    :cond_0
    if-gez v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    iget v0, p0, Lcom/ss/cgpa/c;->e:I

    invoke-virtual {p0, v0}, Lcom/ss/cgpa/a;->a(I)I

    move-result v0

    if-lez v0, :cond_3

    invoke-virtual {p0}, Lcom/ss/cgpa/a;->c()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/channels/SelectionKey;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v2}, Ljava/nio/channels/SelectionKey;->isConnectable()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-direct {p0}, Lcom/ss/cgpa/c;->i()Z

    move-result v3

    if-eqz v3, :cond_2

    return v1

    :cond_2
    invoke-virtual {v2}, Ljava/nio/channels/SelectionKey;->cancel()V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    invoke-virtual {v0}, Ljava/nio/channels/SelectionKey;->cancel()V

    invoke-direct {p0}, Lcom/ss/cgpa/c;->g()V

    goto :goto_0
.end method


# virtual methods
.method public a(II)V
    .locals 0

    iput p1, p0, Lcom/ss/cgpa/c;->f:I

    iput p2, p0, Lcom/ss/cgpa/c;->g:I

    return-void
.end method

.method public b(II)V
    .locals 0

    iput p1, p0, Lcom/ss/cgpa/c;->d:I

    iput p2, p0, Lcom/ss/cgpa/c;->e:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/ss/cgpa/c;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ss/cgpa/c;->j()V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/cgpa/c;->l:Ljava/lang/String;

    return-void
.end method

.method public j()V
    .locals 3

    iget-boolean v0, p0, Lcom/ss/cgpa/c;->m:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/cgpa/c;->m:Z

    iget-object v0, p0, Lcom/ss/cgpa/c;->l:Ljava/lang/String;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/ss/cgpa/a;->a()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/ss/cgpa/c;->k()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/ss/cgpa/a;->b()V

    invoke-direct {p0}, Lcom/ss/cgpa/c;->g()V

    iget-object v0, p0, Lcom/ss/cgpa/c;->k:Lcom/ss/cgpa/DataClientHelp;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/ss/cgpa/BaseDataHelp;->close()V

    :cond_3
    return-void

    :cond_4
    :goto_0
    iget v0, p0, Lcom/ss/cgpa/c;->d:I

    invoke-virtual {p0, v0}, Lcom/ss/cgpa/a;->a(I)I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/ss/cgpa/c;->k:Lcom/ss/cgpa/DataClientHelp;

    invoke-virtual {v0}, Lcom/ss/cgpa/BaseDataHelp;->procWriteCgpMsg()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    invoke-virtual {v0}, Ljava/nio/channels/SelectionKey;->interestOps()I

    move-result v1

    or-int/lit8 v1, v1, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/channels/SelectionKey;->interestOps(I)Ljava/nio/channels/SelectionKey;

    goto :goto_0

    :cond_5
    if-gez v0, :cond_8

    invoke-virtual {p0}, Lcom/ss/cgpa/a;->b()V

    invoke-direct {p0}, Lcom/ss/cgpa/c;->g()V

    iget-object v0, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iput-object v1, p0, Lcom/ss/cgpa/c;->i:Ljava/nio/channels/SelectionKey;

    :cond_6
    iget-object v0, p0, Lcom/ss/cgpa/c;->k:Lcom/ss/cgpa/DataClientHelp;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/ss/cgpa/BaseDataHelp;->close()V

    iput-object v1, p0, Lcom/ss/cgpa/c;->k:Lcom/ss/cgpa/DataClientHelp;

    :cond_7
    return-void

    :cond_8
    invoke-virtual {p0}, Lcom/ss/cgpa/a;->c()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/channels/SelectionKey;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v1}, Ljava/nio/channels/SelectionKey;->isReadable()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p0, v1}, Lcom/ss/cgpa/a;->b(Ljava/nio/channels/SelectionKey;)Z

    move-result v2

    if-nez v2, :cond_a

    invoke-virtual {p0}, Lcom/ss/cgpa/a;->b()V

    goto :goto_0

    :cond_a
    invoke-virtual {v1}, Ljava/nio/channels/SelectionKey;->isValid()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Ljava/nio/channels/SelectionKey;->isWritable()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {p0, v1}, Lcom/ss/cgpa/a;->c(Ljava/nio/channels/SelectionKey;)Z

    goto :goto_1
.end method
