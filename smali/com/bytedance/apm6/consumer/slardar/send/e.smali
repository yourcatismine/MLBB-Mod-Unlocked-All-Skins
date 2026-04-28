.class public Lcom/bytedance/apm6/consumer/slardar/send/e;
.super Ljava/lang/Object;
.source "NetworkSender.java"


# static fields
.field private static final a:Ljava/lang/String; = "message"

.field private static final b:Ljava/lang/String; = "success"

.field private static final c:Ljava/lang/String; = "drop data"

.field private static final d:Ljava/lang/String; = "redirect"

.field private static final e:Ljava/lang/String; = "delay"

.field private static final f:Ljava/lang/String; = "x-tt-logid"

.field private static final g:I = 0x80

.field private static m:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/bytedance/apm6/consumer/slardar/send/f;",
            "Lcom/bytedance/apm6/consumer/slardar/send/e;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private h:Ljava/lang/String;

.field private volatile i:Z

.field private j:I

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/Boolean;

.field private n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/e;->m:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>(Lcom/bytedance/apm6/consumer/slardar/send/f;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->k:Ljava/lang/String;

    invoke-interface {p1}, Lcom/bytedance/apm6/consumer/slardar/send/f;->getUrls()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->n:Ljava/util/List;

    return-void
.end method

.method private a(Ljava/lang/String;[B)Lcom/bytedance/apm6/service/http/a;
    .locals 6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getUrlParams()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    const-string v2, "Accept-Encoding"

    const-string v3, "gzip"

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    array-length v2, p2

    const/16 v4, 0x80

    if-le v2, v4, :cond_0

    invoke-direct {p0, p2}, Lcom/bytedance/apm6/consumer/slardar/send/e;->b([B)[B

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v4, "Content-Encoding"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    if-nez v2, :cond_2

    move-object v2, p2

    :cond_2
    const-string v3, "application/json; charset=utf-8"

    const-string v4, "Content-Type"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/apm6/consumer/slardar/send/c;->k()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-direct {p0, v2}, Lcom/bytedance/apm6/consumer/slardar/send/e;->c([B)[B

    move-result-object v2

    if-eqz v2, :cond_6

    const-string v3, "tt_data"

    const-string v5, "a"

    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/bytedance/apm6/util/m;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "application/octet-stream;tt-data=a"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "before encrypt url:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-direct {p0, p1, v1}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    move-object p1, v3

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "after encrypt url:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-static {v1}, Lcom/bytedance/apm6/util/g;->listToMap(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    goto :goto_1

    :cond_6
    invoke-static {p1, v1}, Lcom/bytedance/apm6/util/m;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_7
    invoke-static {p1, v1}, Lcom/bytedance/apm6/util/m;->addParamsToURL(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    const-string v1, "Version-Code"

    const-string v3, "1"

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v2, :cond_8

    goto :goto_2

    :cond_8
    move-object p2, v2

    :goto_2
    new-instance v1, Lcom/bytedance/apm6/service/http/a;

    invoke-direct {v1, p1, v0, p2}, Lcom/bytedance/apm6/service/http/a;-><init>(Ljava/lang/String;Ljava/util/Map;[B)V

    return-object v1
.end method

.method private a()Ljava/lang/String;
    .locals 5

    const-string v0, "https://"

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->n:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->h:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->h:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    return-object v2

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->k:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->k:Ljava/lang/String;

    return-object v0

    :cond_2
    iget-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->i:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->j:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->j:I

    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->j:I

    if-le v0, v2, :cond_4

    if-ltz v2, :cond_4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_4
    iput v3, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->j:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method private a(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-class v0, Lcom/bytedance/apm6/service/encrypt/a;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/service/encrypt/a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/apm6/service/encrypt/a;->tryEncryptRequest(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a([BLjava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    const-string v2, "AES"

    invoke-direct {v0, p2, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p2, "AES/ECB/NoPadding"

    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2

    const/4 v2, 0x2

    invoke-virtual {p2, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/util/Base64;->decode([BI)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "$"

    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/4 v2, -0x1

    if-eq p1, v2, :cond_1

    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object p2

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_2

    sget-object p2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v0, "decodeData"

    invoke-static {p2, v0, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-object v1
.end method

.method private a(Lcom/bytedance/services/apm/api/d;)Lorg/json/JSONObject;
    .locals 7

    const-string v0, "success"

    const-string v1, "message"

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getResponseBytes()[B

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "ran"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v4, "Ran"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    move-object v4, v2

    :cond_1
    :goto_0
    :try_start_1
    const-string p1, "data"

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {p0, p1, v4}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/2addr v6, p1

    goto :goto_1

    :cond_2
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {v4, p1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :cond_3
    :goto_1
    invoke-direct {p0, v3}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a(Lorg/json/JSONObject;)V

    if-nez v6, :cond_4

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p1

    :cond_4
    return-object v3

    :catchall_0
    :try_start_2
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catch_0
    return-object v2
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 1

    invoke-static {p1}, Lcom/bytedance/apm6/util/f;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "configs"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm6/util/f;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-class v0, Lcom/bytedance/apm6/consumer/slardar/h;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/consumer/slardar/h;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lcom/bytedance/apm6/consumer/slardar/h;->onResponse(Lorg/json/JSONObject;)V

    :cond_2
    return-void
.end method

.method private b([B)[B
    .locals 3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x2000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v2, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2, p1}, Ljava/util/zip/GZIPOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v2}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    invoke-static {v1}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    throw p1

    :catch_0
    move-object v2, v1

    :catch_1
    invoke-static {v2}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    return-object v1
.end method

.method private c([B)[B
    .locals 1

    const-class v0, Lcom/bytedance/services/apm/api/e;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/apm/api/e;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/services/apm/api/e;->encrypt([B)[B

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static getInstance(Lcom/bytedance/apm6/consumer/slardar/send/f;)Lcom/bytedance/apm6/consumer/slardar/send/e;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/e;->m:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/e;->m:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm6/consumer/slardar/send/e;

    return-object p0

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/e;->m:Ljava/util/HashMap;

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/send/e;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/send/e;-><init>(Lcom/bytedance/apm6/consumer/slardar/send/f;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/e;->m:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm6/consumer/slardar/send/e;

    return-object p0
.end method


# virtual methods
.method a([B)Z
    .locals 11

    const-string v0, "responseMessage:"

    const-string v1, "http result:"

    const-string v2, "sendLog createRequest: origin Bytes="

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz p1, :cond_10

    array-length v5, p1

    if-nez v5, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v5, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6, p1}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a(Ljava/lang/String;[B)Lcom/bytedance/apm6/service/http/a;

    move-result-object v7

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v8

    if-eqz v8, :cond_1

    sget-object v8, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p1

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " compressed Bytes="

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v7, Lcom/bytedance/apm6/service/http/a;->data:[B

    array-length v2, v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " url="

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v7, Lcom/bytedance/apm6/service/http/a;->url:Ljava/lang/String;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " headers="

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v7, Lcom/bytedance/apm6/service/http/a;->headerMap:Ljava/util/Map;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " body:"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Lorg/json/JSONObject;

    new-instance v10, Ljava/lang/String;

    invoke-direct {v10, p1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v2, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object p1, v7, Lcom/bytedance/apm6/service/http/a;->url:Ljava/lang/String;

    iget-object v2, v7, Lcom/bytedance/apm6/service/http/a;->headerMap:Ljava/util/Map;

    iget-object v7, v7, Lcom/bytedance/apm6/service/http/a;->data:[B

    invoke-static {p1, v2, v7}, Lcom/bytedance/apm6/foundation/context/a;->doPost(Ljava/lang/String;Ljava/util/Map;[B)Lcom/bytedance/services/apm/api/d;

    move-result-object p1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_2

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getStatusCode()I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " header:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->h:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->k:Ljava/lang/String;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getStatusCode()I

    move-result v1

    if-gtz v1, :cond_4

    goto/16 :goto_4

    :cond_4
    iput-boolean v5, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->i:Z

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getStatusCode()I

    move-result v1

    const/16 v2, 0x1f4

    if-gt v2, v1, :cond_6

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getStatusCode()I

    move-result v1

    const/16 v2, 0x258

    if-gt v1, v2, :cond_6

    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/send/c;->a()V

    :cond_5
    iput-object v4, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;

    return v5

    :cond_6
    invoke-direct {p0, p1}, Lcom/bytedance/apm6/consumer/slardar/send/e;->a(Lcom/bytedance/services/apm/api/d;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getStatusCode()I

    move-result v2

    const/16 v7, 0xc8

    if-eq v2, v7, :cond_7

    goto/16 :goto_3

    :cond_7
    const-string v2, "message"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, "redirect"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "delay"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v1, "success"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->c()V

    iput-object v6, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->k:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;

    const/4 v1, 0x0

    goto :goto_1

    :cond_8
    iput-object v4, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;

    const-string v1, "drop data"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_9

    sget-object v3, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    const/4 v3, 0x0

    :goto_1
    iput-object v7, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->h:Ljava/lang/String;

    const-wide/16 v6, 0x0

    cmp-long v0, v8, v6

    if-lez v0, :cond_a

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v0

    invoke-virtual {v0, v8, v9}, Lcom/bytedance/apm6/consumer/slardar/send/c;->a(J)V

    :cond_a
    if-eqz v1, :cond_c

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->e()V

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/b;->a()Lcom/bytedance/apm6/consumer/slardar/send/b;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object p1

    const-string/jumbo v1, "x-tt-logid"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/consumer/slardar/send/b;->a(Ljava/lang/String;)V

    :cond_b
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/b;->a()Lcom/bytedance/apm6/consumer/slardar/send/b;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/send/b;->a(J)V

    goto :goto_2

    :cond_c
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/send/c;->f()V

    :goto_2
    return v3

    :cond_d
    :goto_3
    iput-object v4, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;

    return v5

    :cond_e
    :goto_4
    iput-boolean v3, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->i:Z

    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_f

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/send/c;->b()V

    :cond_f
    iput-object v4, p0, Lcom/bytedance/apm6/consumer/slardar/send/e;->l:Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v5

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v1, "sendLog failed."

    invoke-static {v0, v1, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v5

    :cond_10
    :goto_5
    return v3
.end method
