.class Lcom/moba/wifip2p/TransferClient$4;
.super Ljava/lang/Object;
.source "TransferClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferClient;->sendMergeFile(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private socket:Ljava/net/Socket;

.field final synthetic this$0:Lcom/moba/wifip2p/TransferClient;

.field final synthetic val$filesInfo:Ljava/lang/String;

.field final synthetic val$fromidx:I

.field final synthetic val$moduleIDs:Ljava/lang/String;

.field final synthetic val$toidx:I


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    iput-object p2, p0, Lcom/moba/wifip2p/TransferClient$4;->val$moduleIDs:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/wifip2p/TransferClient$4;->val$filesInfo:Ljava/lang/String;

    iput p4, p0, Lcom/moba/wifip2p/TransferClient$4;->val$fromidx:I

    iput p5, p0, Lcom/moba/wifip2p/TransferClient$4;->val$toidx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    return-void
.end method

.method private createConnection()Z
    .locals 6

    const-string v0, "createConnection err :"

    const/4 v1, 0x1

    :try_start_0
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    invoke-virtual {v2, v1}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Ljava/net/Socket;->setTrafficClass(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :try_start_2
    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v1, v4}, Ljava/net/Socket;->setPerformancePreferences(III)V

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetbufferSize(Lcom/moba/wifip2p/TransferClient;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/net/Socket;->setSendBufferSize(I)V

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetport(Lcom/moba/wifip2p/TransferClient;)I

    move-result v2

    iget-object v3, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetdiffPort(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    move-result v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v4}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetthreadCount(Lcom/moba/wifip2p/TransferClient;)I

    move-result v4

    rem-int/2addr v3, v4

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    new-instance v4, Ljava/net/InetSocketAddress;

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v5, v5, Lcom/moba/wifip2p/TransferClient;->remoteIP:Ljava/lang/String;

    invoke-direct {v4, v5, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x3a98

    invoke-virtual {v3, v4, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/moba/wifip2p/TransferClient$4;->createConnection()Z

    move-result v1

    :goto_0
    return v1

    :catchall_1
    nop

    goto :goto_2

    :catch_0
    move-exception v2

    const-wide/16 v3, 0x1f4

    :try_start_3
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    iget-object v3, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " remoteIP :"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferClient;->remoteIP:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$monLogReport(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-direct {p0}, Lcom/moba/wifip2p/TransferClient$4;->createConnection()Z

    move-result v1

    :goto_1
    return v1

    :goto_2
    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    invoke-direct {p0}, Lcom/moba/wifip2p/TransferClient$4;->createConnection()Z

    move-result v1

    :goto_3
    return v1
.end method


# virtual methods
.method public CheckFinish()V
    .locals 9

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetcheckComplete(Lcom/moba/wifip2p/TransferClient;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetdeltaCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v1}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgettotalCount(Lcom/moba/wifip2p/TransferClient;)I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetstartTime(Lcom/moba/wifip2p/TransferClient;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    :try_start_0
    invoke-direct {p0}, Lcom/moba/wifip2p/TransferClient$4;->createConnection()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/io/DataOutputStream;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-string v3, "p2pfinish%.2f;%.2f"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v5}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgettotalBytes(Lcom/moba/wifip2p/TransferClient;)J

    move-result-wide v5

    const-wide/32 v7, 0x100000

    div-long/2addr v5, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    long-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v0

    :try_start_1
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$monStateChange(Lcom/moba/wifip2p/TransferClient;Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public run()V
    .locals 11

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferClient$4;->createConnection()Z

    move-result v0

    if-eqz v0, :cond_5

    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetstartTime(Lcom/moba/wifip2p/TransferClient;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputstartTime(Lcom/moba/wifip2p/TransferClient;J)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetstartTime(Lcom/moba/wifip2p/TransferClient;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputlastTime(Lcom/moba/wifip2p/TransferClient;J)V

    :cond_0
    new-instance v0, Ljava/io/DataOutputStream;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->val$moduleIDs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "###:###"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->val$filesInfo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    iget v1, p0, Lcom/moba/wifip2p/TransferClient$4;->val$fromidx:I

    :goto_0
    iget v2, p0, Lcom/moba/wifip2p/TransferClient$4;->val$toidx:I

    const/4 v3, 0x0

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/moba/wifip2p/TransferClient;->persistentDataPath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/DataInputStream;

    new-instance v5, Ljava/io/BufferedInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iget-object v4, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v4}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetcacheSize(Lcom/moba/wifip2p/TransferClient;)I

    move-result v4

    new-array v4, v4, [B

    :goto_1
    invoke-virtual {v2, v4}, Ljava/io/DataInputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    invoke-virtual {v0, v4, v3, v5}, Ljava/io/DataOutputStream;->write([BII)V

    iget-object v6, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v6}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetdeltaBytes(Lcom/moba/wifip2p/TransferClient;)J

    move-result-wide v7

    int-to-long v9, v5

    add-long/2addr v7, v9

    invoke-static {v6, v7, v8}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputdeltaBytes(Lcom/moba/wifip2p/TransferClient;J)V

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v5}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgettransBytes(Lcom/moba/wifip2p/TransferClient;)J

    move-result-wide v6

    add-long/2addr v6, v9

    invoke-static {v5, v6, v7}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputtransBytes(Lcom/moba/wifip2p/TransferClient;J)V

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v5}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$monProgress(Lcom/moba/wifip2p/TransferClient;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgeterrorCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_1
    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "send err :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$monLogReport(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v1}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgeterrorCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetthreadCount(Lcom/moba/wifip2p/TransferClient;)I

    move-result v2

    if-ge v1, v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "reset"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->TransferError:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$monStateChange(Lcom/moba/wifip2p/TransferClient;Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetdeltaCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferClient$4;->CheckFinish()V

    goto :goto_3

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient$4;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v1}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetdeltaCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferClient$4;->CheckFinish()V

    throw v0

    :cond_5
    :goto_3
    return-void
.end method
