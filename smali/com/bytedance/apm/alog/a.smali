.class public Lcom/bytedance/apm/alog/a;
.super Ljava/lang/Object;
.source "AlogActiveUploadManager.java"


# static fields
.field private static volatile a:Lcom/bytedance/apm/alog/f;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, ".zip"

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_0
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/apm/util/i;->zip(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/d;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v8, p6

    sget-object v1, Lcom/bytedance/apm/alog/a;->a:Lcom/bytedance/apm/alog/f;

    const/4 v9, 0x0

    if-eqz v1, :cond_0

    const-string v1, "begin get alog file"

    invoke-static {v1}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/apm/alog/a;->a:Lcom/bytedance/apm/alog/f;

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    move-object/from16 v3, p0

    move-wide/from16 v4, p1

    move-wide/from16 v6, p3

    invoke-interface/range {v1 .. v7}, Lcom/bytedance/apm/alog/f;->getUploadAlogFiles(Landroid/content/Context;Ljava/lang/String;JJ)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "end get alog file:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v1, v9

    :goto_0
    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v2

    const-string v3, "null"

    const-string v4, "apm_event_stats_alog_fail"

    const-string v5, "info"

    const/4 v6, 0x0

    if-nez v2, :cond_7

    invoke-static {v1}, Lcom/bytedance/apm/alog/a;->b(Ljava/util/List;)Lcom/bytedance/apm/entity/n;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/a;->a(Lcom/bytedance/apm/entity/n;)Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x5

    invoke-static {v4, v1, v9}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    if-eqz v8, :cond_2

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "aid"

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "did"

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "processName"

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "alogSize"

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :cond_1
    invoke-virtual {v4, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    invoke-static {v6, v1, v9, v2}, Lcom/bytedance/apm/alog/b;->getResult(ZILjava/lang/Exception;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-interface {v8, v6, v0}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_2
    const-string v0, "upload param missed"

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    return-void

    :cond_3
    const-string v1, "alog file begin zip"

    invoke-static {v1}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/alog/a;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "alog file end zip"

    invoke-static {v2}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    const/4 v2, 0x1

    new-array v2, v2, [I

    aput v6, v2, v6

    new-instance v3, Lcom/bytedance/apm/alog/a$1;

    invoke-direct {v3, v2, v8}, Lcom/bytedance/apm/alog/a$1;-><init>([ILcom/bytedance/apm/alog/d;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v1, "alog file upload origin file begin"

    invoke-static {v1}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 v14, p5

    move-object/from16 v16, v3

    invoke-static/range {v10 .. v16}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/apm/alog/net/a$a;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 v14, p5

    move-object/from16 v16, v3

    invoke-static/range {v10 .. v16}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/apm/alog/net/a$a;)Z

    move-result v1

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "alog file upload origin file end. success :"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    :try_start_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v4, "alog file upload zip file begin"

    invoke-static {v4}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v15

    move-object v13, v2

    move-object/from16 v14, p5

    move-object/from16 v16, v3

    invoke-static/range {v10 .. v16}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/apm/alog/net/a$a;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v4, :cond_6

    :try_start_2
    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v15

    move-object v13, v2

    move-object/from16 v14, p5

    move-object/from16 v16, v3

    invoke-static/range {v10 .. v16}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/apm/alog/net/a$a;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_0
    const/4 v4, 0x0

    :catchall_1
    :cond_6
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "alog file upload zip file end. success:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " zip file:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move v1, v4

    :goto_3
    if-eqz v1, :cond_b

    const-string v0, "apm_event_stats_alog_success"

    invoke-static {v0, v6, v9}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    goto/16 :goto_6

    :cond_7
    const-string v1, "alog upload file failed,local file is null"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_3
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "e_dir"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "e_start_time"

    move-wide/from16 v10, p1

    invoke-virtual {v2, v5, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "e_end_time"

    move-wide/from16 v10, p3

    invoke-virtual {v2, v5, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-string v7, "e_file"

    if-eqz v0, :cond_9

    :try_start_4
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    array-length v5, v3

    const/4 v10, 0x0

    :goto_4
    if-ge v10, v5, :cond_8

    aget-object v11, v3, v10

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ","

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_8
    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_5

    :cond_9
    invoke-virtual {v2, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :goto_5
    const/4 v0, 0x4

    invoke-static {v6, v0, v9, v2}, Lcom/bytedance/apm/alog/b;->getResult(ZILjava/lang/Exception;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v4, v0, v2}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    if-eqz v8, :cond_a

    :try_start_5
    invoke-interface {v8, v6, v2}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_a
    invoke-static {v1}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    :cond_b
    :goto_6
    return-void
.end method

.method private static a(Lcom/bytedance/apm/entity/n;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static/range {p0 .. p6}, Lcom/bytedance/apm/b;->activeUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;)V

    return-void
.end method

.method private static b(Ljava/util/List;)Lcom/bytedance/apm/entity/n;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/apm/entity/n;"
        }
    .end annotation

    new-instance v0, Lcom/bytedance/apm/entity/n;

    invoke-direct {v0}, Lcom/bytedance/apm/entity/n;-><init>()V

    invoke-static {}, Lcom/bytedance/apm/c;->getHeader()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "aid"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/entity/n;->setAid(Ljava/lang/String;)V

    const-string v2, "device_id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/entity/n;->setDid(Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/util/z;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/util/z;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, "main"

    :goto_0
    invoke-virtual {v0, v2}, Lcom/bytedance/apm/entity/n;->setProcessName(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/entity/n;->setAlogFiles(Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/entity/n;->setCommonParams(Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static init(Landroid/content/Context;Lcom/bytedance/apm/alog/f;)V
    .locals 0

    sget-object p0, Lcom/bytedance/apm/alog/a;->a:Lcom/bytedance/apm/alog/f;

    if-nez p0, :cond_0

    sput-object p1, Lcom/bytedance/apm/alog/a;->a:Lcom/bytedance/apm/alog/f;

    :cond_0
    return-void
.end method

.method public static tryUploadAlog(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/e;Lcom/bytedance/apm/alog/d;)V
    .locals 14

    move-object/from16 v8, p7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    const-string v0, "apm_event_stats_alog"

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static {v0, v11, v12}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "begin upload alog:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " startTime:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide v2, p1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " endTime:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v4, p3

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " scene:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p5

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v13, "apm_event_stats_alog_fail"

    const/4 v7, 0x1

    if-nez v0, :cond_0

    const-string v0, "apm context is null"

    move-object v1, v0

    const/4 v2, 0x0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/bytedance/apm/c;->getAlogFilesDir()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "alog file dir is null"

    move-object v1, v0

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/c;->getAlogFilesDir()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x2

    const-string v1, "alog file dir do not exist"

    const/4 v2, 0x2

    goto :goto_1

    :cond_3
    if-eqz p6, :cond_4

    invoke-interface/range {p6 .. p6}, Lcom/bytedance/apm/alog/e;->flushAlogDataToFile()V

    const-string v0, "flush alog data to file"

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 v0, 0x3

    invoke-static {v13, v0, v12}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    :goto_0
    move-wide v2, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p7

    invoke-static/range {v1 .. v7}, Lcom/bytedance/apm/alog/a;->a(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/d;)V

    const-string v0, ""

    const/4 v7, -0x1

    move-object v1, v0

    const/4 v2, -0x1

    const/4 v7, 0x0

    :goto_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "info"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    xor-int/lit8 v0, v7, 0x1

    invoke-static {v0, v2, v12, v3}, Lcom/bytedance/apm/alog/b;->getResult(ZILjava/lang/Exception;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v7, :cond_5

    if-eqz v8, :cond_5

    invoke-interface {v8, v11, v0}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_5
    if-eqz v7, :cond_6

    invoke-static {v13, v2, v0}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    :cond_6
    const-string v0, "upload end. "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v0, "time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v9

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    const-string v0, "apm_event_stats_alog_time"

    invoke-static {v0, v12, v1, v12}, Lcom/bytedance/apm/b;->monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static uploadAlogFiles(Ljava/util/List;Ljava/lang/String;Lcom/bytedance/apm/alog/d;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/alog/d;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_4

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lcom/bytedance/apm/alog/a;->b(Ljava/util/List;)Lcom/bytedance/apm/entity/n;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/apm/alog/a;->a(Lcom/bytedance/apm/entity/n;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    const-string p0, "apm_event_stats_alog_fail"

    const/4 p1, 0x5

    invoke-static {p0, p1, v1}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    if-eqz p2, :cond_1

    const/4 p0, 0x0

    invoke-interface {p2, p0, v1}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/a;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAlogFiles()Ljava/util/List;

    move-result-object v6

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v8

    move-object v7, p1

    invoke-static/range {v3 .. v8}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p0

    goto :goto_0

    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getAid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getDid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/bytedance/apm/entity/n;->getCommonParams()Lorg/json/JSONObject;

    move-result-object v7

    move-object v6, p1

    invoke-static/range {v2 .. v7}, Lcom/bytedance/apm/alog/net/a;->uploadAlogFiles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p0

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :goto_0
    if-eqz p2, :cond_4

    invoke-interface {p2, p0, v1}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_4
    :goto_1
    return-void
.end method
