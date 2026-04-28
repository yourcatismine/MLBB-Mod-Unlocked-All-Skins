.class Lcom/moba/common/network/http/MyOkHttpWebRequest$2;
.super Ljava/lang/Object;
.source "HttpWebRequest.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/common/network/http/MyOkHttpWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;


# direct methods
.method constructor <init>(Lcom/moba/common/network/http/MyOkHttpWebRequest;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "begin, onFailure, call: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", exception: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance p1, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmUrl(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-virtual {p2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/moba/common/network/http/IWebResponse;->setMessage(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_1
    iget-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-virtual {p1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->end()V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 11

    const-string v0, "begin, request input close, Throwable: "

    const-string v1, "begin, callback output close, Throwable: "

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "begin, onResponse, call: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", response: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lokhttp3/Response;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result p1

    invoke-virtual {p2}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    iget-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v3

    const-string v4, ", message: "

    const-string v5, "begin, code: "

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v3}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    new-instance v3, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v6, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v7}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmUrl(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v6, v7}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-virtual {v3, v2}, Lcom/moba/common/network/http/IWebResponse;->setMessage(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v6}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v6

    if-eqz v6, :cond_a

    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz p2, :cond_4

    :try_start_1
    iget-object v7, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v7}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v7

    invoke-interface {v7, p1}, Lcom/moba/common/network/http/IAsyncCallback;->getOutputStream(I)Ljava/io/OutputStream;

    move-result-object v6

    if-eqz v6, :cond_4

    iget-object v7, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v7}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmBufferSize(Lcom/moba/common/network/http/MyOkHttpWebRequest;)I

    move-result v7

    new-array v7, v7, [B

    :goto_0
    invoke-virtual {p2, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_3

    const/4 v9, 0x0

    invoke-virtual {v6, v7, v9, v8}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_3
    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    iget-object v7, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v7}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v7

    if-eqz v7, :cond_4

    iget-object v7, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v7}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", outputStream: "

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v7, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v10, v6

    move-object v6, p2

    move-object p2, v10

    goto :goto_4

    :cond_4
    :goto_1
    if-eqz v6, :cond_5

    :try_start_2
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    if-eqz p2, :cond_7

    :try_start_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto/16 :goto_6

    :catchall_2
    move-exception p1

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result p2

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_3
    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :catchall_3
    move-exception p1

    move-object p2, v6

    :goto_4
    :try_start_4
    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "begin, read from request, Throwable: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    if-eqz p2, :cond_6

    :try_start_5
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p1

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result p2

    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_5
    if-eqz v6, :cond_7

    :try_start_6
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception p1

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result p2

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    :goto_6
    iget-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {p1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object p1

    invoke-interface {p1, v3}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    goto :goto_9

    :catchall_6
    move-exception p1

    if-eqz p2, :cond_8

    :try_start_7
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception p2

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_7
    if-eqz v6, :cond_9

    :try_start_8
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception p2

    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_8
    throw p1

    :cond_a
    :goto_9
    iget-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-virtual {p1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->end()V

    return-void
.end method
