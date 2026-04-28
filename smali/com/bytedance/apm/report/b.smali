.class public Lcom/bytedance/apm/report/b;
.super Ljava/lang/Object;
.source "FileUploadServiceImpl.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/g;


# static fields
.field public static sHost:Ljava/lang/String;

.field public static sMappingFileUploadUrl:Ljava/lang/String;

.field public static sUploadUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/report/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/bytedance/apm/report/b;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V

    return-void
.end method

.method static synthetic a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/bytedance/apm/report/b;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V
    .locals 4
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
            "Lcom/bytedance/services/apm/api/f;",
            ")V"
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/bytedance/apm/net/a;

    sget-object v1, Lcom/bytedance/apm/report/b;->sUploadUrl:Ljava/lang/String;

    const-string v2, "UTF-8"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/apm/net/a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "aid"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "device_id"

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "os"

    const-string p2, "Android"

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "process_name"

    const-string p2, "main"

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    new-instance p4, Ljava/io/File;

    invoke-direct {p4, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    const-string v1, "logtype"

    invoke-interface {p2, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "scene"

    invoke-interface {p2, v1, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "env"

    const-string v2, "params.txt"

    invoke-interface {p2, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p4, p2}, Lcom/bytedance/apm/net/a;->addFilePart(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, p6}, Lcom/bytedance/apm/net/a;->writeAddtionalInfo(Lorg/json/JSONObject;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/net/a;->finish()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 p2, -0x1

    :try_start_1
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "errno"

    invoke-virtual {p3, p4, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-exception p3

    :try_start_2
    invoke-virtual {p3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    if-eqz p7, :cond_3

    const/16 p3, 0xc8

    if-ne p2, p3, :cond_2

    invoke-interface {p7}, Lcom/bytedance/services/apm/api/f;->onSuccess()V

    goto :goto_2

    :cond_2
    invoke-interface {p7, p1}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    if-eqz p7, :cond_3

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p7, p1}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 4

    :try_start_0
    new-instance v0, Lcom/bytedance/apm/net/a;

    sget-object v1, Lcom/bytedance/apm/report/b;->sMappingFileUploadUrl:Ljava/lang/String;

    const-string v2, "UTF-8"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/apm/net/a;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "aid"

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "os"

    const-string v1, "Android"

    invoke-virtual {v0, p0, v1}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "update_version_code"

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "channel"

    invoke-virtual {v0, p0, p2}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "release_build"

    invoke-virtual {v0, p0, p3}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "device_id"

    invoke-virtual {v0, p0, p6}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string p0, "monitor_version"

    const-string p1, "5.0.19.1-alpha.43"

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/apm/net/a;->addFormField(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bytedance/apm/util/i;->getFileNameWithoutSuffix(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".zip"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    aput-object p4, p1, v3

    invoke-static {p0, p1}, Lcom/bytedance/apm/util/i;->compress(Ljava/lang/String;[Ljava/lang/String;)V

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2, p1, p0}, Lcom/bytedance/apm/net/a;->addFilePart(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_1
    invoke-virtual {v0, p5}, Lcom/bytedance/apm/net/a;->writeAddtionalInfo(Lorg/json/JSONObject;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/net/a;->finish()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 p1, -0x1

    :try_start_1
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "errno"

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception p2

    :try_start_2
    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    if-eqz p7, :cond_3

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_2

    invoke-interface {p7}, Lcom/bytedance/services/apm/api/f;->onSuccess()V

    goto :goto_1

    :cond_2
    invoke-interface {p7, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception p0

    if-eqz p7, :cond_3

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p7, p0}, Lcom/bytedance/services/apm/api/f;->onFail(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static setMappingFileUploadHost(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/monitor/collect/c/code_coverage"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/report/b;->sMappingFileUploadUrl:Ljava/lang/String;

    return-void
.end method

.method public static setUploadHost(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/logcollect"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/report/b;->sUploadUrl:Ljava/lang/String;

    sput-object p0, Lcom/bytedance/apm/report/b;->sHost:Ljava/lang/String;

    return-void
.end method

.method public static uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V
    .locals 10

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v9, Lcom/bytedance/apm/report/b$2;

    move-object v1, v9

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/apm/report/b$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V

    invoke-virtual {v0, v9}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static uploadMappingFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V
    .locals 11

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v10, Lcom/bytedance/apm/report/b$3;

    move-object v1, v10

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/bytedance/apm/report/b$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/services/apm/api/f;)V

    invoke-virtual {v0, v10}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public setOverSea(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setUploadUrl(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sput-object p1, Lcom/bytedance/apm/report/b;->sUploadUrl:Ljava/lang/String;

    return-void
.end method

.method public uploadFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V
    .locals 11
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
            "Lcom/bytedance/services/apm/api/f;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v10, Lcom/bytedance/apm/report/b$1;

    move-object v1, v10

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/bytedance/apm/report/b$1;-><init>(Lcom/bytedance/apm/report/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/services/apm/api/f;)V

    invoke-virtual {v0, v10}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    return-void
.end method
