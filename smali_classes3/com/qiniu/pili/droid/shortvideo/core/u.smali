.class public Lcom/qiniu/pili/droid/shortvideo/core/u;
.super Ljava/lang/Object;
.source "ZeusManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/u$c;,
        Lcom/qiniu/pili/droid/shortvideo/core/u$d;
    }
.end annotation


# static fields
.field private static e:Z = true


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

.field private c:J

.field private d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->c:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->d:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/u;)Lcom/qiniu/pili/droid/shortvideo/core/u$d;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    return-object p0
.end method

.method private a(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_3

    :catch_0
    move-exception p1

    move-object v1, v2

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    :goto_1
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :goto_3
    if-eqz v1, :cond_2

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_4
    goto :goto_6

    :goto_5
    throw p1

    :goto_6
    goto :goto_5
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/u;Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->d(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->d:Ljava/util/ArrayList;

    const-string v3, "id"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private a(Z)V
    .locals 0

    sput-boolean p1, Lcom/qiniu/pili/droid/shortvideo/core/u;->e:Z

    return-void
.end method

.method private b(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/k;->j(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method private b()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->c:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    if-eq v2, v3, :cond_0

    const-wide/32 v2, 0x36ee80

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    :cond_0
    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    sget-object v3, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    if-ne v2, v3, :cond_2

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-ltz v5, :cond_3

    if-eqz v2, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    return-void
.end method

.method private b(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->c:J

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    if-eqz v0, :cond_1

    const-string v1, "ShortVideo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-wide v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->c:J

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "ts"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/u$a;

    invoke-direct {v1, p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/u;Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    const-string v1, "ShortVideo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string v1, "feature"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static c()Lcom/qiniu/pili/droid/shortvideo/core/u;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/u;

    return-object v0
.end method

.method private c(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/u$b;

    invoke-direct {v1, p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/u;Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private d(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/u/h;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://shortvideo.qiniuapi.com/v1/zeus?appid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    const-string v1, "GET"

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_2

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    iput-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Ljava/io/InputStream;)Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/16 v0, 0x191

    if-ne v1, v0, :cond_3

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    :goto_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(I)V

    :cond_4
    if-eqz p1, :cond_6

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    if-eqz p1, :cond_5

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    :cond_5
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_6
    :goto_1
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)V
    .locals 6

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    if-nez v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->a:Landroid/content/Context;

    const-string v1, "ShortVideo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string/jumbo v1, "ts"

    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "feature"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1}, Ljava/lang/String;-><init>([B)V

    invoke-static {v4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->c:J

    :cond_1
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    invoke-direct {p0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Ljava/lang/String;)V

    :cond_2
    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/c;->a:[Ljava/lang/String;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v5

    invoke-direct {v5, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object p1

    invoke-direct {p1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Z)V

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    return-void
.end method

.method public a()Z
    .locals 3

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/core/u;->e:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    if-eq v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z
    .locals 4

    sget-boolean v0, Lcom/qiniu/pili/droid/shortvideo/core/u;->e:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->b()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    if-ne v0, v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/b;->a()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    :cond_2
    :goto_0
    if-nez v1, :cond_3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->e:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "no authorized feature : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " status : "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "ZeusManager"

    invoke-virtual {v0, v2, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return v1
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;)Z

    move-result p1

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    const/16 v0, 0x8

    invoke-interface {p2, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    :cond_0
    return p1
.end method
