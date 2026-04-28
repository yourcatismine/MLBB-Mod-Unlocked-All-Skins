.class Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;
.super Ljava/lang/Object;
.source "HttpWebRequest.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;


# direct methods
.method constructor <init>(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    const-string v0, "POST"

    const-string v1, "begin, request input close, Throwable: "

    const-string v2, "begin, callback output close, Throwable: "

    const-string v3, "begin, callback input close, Throwable: "

    const-string v4, "begin, request output close, Throwable: "

    const/4 v5, -0x1

    :try_start_0
    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmIsCancelled(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "begin, cancelled before connect"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cancelled before connect"

    invoke-direct {v0, v1, v2}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0, v7}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fputmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;Lcom/moba/common/network/http/IAsyncCallback;)V

    return-void

    :cond_2
    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    iget-object v8, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v8}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    :cond_3
    iget-object v8, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v8}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v8

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->connect()V

    iget-object v8, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v8}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmIsCancelled(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-eqz v8, :cond_6

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "begin, cancelled after connect"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    if-eqz v0, :cond_5

    new-instance v0, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cancelled after connect"

    invoke-direct {v0, v1, v2}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_5
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-virtual {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->end()V

    return-void

    :cond_6
    invoke-virtual {v6, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_13

    if-eqz v0, :cond_10

    :try_start_1
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/common/network/http/IAsyncCallback;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v0, :cond_a

    :try_start_2
    iget-object v8, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v8}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v8

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v8, :cond_9

    :try_start_3
    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmBufferSize(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)I

    move-result v9

    new-array v9, v9, [B

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    const/4 v10, 0x0

    :cond_7
    :goto_0
    invoke-virtual {v0, v9}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-eq v11, v5, :cond_8

    invoke-virtual {v8, v9, v6, v11}, Ljava/io/OutputStream;->write([BII)V

    iget-object v12, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v12}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v12

    if-eqz v12, :cond_7

    add-int/2addr v10, v11

    iget-object v12, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v12}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "begin, request output write len: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", totalLen: "

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_8
    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V

    goto :goto_1

    :cond_9
    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v9

    if-eqz v9, :cond_b

    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "begin, request output write null"

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v9

    goto :goto_4

    :catchall_1
    move-exception v9

    move-object v8, v7

    goto :goto_4

    :cond_a
    move-object v8, v7

    :cond_b
    :goto_1
    if-eqz v8, :cond_c

    :try_start_4
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v8

    :try_start_5
    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v9

    if-eqz v9, :cond_c

    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_13

    :cond_c
    :goto_2
    if-eqz v0, :cond_10

    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto/16 :goto_8

    :catchall_3
    move-exception v0

    :try_start_7
    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v4

    if-eqz v4, :cond_10

    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_13

    goto/16 :goto_8

    :catchall_4
    move-exception v9

    move-object v0, v7

    move-object v8, v0

    :goto_4
    :try_start_8
    iget-object v10, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v10}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "begin, write to request, Throwable: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    if-eqz v8, :cond_d

    :try_start_9
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v8

    :try_start_a
    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v9

    if-eqz v9, :cond_d

    iget-object v9, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v9}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_13

    :cond_d
    :goto_5
    if-eqz v0, :cond_10

    :try_start_b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto/16 :goto_8

    :catchall_6
    move-exception v0

    :try_start_c
    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v4

    if-eqz v4, :cond_10

    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_13

    goto :goto_3

    :catchall_7
    move-exception v1

    if-eqz v8, :cond_e

    :try_start_d
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    goto :goto_6

    :catchall_8
    move-exception v2

    :try_start_e
    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v6

    if-eqz v6, :cond_e

    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_13

    :cond_e
    :goto_6
    if-eqz v0, :cond_f

    :try_start_f
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    goto :goto_7

    :catchall_9
    move-exception v0

    :try_start_10
    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    :goto_7
    throw v1

    :cond_10
    :goto_8
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_11

    const-string v3, ""

    :cond_11
    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_13

    const-string v8, ", message: "

    const-string v9, "begin, code: "

    if-eqz v4, :cond_12

    :try_start_11
    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    new-instance v4, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v10, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v10}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v11}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmUrl(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v4, v10, v11}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-virtual {v4, v3}, Lcom/moba/common/network/http/IWebResponse;->setMessage(Ljava/lang/String;)V

    iget-object v10, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v10}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v10
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_13

    if-eqz v10, :cond_1a

    :try_start_12
    iget-object v10, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v10}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;

    move-result-object v10

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    if-eqz v10, :cond_14

    :try_start_13
    iget-object v11, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v11}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v11

    invoke-interface {v11, v0}, Lcom/moba/common/network/http/IAsyncCallback;->getOutputStream(I)Ljava/io/OutputStream;

    move-result-object v7

    if-eqz v7, :cond_14

    iget-object v11, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v11}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmBufferSize(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)I

    move-result v11

    new-array v11, v11, [B

    :goto_9
    invoke-virtual {v10, v11}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-eq v12, v5, :cond_13

    invoke-virtual {v7, v11, v6, v12}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_9

    :cond_13
    invoke-virtual {v7}, Ljava/io/OutputStream;->flush()V

    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v6

    if-eqz v6, :cond_14

    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", outputStream: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    goto :goto_a

    :catchall_a
    move-exception v0

    move-object v3, v7

    move-object v7, v10

    goto :goto_d

    :cond_14
    :goto_a
    if-eqz v7, :cond_15

    :try_start_14
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    goto :goto_b

    :catchall_b
    move-exception v0

    :try_start_15
    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v3

    if-eqz v3, :cond_15

    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_13

    :cond_15
    :goto_b
    if-eqz v10, :cond_17

    :try_start_16
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    goto/16 :goto_f

    :catchall_c
    move-exception v0

    :try_start_17
    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_13

    goto/16 :goto_f

    :catchall_d
    move-exception v0

    move-object v3, v7

    :goto_d
    :try_start_18
    iget-object v6, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "begin, read from request, Throwable: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_10

    if-eqz v3, :cond_16

    :try_start_19
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    goto :goto_e

    :catchall_e
    move-exception v0

    :try_start_1a
    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v3

    if-eqz v3, :cond_16

    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_13

    :cond_16
    :goto_e
    if-eqz v7, :cond_17

    :try_start_1b
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_f

    goto :goto_f

    :catchall_f
    move-exception v0

    :try_start_1c
    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v2

    if-eqz v2, :cond_17

    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_17
    :goto_f
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0, v4}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_13

    goto :goto_12

    :catchall_10
    move-exception v0

    if-eqz v3, :cond_18

    :try_start_1d
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_11

    goto :goto_10

    :catchall_11
    move-exception v3

    :try_start_1e
    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v4

    if-eqz v4, :cond_18

    iget-object v4, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v4}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_13

    :cond_18
    :goto_10
    if-eqz v7, :cond_19

    :try_start_1f
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_12

    goto :goto_11

    :catchall_12
    move-exception v2

    :try_start_20
    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    :goto_11
    throw v0

    :cond_1a
    :goto_12
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-virtual {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->end()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_13

    goto :goto_13

    :catchall_13
    move-exception v0

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "begin, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v1

    if-eqz v1, :cond_1b

    new-instance v1, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;->this$0:Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_1b
    :goto_13
    return-void
.end method
