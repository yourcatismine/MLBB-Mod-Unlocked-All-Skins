.class Lcom/moba/common/network/http/MyOkHttpWebRequest$1;
.super Lokhttp3/RequestBody;
.source "HttpWebRequest.java"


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

    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    return-void
.end method


# virtual methods
.method public contentType()Lokhttp3/MediaType;
    .locals 3

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "begin, callback contentType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v2}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmContentType(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmContentType(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 4

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/common/network/http/IAsyncCallback;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    :try_start_0
    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmBufferSize(Lcom/moba/common/network/http/MyOkHttpWebRequest;)I

    move-result v1

    new-array v1, v1, [B

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    :goto_1
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-interface {p1, v1, v3, v2}, Lokio/BufferedSink;->write([BII)Lokio/BufferedSink;

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Lokio/BufferedSink;->flush()V

    invoke-interface {p1}, Lokio/BufferedSink;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "begin, callback write to request, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;->this$0:Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-static {v0}, Lcom/moba/common/network/http/MyOkHttpWebRequest;->-$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "begin, callback input close, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_3
    return-void
.end method
