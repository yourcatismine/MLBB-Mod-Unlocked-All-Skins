.class Lcom/moba/common/network/http/MyOkHttpWebRequest;
.super Ljava/lang/Object;
.source "HttpWebRequest.java"

# interfaces
.implements Lcom/moba/common/network/http/IWebRequest;


# static fields
.field private static final TAG:Ljava/lang/String; = "MyOkHttpWebRequest"


# instance fields
.field private mBufferSize:I

.field private mBuilder:Lokhttp3/OkHttpClient$Builder;

.field private mCall:Lokhttp3/Call;

.field private mCallback:Lcom/moba/common/network/http/IAsyncCallback;

.field private mClient:Lokhttp3/OkHttpClient;

.field private mContentLengthLong:J

.field private mContentType:Ljava/lang/String;

.field private mHeaders:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mLoggable:Z

.field private mMethod:Ljava/lang/String;

.field private mTag:Ljava/lang/String;

.field private mUrl:Ljava/lang/String;

.field private mUseCaches:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmBufferSize(Lcom/moba/common/network/http/MyOkHttpWebRequest;)I
    .locals 0

    iget p0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBufferSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContentType(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentType:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTag(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUrl(Lcom/moba/common/network/http/MyOkHttpWebRequest;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUrl:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    invoke-direct {p0, v0, p1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    const-string v1, "MyOkHttpWebRequest"

    iput-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v2, ""

    iput-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUrl:Ljava/lang/String;

    const/16 v3, 0x1000

    iput v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBufferSize:I

    const-string v3, "GET"

    iput-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mMethod:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUseCaches:Z

    iput-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentType:Ljava/lang/String;

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentLengthLong:J

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mHeaders:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mClient:Lokhttp3/OkHttpClient;

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    if-nez p1, :cond_0

    move-object p1, v2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUrl:Ljava/lang/String;

    new-instance p1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {p1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addHeader, key: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mHeaders:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public begin(Lcom/moba/common/network/http/IAsyncCallback;)V
    .locals 12

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mClient:Lokhttp3/OkHttpClient;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mClient:Lokhttp3/OkHttpClient;

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    if-eqz v0, :cond_2

    iget-boolean p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v0, "begin, call..."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUrl:Ljava/lang/String;

    const/4 v1, -0x1

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_6

    :cond_3
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mMethod:Ljava/lang/String;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_5

    :cond_4
    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    :try_start_0
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mHeaders:Ljava/util/HashMap;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v4, :cond_5

    if-eqz v3, :cond_5

    invoke-virtual {v0, v4, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_6
    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mMethod:Ljava/lang/String;

    const-string v3, "POST"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentType:Ljava/lang/String;

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v4, "application/json"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v2, ""

    iget-object v4, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    if-eqz v4, :cond_7

    invoke-interface {v4}, Lcom/moba/common/network/http/IAsyncCallback;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_7
    if-eqz v3, :cond_a

    :try_start_1
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iget v5, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBufferSize:I

    new-array v5, v5, [B

    invoke-virtual {v3}, Ljava/io/InputStream;->reset()V

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_8
    :goto_1
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-eq v8, v1, :cond_9

    invoke-virtual {v4, v5, v6, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    iget-boolean v9, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v9, :cond_8

    add-int/2addr v7, v8

    iget-object v9, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "begin, callback input write len: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", totalLen: "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_9
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->flush()V

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v3

    :try_start_2
    iget-boolean v4, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v4, :cond_a

    iget-object v4, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "begin, callback input write Throwable: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_2
    iget-boolean v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "begin, callback input json length: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", content: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    iget-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentType:Ljava/lang/String;

    invoke-static {v3}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    invoke-static {v3, v2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v3

    goto :goto_3

    :cond_c
    new-instance v3, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;

    invoke-direct {v3, p0}, Lcom/moba/common/network/http/MyOkHttpWebRequest$1;-><init>(Lcom/moba/common/network/http/MyOkHttpWebRequest;)V

    :cond_d
    :goto_3
    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mMethod:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v2, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "begin, call: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    new-instance v2, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;

    invoke-direct {v2, p0}, Lcom/moba/common/network/http/MyOkHttpWebRequest$2;-><init>(Lcom/moba/common/network/http/MyOkHttpWebRequest;)V

    invoke-interface {v0, v2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "begin, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_f

    new-instance v2, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v3, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Throwable: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-interface {p1, v2}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_f
    :goto_4
    return-void

    :cond_10
    :goto_5
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v2, "begin, method null or empty"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_11

    new-instance v0, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v3, "method null or empty"

    invoke-direct {v0, v2, v3}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-interface {p1, v0}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_11
    return-void

    :cond_12
    :goto_6
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v2, "begin, url null or empty"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_13

    new-instance v0, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v2, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v3, "url null or empty"

    invoke-direct {v0, v2, v3}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-interface {p1, v0}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_13
    return-void
.end method

.method public cancel()V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v1, "cancel..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    :cond_1
    return-void
.end method

.method public end()V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    const-string v1, "end"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lokhttp3/Call;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    invoke-interface {v1}, Lokhttp3/Call;->cancel()V

    iput-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mCall:Lokhttp3/Call;

    :cond_1
    return-void
.end method

.method public setBufferSize(I)V
    .locals 3

    if-gtz p1, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setBufferSize, value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " <= 0, current: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBufferSize:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setBufferSize: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iput p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBufferSize:I

    return-void
.end method

.method public setConnectTimeoutMS(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setConnectTimeoutMS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    int-to-long v1, p1

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    return-void
.end method

.method public setContentLengthLong(J)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setContentLengthLong: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-wide p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentLengthLong:J

    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setContentType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mContentType:Ljava/lang/String;

    return-void
.end method

.method public setInstanceFollowRedirects(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setInstanceFollowRedirects: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    return-void
.end method

.method public setLoggable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    return-void
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMethod: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mMethod:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public setReadTimeoutMS(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setReadTimeoutMS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    int-to-long v1, p1

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    return-void
.end method

.method public setUseCaches(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setUseCaches: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-boolean p1, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mUseCaches:Z

    return-void
.end method

.method public setWriteTimeoutMS(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setWriteTimeoutMS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyOkHttpWebRequest;->mBuilder:Lokhttp3/OkHttpClient$Builder;

    int-to-long v1, p1

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    return-void
.end method
