.class public Lcom/qiniu/pili/droid/shortvideo/core/k;
.super Ljava/lang/Object;
.source "ShortVideoComposerCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/k$b;
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

.field private c:Lcom/qiniu/droid/shortvideo/s/b;

.field private d:Lcom/qiniu/droid/shortvideo/t/a;

.field private e:Lcom/qiniu/droid/shortvideo/s/a;

.field private f:Lcom/qiniu/droid/shortvideo/u/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "init +"

    const-string v2, "ShortVideoComposerCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/l;->a(Landroid/content/Context;)V

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "init -"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/qiniu/pili/droid/shortvideo/core/k;)Lcom/qiniu/droid/shortvideo/u/f;
    .locals 0

    iget-object p0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->f:Lcom/qiniu/droid/shortvideo/u/f;

    return-object p0
.end method

.method private a(Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "data_type"

    :try_start_1
    sget-object p2, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->c:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->d:Lcom/qiniu/droid/shortvideo/t/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/t/a;->a()V

    :cond_0
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;Ljava/lang/String;I)V
    .locals 1

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-direct {p0, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager$KeyPoint;)V

    return-void
.end method

.method public a(Ljava/lang/String;JJIIIIZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 17

    move-object/from16 v0, p1

    move/from16 v2, p6

    move/from16 v1, p9

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v3

    sget-object v4, Lcom/qiniu/pili/droid/shortvideo/core/b;->U:Lcom/qiniu/pili/droid/shortvideo/core/b;

    move-object/from16 v13, p12

    invoke-virtual {v3, v4, v13}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    :cond_0
    const-string v14, "ShortVideoComposerCore"

    if-nez v0, :cond_1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "Input media file path empty! A valid file path required!"

    invoke-virtual {v0, v14, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    if-gtz v2, :cond_2

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "Illegal parameter:pictureCount. A positive integer required!"

    invoke-virtual {v0, v14, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    cmp-long v3, p2, p4

    if-gtz v3, :cond_6

    const-wide/16 v3, 0x0

    cmp-long v5, p2, v3

    if-ltz v5, :cond_6

    cmp-long v5, p4, v3

    if-gez v5, :cond_3

    goto/16 :goto_1

    :cond_3
    if-ltz v1, :cond_5

    const/16 v3, 0x78

    if-le v1, v3, :cond_4

    goto :goto_0

    :cond_4
    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v4, "extractVideoToGIF + "

    invoke-virtual {v3, v14, v4}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/qiniu/droid/shortvideo/u/f;

    invoke-direct {v3, v0}, Lcom/qiniu/droid/shortvideo/u/f;-><init>(Ljava/lang/String;)V

    move-object/from16 v15, p0

    iput-object v3, v15, Lcom/qiniu/pili/droid/shortvideo/core/k;->f:Lcom/qiniu/droid/shortvideo/u/f;

    sub-long v3, p4, p2

    int-to-long v5, v2

    div-long v5, v3, v5

    const/16 v0, 0x3e8

    div-int/2addr v0, v1

    int-to-long v9, v0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Gif picture count:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", picture duration:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v14, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Ljava/lang/Thread;

    new-instance v11, Lcom/qiniu/pili/droid/shortvideo/core/k$a;

    move-object v0, v11

    move-object/from16 v1, p0

    move/from16 v2, p6

    move-wide/from16 v3, p2

    move/from16 v7, p7

    move/from16 v8, p8

    move-object v15, v11

    move/from16 v11, p10

    move-object/from16 v16, v14

    move-object v14, v12

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Lcom/qiniu/pili/droid/shortvideo/core/k$a;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/k;IJJIIJZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    invoke-direct {v14, v15}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v14}, Ljava/lang/Thread;->start()V

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "extractVideoToGIF - "

    move-object/from16 v2, v16

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    :goto_0
    move-object v2, v14

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "Illegal parameter:gifFps. Gif frame rate should be an positive number that does not exceed 120!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6
    :goto_1
    move-object v2, v14

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "Illegal parameter:startTimeMs & endTimeMs. endTimeMs should be greater than startTimeMs as positive integer!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/List;IZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;IZ",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")V"
        }
    .end annotation

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->U:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1, p5}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/k;Ljava/util/List;IZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;->run()V

    return-void
.end method

.method public a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->T:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1, p5}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/s/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    :cond_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/s/b;->b(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Ljava/lang/String;",
            "FF",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v1, p0

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/b;->W:Lcom/qiniu/pili/droid/shortvideo/core/b;

    move-object/from16 v11, p8

    invoke-virtual {v0, v2, v11}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return v0

    :cond_0
    :try_start_1
    iget-object v0, v1, Lcom/qiniu/pili/droid/shortvideo/core/k;->e:Lcom/qiniu/droid/shortvideo/s/a;

    if-nez v0, :cond_1

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/a;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/s/a;-><init>()V

    iput-object v0, v1, Lcom/qiniu/pili/droid/shortvideo/core/k;->e:Lcom/qiniu/droid/shortvideo/s/a;

    :cond_1
    iget-object v3, v1, Lcom/qiniu/pili/droid/shortvideo/core/k;->e:Lcom/qiniu/droid/shortvideo/s/a;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    invoke-virtual/range {v3 .. v11}, Lcom/qiniu/droid/shortvideo/s/a;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Ljava/lang/String;FFLcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    move-object v0, p0

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v1

    sget-object v2, Lcom/qiniu/pili/droid/shortvideo/core/b;->V:Lcom/qiniu/pili/droid/shortvideo/core/b;

    move-object/from16 v10, p7

    invoke-virtual {v1, v2, v10}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    return v1

    :cond_0
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/k;->d:Lcom/qiniu/droid/shortvideo/t/a;

    if-nez v1, :cond_1

    new-instance v1, Lcom/qiniu/droid/shortvideo/t/a;

    invoke-direct {v1}, Lcom/qiniu/droid/shortvideo/t/a;-><init>()V

    iput-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/k;->d:Lcom/qiniu/droid/shortvideo/t/a;

    :cond_1
    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/k;->d:Lcom/qiniu/droid/shortvideo/t/a;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-virtual/range {v3 .. v10}, Lcom/qiniu/droid/shortvideo/t/a;->a(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v1

    return v1
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->e:Lcom/qiniu/droid/shortvideo/s/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/a;->a()V

    :cond_0
    return-void
.end method

.method public b(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;",
            "Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;",
            ")Z"
        }
    .end annotation

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/b;->S:Lcom/qiniu/pili/droid/shortvideo/core/b;

    invoke-virtual {v0, v1, p5}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/b;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/s/b;-><init>()V

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    :cond_1
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/droid/shortvideo/s/b;->a(Ljava/util/List;Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)Z

    move-result p1

    return p1
.end method

.method public c()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "ShortVideoComposerCore"

    const-string v2, "No working gif thread to cancel"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k;->c:Lcom/qiniu/droid/shortvideo/s/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/s/b;->a()V

    :cond_0
    return-void
.end method
