.class public Lcom/bytedance/crash/upload/g;
.super Ljava/lang/Object;
.source "CrashUploader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/upload/g$b;,
        Lcom/bytedance/crash/upload/g$a;
    }
.end annotation


# static fields
.field private static final a:I = 0x200000

.field private static final b:I = 0x2000

.field private static final c:Ljava/lang/String; = "application/octet-stream;tt-data=a"

.field private static final d:Ljava/lang/String; = "application/json; charset=utf-8"

.field private static final e:Ljava/lang/String; = "gzip"

.field private static final f:Ljava/lang/String; = "deflate"

.field private static final g:Ljava/lang/String; = "tt_data=a"

.field private static final h:Ljava/lang/String; = "POST"

.field private static final i:Ljava/lang/String; = "GET"

.field private static final j:I = 0x80

.field private static final k:Ljava/lang/String; = "crash"

.field private static final l:Ljava/lang/String; = "alog"

.field private static m:Lcom/bytedance/crash/upload/k; = null

.field private static final n:Z = true

.field private static o:Lcom/bytedance/crash/upload/r;

.field public static sIsMiui:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(JLjava/lang/String;[BLcom/bytedance/crash/upload/g$a;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result p0

    const/16 p1, 0xc9

    if-eqz p0, :cond_0

    new-instance p0, Lcom/bytedance/crash/upload/p;

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_0
    if-nez p2, :cond_1

    new-instance p0, Lcom/bytedance/crash/upload/p;

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_1
    if-nez p3, :cond_2

    const/4 p0, 0x0

    new-array p3, p0, [B

    :cond_2
    array-length p0, p3

    sget-object p1, Lcom/bytedance/crash/upload/g$a;->GZIP:Lcom/bytedance/crash/upload/g$a;

    const/16 v0, 0x80

    if-ne p1, p4, :cond_3

    if-le p0, v0, :cond_3

    invoke-static {p3}, Lcom/bytedance/crash/upload/g;->b([B)[B

    move-result-object p3

    const-string p0, "gzip"

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/bytedance/crash/upload/g$a;->DEFLATER:Lcom/bytedance/crash/upload/g$a;

    if-ne p1, p4, :cond_4

    if-le p0, v0, :cond_4

    invoke-static {p3}, Lcom/bytedance/crash/upload/g;->a([B)[B

    move-result-object p3

    const-string p0, "deflate"

    goto :goto_0

    :cond_4
    const/4 p0, 0x0

    :goto_0
    move-object v3, p0

    move-object v1, p3

    if-nez v1, :cond_5

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xca

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_5
    if-eqz p6, :cond_9

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/ConfigManager;->getEncryptImpl()Lcom/bytedance/crash/IEncrypt;

    move-result-object p0

    invoke-interface {p0, v1}, Lcom/bytedance/crash/IEncrypt;->encrypt([B)[B

    move-result-object p0

    if-eqz p0, :cond_8

    new-instance p1, Ljava/net/URL;

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "?"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_7

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_6
    const-string p1, "&"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_7

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_7
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "tt_data=a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p5, "application/octet-stream;tt-data=a"

    move-object v1, p0

    :cond_8
    move-object v0, p2

    move-object v2, p5

    const-string v4, "POST"

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/upload/g;->b(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0

    :cond_9
    const-string v4, "POST"

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p2

    move-object v2, p5

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/upload/g;->b(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static varargs a(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0, p1, p2, p3}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static varargs a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;
    .locals 10

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xc9

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_0
    :try_start_0
    const-string v0, "have_dump=true&encrypt=true"

    invoke-static {p1, v0}, Lcom/bytedance/crash/upload/g;->urlAppendParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "POST"

    const-string v2, "multipart/form-data"

    const-string v3, "gzip"

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v4, p1

    move-object v5, p2

    move-object v7, p3

    move-object v9, p4

    invoke-static/range {v1 .. v9}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xd4

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_1
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xd5

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_2
    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xd6

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_3
    new-instance v0, Lcom/bytedance/crash/upload/m;

    const-string v1, "UTF-8"

    const/4 v2, 0x1

    invoke-direct {v0, p1, v1, v2}, Lcom/bytedance/crash/upload/m;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "json"

    invoke-virtual {v0, p1, p2, v2}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "file"

    invoke-virtual {v0, p1, p4}, Lcom/bytedance/crash/upload/m;->addFilePartAsZip(Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)V

    if-eqz p3, :cond_4

    const-string p1, "minidmp"

    invoke-virtual {v0, p1, p3}, Lcom/bytedance/crash/upload/m;->addFilePart(Ljava/lang/String;Ljava/io/File;)V

    :cond_4
    invoke-virtual {v0, p0}, Lcom/bytedance/crash/upload/m;->b(Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "err upload crash log "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xcf

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;
    .locals 8

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/32 v1, 0x200000

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    sget-object v5, Lcom/bytedance/crash/upload/g$a;->GZIP:Lcom/bytedance/crash/upload/g$a;

    const-string v6, "application/json; charset=utf-8"

    move-object v3, p0

    move v7, p2

    invoke-static/range {v1 .. v7}, Lcom/bytedance/crash/upload/g;->a(JLjava/lang/String;[BLcom/bytedance/crash/upload/g$a;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 p1, 0xc9

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/p;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    new-instance p1, Lcom/bytedance/crash/upload/p;

    const/16 p2, 0xcf

    invoke-direct {p1, p2, p0}, Lcom/bytedance/crash/upload/p;-><init>(ILjava/lang/Throwable;)V

    return-object p1
.end method

.method private static a(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/bytedance/crash/upload/g;->b(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static a()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getEventUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "aid"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string p1, "UTF-8"

    :goto_0
    invoke-static {p0, p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 5

    const-string v0, "UTF-8"

    invoke-static {p0}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "?"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :try_start_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "&"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :catch_0
    :cond_5
    :goto_1
    return-object p0
.end method

.method public static a(Lcom/bytedance/crash/upload/r;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/upload/g;->o:Lcom/bytedance/crash/upload/r;

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z
    .locals 10

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "POST"

    const-string v2, "multipart/form-data"

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    new-array v9, v0, [Lcom/bytedance/crash/util/m$b;

    move-object v4, p0

    move-object v5, p2

    move-object v7, p3

    invoke-static/range {v1 .. v9}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-static {p1}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    cmp-long v6, v1, v3

    if-eqz v6, :cond_1

    return v5

    :cond_1
    new-instance v1, Lcom/bytedance/crash/upload/m;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2, v0}, Lcom/bytedance/crash/upload/m;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p0, "data"

    invoke-virtual {v1, p0, p2}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "header"

    invoke-virtual {v1, p0, p1}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "file"

    new-array p1, v5, [Lcom/bytedance/crash/util/m$b;

    new-instance p2, Lcom/bytedance/crash/util/m$b;

    invoke-direct {p2, p3, v5}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object p2, p1, v0

    invoke-virtual {v1, p0, p1}, Lcom/bytedance/crash/upload/m;->addFilePartAsZip(Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)V

    const-string p0, "custom_zip"

    invoke-virtual {v1, p0}, Lcom/bytedance/crash/upload/m;->b(Ljava/lang/String;)Lcom/bytedance/crash/upload/p;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v5

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return v0
.end method

.method private static varargs a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[",
            "Lcom/bytedance/crash/util/m$b;",
            ")Z"
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    move-object/from16 v3, p8

    sget-object v4, Lcom/bytedance/crash/upload/g;->o:Lcom/bytedance/crash/upload/r;

    if-eqz v4, :cond_8

    const-string v4, "POST"

    move-object v5, p0

    if-ne v5, v4, :cond_8

    :try_start_0
    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    if-eqz p6, :cond_0

    invoke-virtual/range {p6 .. p6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz p7, :cond_1

    invoke-interface/range {p7 .. p7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    if-eqz v3, :cond_4

    array-length v9, v3

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_4

    aget-object v11, v3, v10

    if-eqz v11, :cond_2

    iget-object v12, v11, Lcom/bytedance/crash/util/m$b;->mFileOrDir:Ljava/io/File;

    if-eqz v12, :cond_2

    iget-object v12, v11, Lcom/bytedance/crash/util/m$b;->mFileOrDir:Ljava/io/File;

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz v11, :cond_3

    iget-object v12, v11, Lcom/bytedance/crash/util/m$b;->mFileOrDirs:[Ljava/io/File;

    if-eqz v12, :cond_3

    iget-object v11, v11, Lcom/bytedance/crash/util/m$b;->mFileOrDirs:[Ljava/io/File;

    array-length v12, v11

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v12, :cond_3

    aget-object v14, v11, v13

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_4
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v9, "Host"

    invoke-interface {v3, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Content-Type"

    move-object/from16 v5, p1

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_5

    const-string v4, "Content-Encoding"

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    const-string v0, "Accept-Encoding"

    const-string v4, "gzip"

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p4, :cond_6

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->getBytes()[B

    goto :goto_3

    :cond_6
    if-eqz v2, :cond_7

    goto :goto_3

    :cond_7
    const-string v0, ""

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    :goto_3
    sget-object v0, Lcom/bytedance/crash/upload/g;->o:Lcom/bytedance/crash/upload/r;

    invoke-interface {v0, v1, v3, v2, v7}, Lcom/bytedance/crash/upload/r;->a(Ljava/lang/String;Ljava/util/Map;[BLjava/util/List;)Z

    move-result v0

    if-nez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "network request is not permitted:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v8

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_8
    const/4 v0, 0x1

    return v0
.end method

.method private static a(Ljava/io/InputStream;)[B
    .locals 4

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v3, v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :try_start_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {v0}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method private static a([B)[B
    .locals 4

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x2000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v2, Ljava/util/zip/Deflater;

    invoke-direct {v2}, Ljava/util/zip/Deflater;-><init>()V

    invoke-virtual {v2, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    invoke-virtual {v2}, Ljava/util/zip/Deflater;->finish()V

    new-array p0, v1, [B

    :goto_0
    invoke-virtual {v2}, Ljava/util/zip/Deflater;->finished()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v2, p0}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/util/zip/Deflater;->end()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/crash/upload/p;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/crash/upload/p;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "application/json; charset=utf-8"

    const-string v3, "gzip"

    const-string v4, "GET"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method private static b(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    const-string v13, "gzip"

    const-string v14, "http response code "

    const/4 v15, 0x0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/upload/g;->m:Lcom/bytedance/crash/upload/k;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    move-object/from16 v2, p0

    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1, v2, v0}, Lcom/bytedance/crash/upload/k;->requestUrlVerify(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v9, v1

    goto :goto_0

    :catchall_0
    :cond_0
    move-object v9, v2

    :goto_0
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    :try_start_2
    new-array v4, v6, [Lcom/bytedance/crash/util/m$b;

    move-object/from16 v1, p4

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v16, v4

    move-object v4, v9

    move-object/from16 v6, p1

    move-object/from16 v17, v9

    move-object/from16 v9, v16

    invoke-static/range {v1 .. v9}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v0, Lcom/bytedance/crash/upload/p;

    const/16 v1, 0xd4

    invoke-direct {v0, v1}, Lcom/bytedance/crash/upload/p;-><init>(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    invoke-static {v15}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object v0

    :cond_1
    :try_start_3
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v1, v15, v15, v15}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_1
    move-object v1, v15

    :catchall_2
    :goto_1
    :try_start_5
    new-instance v2, Ljava/net/URL;

    move-object/from16 v3, v17

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v15, v2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gez v7, :cond_2

    new-instance v0, Lcom/bytedance/crash/upload/p;

    const/16 v1, 0xd5

    invoke-direct {v0, v1}, Lcom/bytedance/crash/upload/p;-><init>(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    invoke-static {v15}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object v0

    :cond_2
    cmp-long v7, v3, v5

    if-lez v7, :cond_3

    :try_start_6
    new-instance v0, Lcom/bytedance/crash/upload/p;

    const/16 v1, 0xd6

    invoke-direct {v0, v1}, Lcom/bytedance/crash/upload/p;-><init>(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    invoke-static {v15}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object v0

    :cond_3
    :try_start_7
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    if-eqz v1, :cond_4

    :try_start_8
    const-string v4, "executeRequestInner:setSSLSocketFactory"

    invoke-static {v4}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    new-instance v4, Lcom/bytedance/crash/upload/u;

    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/bytedance/crash/upload/u;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    invoke-virtual {v3, v4}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v1, v15

    :goto_2
    move-object v15, v3

    goto/16 :goto_9

    :cond_4
    :goto_3
    if-eqz p5, :cond_5

    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    const/4 v1, 0x0

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    :goto_4
    if-eqz v10, :cond_6

    const-string v4, "Content-Type"

    invoke-virtual {v3, v4, v10}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    if-eqz v11, :cond_7

    const-string v4, "Content-Encoding"

    invoke-virtual {v3, v4, v11}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    const-string v4, "Accept-Encoding"

    invoke-virtual {v3, v4, v13}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v12, :cond_e

    invoke-virtual {v3, v12}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    if-eqz v0, :cond_8

    array-length v4, v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-lez v4, :cond_8

    :try_start_9
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :try_start_a
    invoke-virtual {v4, v0}, Ljava/io/DataOutputStream;->write([B)V

    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :try_start_b
    invoke-static {v4}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_6

    :catchall_4
    move-exception v0

    goto :goto_5

    :catchall_5
    move-exception v0

    move-object v4, v15

    :goto_5
    invoke-static {v4}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    throw v0

    :cond_8
    :goto_6
    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v0

    new-instance v4, Lcom/bytedance/crash/upload/p;

    invoke-direct {v4, v1}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    invoke-virtual {v4, v0}, Lcom/bytedance/crash/upload/p;->b(I)V

    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/bytedance/crash/upload/p;->a(Ljava/util/Map;)V

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_c

    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :try_start_c
    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    if-eqz v0, :cond_9

    :try_start_d
    new-instance v5, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v5, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :try_start_e
    invoke-static {v5}, Lcom/bytedance/crash/upload/g;->a(Ljava/io/InputStream;)[B

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :try_start_f
    invoke-static {v5}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_8

    :catchall_6
    move-exception v0

    move-object v15, v5

    goto :goto_7

    :catchall_7
    move-exception v0

    :goto_7
    invoke-static {v15}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    throw v0

    :cond_9
    invoke-static {v1}, Lcom/bytedance/crash/upload/g;->a(Ljava/io/InputStream;)[B

    move-result-object v0

    :goto_8
    if-eqz v0, :cond_a

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :try_start_10
    new-instance v6, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v0}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    move-object v5, v6

    :catchall_8
    :try_start_11
    invoke-virtual {v4, v5}, Lcom/bytedance/crash/upload/p;->a(Lorg/json/JSONObject;)V

    :cond_a
    invoke-static {v2, v4}, Lcom/bytedance/crash/upload/t;->a(Ljava/net/URL;Lcom/bytedance/crash/upload/p;)I

    invoke-virtual {v4, v0}, Lcom/bytedance/crash/upload/p;->a([B)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    if-eqz v3, :cond_b

    :try_start_12
    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    :catch_0
    :cond_b
    invoke-static {v1}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object v4

    :catchall_9
    move-exception v0

    goto/16 :goto_2

    :cond_c
    :try_start_13
    invoke-static {v2, v4}, Lcom/bytedance/crash/upload/t;->a(Ljava/net/URL;Lcom/bytedance/crash/upload/p;)I

    const/16 v1, 0xce

    invoke-virtual {v4, v1}, Lcom/bytedance/crash/upload/p;->a(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/bytedance/crash/upload/p;->a(Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_3

    if-eqz v3, :cond_d

    :try_start_14
    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_1

    :catch_1
    :cond_d
    invoke-static {v15}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object v4

    :cond_e
    :try_start_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "request method is not null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_3

    :catchall_a
    move-exception v0

    move-object v1, v15

    :goto_9
    :try_start_16
    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    new-instance v2, Lcom/bytedance/crash/upload/p;

    const/16 v3, 0xcf

    invoke-direct {v2, v3, v0}, Lcom/bytedance/crash/upload/p;-><init>(ILjava/lang/Throwable;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    if-eqz v15, :cond_f

    :try_start_17
    invoke-virtual {v15}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_2

    :catch_2
    :cond_f
    invoke-static {v1}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    return-object v2

    :catchall_b
    move-exception v0

    if-eqz v15, :cond_10

    :try_start_18
    invoke-virtual {v15}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_3

    :catch_3
    :cond_10
    invoke-static {v1}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_b

    :goto_a
    throw v0

    :goto_b
    goto :goto_a
.end method

.method private static b([B)[B
    .locals 2

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x2000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v1, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_0
    invoke-virtual {v1, p0}, Ljava/util/zip/GZIPOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/util/zip/GZIPOutputStream;->close()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, Ljava/util/zip/GZIPOutputStream;->close()V

    const/4 p0, 0x0

    return-object p0

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Ljava/util/zip/GZIPOutputStream;->close()V

    throw p0
.end method

.method private static c([B)Lcom/bytedance/crash/upload/p;
    .locals 2

    new-instance v0, Lcom/bytedance/crash/upload/p;

    const/16 v1, 0xcc

    invoke-direct {v0, v1, p0}, Lcom/bytedance/crash/upload/p;-><init>(I[B)V

    return-object v0
.end method

.method public static doGet(Ljava/lang/String;Ljava/util/Map;)[B
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[B"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "application/json; charset=utf-8"

    const-string v3, "gzip"

    const-string v4, "GET"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/p;->getData()[B

    move-result-object p0

    return-object p0
.end method

.method public static doPost(Ljava/lang/String;Ljava/util/Map;[B)[B
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[B)[B"
        }
    .end annotation

    const-wide/32 v0, 0x200000

    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/bytedance/crash/upload/g$a;->GZIP:Lcom/bytedance/crash/upload/g$a;

    const-string v5, "application/json; charset=utf-8"

    const/4 v6, 0x0

    move-object v3, p2

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/upload/g;->a(JLjava/lang/String;[BLcom/bytedance/crash/upload/g$a;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/p;->getData()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static execute(Lcom/bytedance/crash/upload/o;)Lcom/bytedance/crash/upload/p;
    .locals 8

    if-nez p0, :cond_0

    new-instance p0, Lcom/bytedance/crash/upload/p;

    const/16 v0, 0xc9

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    return-object p0

    :cond_0
    const-wide/32 v1, 0x200000

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/crash/upload/o;->url()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/o;->postBytes()[B

    move-result-object v4

    sget-object v5, Lcom/bytedance/crash/upload/g$a;->GZIP:Lcom/bytedance/crash/upload/g$a;

    const-string v6, "application/json; charset=utf-8"

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/o;->encrypt()Z

    move-result v7

    invoke-static/range {v1 .. v7}, Lcom/bytedance/crash/upload/g;->a(JLjava/lang/String;[BLcom/bytedance/crash/upload/g$a;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    new-instance v0, Lcom/bytedance/crash/upload/p;

    const/16 v1, 0xcf

    invoke-direct {v0, v1, p0}, Lcom/bytedance/crash/upload/p;-><init>(ILjava/lang/Throwable;)V

    return-object v0
.end method

.method public static getAlogUploadUrl()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getAlogUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAsanUploadUrl()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getAsanReportUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCommonParamsUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/crash/runtime/d;->getDeviceId()Ljava/lang/String;

    move-result-object p2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "aid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&os=Android&device_id="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&app_version="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/d;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&update_version_code="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/d;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&sdk_version="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const p1, 0x1cb6206

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/g;->urlAppendParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "aid"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "4444"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "os"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Android"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "device_id"

    aput-object v2, v0, v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const/4 v1, 0x6

    const-string v2, "app_version"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "unknown"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v3, "update_version_code"

    aput-object v3, v0, v1

    const/16 v1, 0x9

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "sdk_version"

    aput-object v2, v0, v1

    const v1, 0x1cb6206

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xb

    aput-object v1, v0, v2

    invoke-static {p1, v0}, Lcom/bytedance/crash/runtime/d;->getMapSelectKey(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExceptionUploadUrl()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getExceptionUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getJavaUploadUrl()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getJavaCrashUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getLaunchUploadUrl()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getLaunchCrashUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getNativeUploadUrl()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getNativeCrashUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static isCrashEncrypt()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static setRequestIntercept(Lcom/bytedance/crash/upload/k;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/upload/g;->m:Lcom/bytedance/crash/upload/k;

    return-void
.end method

.method public static uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const-string v13, "process_name"

    const-string v14, "Android"

    const-string v15, "os"

    const-string v9, "device_id"

    const-string v8, "aid"

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v1

    const/4 v7, 0x0

    if-eqz v1, :cond_0

    return v7

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v15, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "POST"

    const-string v3, "multipart/form-data"

    const/4 v4, 0x0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v16, 0x0

    new-array v1, v7, [Lcom/bytedance/crash/util/m$b;

    move-object/from16 v17, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object/from16 v4, p0

    move-object/from16 v7, v16

    move-object/from16 v18, v8

    move-object/from16 v8, p4

    move-object v12, v9

    move-object/from16 v9, v17

    invoke-static/range {v1 .. v9}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_1

    const/4 v1, 0x0

    return v1

    :cond_1
    const/4 v1, 0x0

    :try_start_1
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    cmp-long v7, v2, v4

    if-eqz v7, :cond_2

    return v6

    :cond_2
    new-instance v2, Lcom/bytedance/crash/upload/m;

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3, v1}, Lcom/bytedance/crash/upload/m;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v0, v18

    invoke-virtual {v2, v0, v10}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v12, v11}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v15, v14}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, p3

    invoke-virtual {v2, v13, v0}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v4, "alog"

    if-eqz v3, :cond_4

    :try_start_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v7, "logtype"

    invoke-interface {v3, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "scene"

    const-string v7, "crash"

    invoke-interface {v3, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v5, v3}, Lcom/bytedance/crash/upload/m;->addFilePart(Ljava/io/File;Ljava/util/Map;)V

    goto :goto_0

    :cond_4
    invoke-virtual {v2, v4}, Lcom/bytedance/crash/upload/m;->b(Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->getServerJson()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_5

    const-string v2, "errno"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_5

    return v6

    :catchall_0
    :cond_5
    return v1

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    const/4 v1, 0x0

    :goto_1
    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    return v1
.end method

.method public static uploadCommonFilesZip(Ljava/io/File;)Z
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getAlogUploadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v2, v3, p0}, Lcom/bytedance/crash/upload/g;->uploadCommonFilesZip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static uploadCommonFilesZip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const-string v13, "common"

    const-string v14, " "

    const-string v15, "process_name"

    const-string v9, "Android"

    const-string v8, "os"

    const-string v7, "device_id"

    const-string v6, "aid"

    const-string v5, "upload common file "

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    return v4

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v6, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v15, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "POST"

    const-string v3, "multipart/form-data"

    const/16 v16, 0x0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-array v1, v4, [Lcom/bytedance/crash/util/m$b;

    move-object/from16 v20, v1

    move-object v1, v2

    move-object v2, v3

    move-object/from16 v3, v16

    move-object/from16 v4, p0

    move-object/from16 v21, v5

    move-object/from16 v5, v17

    move-object/from16 v22, v6

    move-object/from16 v6, v18

    move-object/from16 v23, v7

    move-object/from16 v7, p4

    move-object/from16 v24, v8

    move-object/from16 v8, v19

    move-object/from16 v16, v13

    move-object v13, v9

    move-object/from16 v9, v20

    invoke-static/range {v1 .. v9}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v1, :cond_1

    const/4 v1, 0x0

    return v1

    :cond_1
    const/4 v1, 0x0

    :try_start_1
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    cmp-long v7, v2, v4

    if-eqz v7, :cond_2

    return v6

    :cond_2
    new-instance v2, Lcom/bytedance/crash/upload/m;

    const-string v3, "UTF-8"

    invoke-direct {v2, v0, v3, v1}, Lcom/bytedance/crash/upload/m;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v0, v22

    invoke-virtual {v2, v0, v10}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v23

    invoke-virtual {v2, v0, v11}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v24

    invoke-virtual {v2, v0, v13}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v15, v12}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v3, v21

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v3, "logtype"

    move-object/from16 v4, v16

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "scene"

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "customFile.zip"

    new-array v4, v6, [Lcom/bytedance/crash/util/m$b;

    new-instance v5, Lcom/bytedance/crash/util/m$b;

    move-object/from16 v7, p4

    invoke-direct {v5, v7, v6}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v0, v4}, Lcom/bytedance/crash/upload/m;->addFilePartAsZip(Ljava/lang/String;Ljava/util/Map;[Lcom/bytedance/crash/util/m$b;)V

    :cond_3
    const-string v0, "custom_common_zip"

    invoke-virtual {v2, v0}, Lcom/bytedance/crash/upload/m;->b(Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->getServerJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "errno"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_4

    return v6

    :catchall_0
    :cond_4
    return v1

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    :goto_0
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method public static uploadCoreDumpFile(Ljava/io/File;Ljava/lang/String;)Z
    .locals 7

    const-string v0, ""

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getCoreDumpUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, v0}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "coredump"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/entity/Header;->createHeaderCurrent(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "event_type"

    const-string v5, "raphael_file"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    const-string/jumbo v4, "uuid"

    invoke-virtual {v3, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v0, v2, p1, p0}, Lcom/bytedance/crash/upload/g;->uploadRawFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static uploadJavaCrashLog(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/g;->isCrashEncrypt()Z

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static uploadLaunchCrashLog(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/upload/p;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/g;->isCrashEncrypt()Z

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Z)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static varargs uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLogInner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static varargs uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/io/File;)Lcom/bytedance/crash/upload/p;
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/bytedance/crash/util/m$b;

    new-instance v2, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v2, p3, v0}, Lcom/bytedance/crash/util/m$b;-><init>([Ljava/io/File;Z)V

    const/4 p3, 0x0

    aput-object v2, v1, p3

    invoke-static {p0, p1, p2, v1}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLogInner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static varargs uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;[Ljava/io/File;)Lcom/bytedance/crash/upload/p;
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/bytedance/crash/util/m$b;

    new-instance v2, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v2, p2, v0}, Lcom/bytedance/crash/util/m$b;-><init>([Ljava/io/File;Z)V

    const/4 p2, 0x0

    aput-object v2, v1, p2

    const-string p2, "unknown_old"

    invoke-static {p2, p0, p1, v1}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLogInner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static varargs uploadNativeCrashLogInner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    return-object p0
.end method

.method public static uploadRaphealFile(Ljava/io/File;)Z
    .locals 7

    const-string v0, ""

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getNativeMemUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0, v0}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "raphael"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/entity/Header;->createHeaderCurrent(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "event_type"

    const-string v5, "raphael_file"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v2, v3, p0}, Lcom/bytedance/crash/upload/g;->uploadRawFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static uploadRawFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z
    .locals 1

    const-string v0, "custom_file"

    invoke-static {v0, p0, p1, p2, p3}, Lcom/bytedance/crash/upload/g;->uploadRawFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static uploadRawFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Z
    .locals 10

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "POST"

    const-string v2, "multipart/form-data"

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    new-array v9, v0, [Lcom/bytedance/crash/util/m$b;

    move-object v4, p1

    move-object v5, p3

    move-object v7, p4

    invoke-static/range {v1 .. v9}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;Ljava/util/List;[Lcom/bytedance/crash/util/m$b;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-static {p2}, Lcom/bytedance/crash/upload/g;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/net/URL;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    cmp-long v6, v1, v3

    if-eqz v6, :cond_1

    return v5

    :cond_1
    new-instance v1, Lcom/bytedance/crash/upload/m;

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2, v0}, Lcom/bytedance/crash/upload/m;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p1, "data"

    invoke-virtual {v1, p1, p3}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "header"

    invoke-virtual {v1, p1, p2}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "file"

    invoke-virtual {v1, p1, p4}, Lcom/bytedance/crash/upload/m;->addFilePart(Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v1, p0}, Lcom/bytedance/crash/upload/m;->b(Ljava/lang/String;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :cond_2
    return v5

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    return v0
.end method

.method public static urlAppendParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "?"

    const-string v1, "&"

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method
