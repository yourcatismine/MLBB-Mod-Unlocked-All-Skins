.class public Lcom/bytedance/apm/alog/net/a;
.super Ljava/lang/Object;
.source "AlogUploadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/alog/net/a$a;
    }
.end annotation


# static fields
.field public static UPLOAD_URL:Ljava/lang/String; = "https://i.isnssdk.com/monitor/collect/c/logcollect"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setUploadHost(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/monitor/collect/c/logcollect"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/alog/net/a;->UPLOAD_URL:Ljava/lang/String;

    return-void
.end method

.method public static setUploadUrl(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/bytedance/apm/alog/net/a;->UPLOAD_URL:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ")Z"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v6}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/apm/alog/net/a$a;)Z

    move-result p0

    return p0
.end method

.method public static uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/apm/alog/net/a$a;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Lcom/bytedance/apm/alog/net/a$a;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/bytedance/apm/net/a;

    sget-object v3, Lcom/bytedance/apm/alog/net/a;->UPLOAD_URL:Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4, v1}, Lcom/bytedance/apm/net/a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "aid"

    invoke-virtual {v2, v3, p0}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "device_id"

    invoke-virtual {v2, p0, p1}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "os"

    const-string p1, "Android"

    invoke-virtual {v2, p0, p1}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "process_name"

    invoke-virtual {v2, p0, p2}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string p3, "logtype"

    const-string v3, "alog"

    invoke-interface {p1, p3, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "scene"

    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "env"

    const-string v3, "params.txt"

    invoke-interface {p1, p3, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3, p2, p1}, Lcom/bytedance/apm/net/a;->addFilePart(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2, p5}, Lcom/bytedance/apm/net/a;->writeAddtionalInfo(Lorg/json/JSONObject;)V

    invoke-virtual {v2}, Lcom/bytedance/apm/net/a;->finish()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "errno"

    const/4 p2, -0x1

    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const/16 p3, 0xc8

    if-ne p0, p3, :cond_3

    const/4 p0, 0x1

    if-eqz p6, :cond_2

    invoke-interface {p6, p0, p2, v0, p1}, Lcom/bytedance/apm/alog/net/a$a;->onSuccess(ZILjava/lang/Exception;Lorg/json/JSONObject;)V

    :cond_2
    return p0

    :cond_3
    if-eqz p6, :cond_4

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "info"

    invoke-virtual {p1, p2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 p0, 0x6

    invoke-interface {p6, v1, p0, v0, p1}, Lcom/bytedance/apm/alog/net/a$a;->onSuccess(ZILjava/lang/Exception;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-exception p0

    if-eqz p6, :cond_4

    const/4 p1, 0x7

    :try_start_2
    invoke-interface {p6, v1, p1, p0, v0}, Lcom/bytedance/apm/alog/net/a$a;->onSuccess(ZILjava/lang/Exception;Lorg/json/JSONObject;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :cond_4
    :goto_1
    return v1

    :catch_1
    move-exception p0

    if-eqz p6, :cond_5

    const/16 p1, 0x8

    invoke-interface {p6, v1, p1, p0, v0}, Lcom/bytedance/apm/alog/net/a$a;->onSuccess(ZILjava/lang/Exception;Lorg/json/JSONObject;)V

    :cond_5
    return v1
.end method
