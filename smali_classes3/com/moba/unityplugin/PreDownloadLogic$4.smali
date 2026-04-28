.class Lcom/moba/unityplugin/PreDownloadLogic$4;
.super Ljava/lang/Object;
.source "PreDownloadLogic.java"

# interfaces
.implements Lcom/moba/common/network/http/IAsyncCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/PreDownloadLogic;->checkServerVersion()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputStream(I)Ljava/io/OutputStream;
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkServerVersion, HttpWebRequest, getOutputStream, code: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmServerBAOutputStream()Ljava/io/ByteArrayOutputStream;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmServerBAOutputStream()Ljava/io/ByteArrayOutputStream;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->reset()V

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-static {p1}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmServerBAOutputStream(Ljava/io/ByteArrayOutputStream;)V

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmServerBAOutputStream()Ljava/io/ByteArrayOutputStream;

    move-result-object p1

    return-object p1
.end method

.method public onResult(Lcom/moba/common/network/http/IWebResponse;)V
    .locals 11

    const-string v0, "Code"

    const-string v1, ""

    const-string v2, "checkServerVersion, serverCode: "

    const-string v3, "checkServerVersion, HttpWebRequest, onResult, serverResponse: "

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "checkServerVersion, HttpWebRequest, onResult, response: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/moba/common/network/http/IWebResponse;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, -0x1

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmServerBAOutputStream()Ljava/io/ByteArrayOutputStream;

    move-result-object v6

    if-eqz v6, :cond_11

    new-instance v6, Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmServerBAOutputStream()Ljava/io/ByteArrayOutputStream;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_10

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-gez v7, :cond_2

    :try_start_2
    const-string v8, "-1"

    invoke-virtual {v3, v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    :cond_2
    if-nez v7, :cond_d

    const-string v0, "ClientVersion"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_b

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_f

    aget-object v2, v0, v1

    const-string v3, "\\."

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    array-length v8, v3

    const/4 v9, 0x5

    if-ne v8, v9, :cond_8

    const/4 v2, 0x3

    aget-object v8, v3, v2

    const/4 v9, 0x4

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_4

    aget-object v8, v3, v9

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v2, v3, v2

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v3, v9

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkServerVersion, clientResVersion: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "checkServerVersion, clientVersion[3]: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v3, v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v10, "null"

    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    move-object v2, v10

    :goto_1
    :try_start_3
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", clientVersion[4]: "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, v3, v9

    if-eqz v2, :cond_6

    move-object v10, v2

    :cond_6
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", not valid"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkServerVersion, clientVersion: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", null or error length: "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_9

    array-length v2, v3

    goto :goto_2

    :cond_9
    const/4 v2, -0x1

    :goto_2
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_b
    const-string v0, "checkServerVersion, clientVersionsFromServer: null or empty"

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmDEBUG()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_f
    :goto_4
    move v5, v7

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v1, v6

    move v5, v7

    goto :goto_6

    :cond_10
    :goto_5
    const/4 v0, 0x0

    :try_start_4
    invoke-static {v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfputmServerBAOutputStream(Ljava/io/ByteArrayOutputStream;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v1, v6

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v1, v6

    goto :goto_6

    :catchall_2
    move-exception v0

    :goto_6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkServerVersion, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$sfgetmOverrideType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smreport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_7
    new-array v0, v4, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-static {v5, p1, v1}, Lcom/moba/unityplugin/PreDownloadLogic;->-$$Nest$smonServerVersionReturn(I[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
