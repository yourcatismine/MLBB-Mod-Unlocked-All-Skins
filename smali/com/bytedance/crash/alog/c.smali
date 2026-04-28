.class public Lcom/bytedance/crash/alog/c;
.super Ljava/lang/Object;
.source "DefaultAlogUploadStrategy.java"

# interfaces
.implements Lcom/bytedance/crash/alog/e;


# instance fields
.field private a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getUploadAlogFiles(Ljava/lang/String;J)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    :cond_0
    iget-object v1, v0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    const-string v2, ":"

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/2addr v1, v3

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v4

    :cond_2
    :try_start_0
    new-instance v5, Ljava/io/File;

    move-object/from16 v6, p1

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_f

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_f

    iget-object v6, v0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, "-"

    if-eqz v6, :cond_3

    :try_start_1
    iget-object v6, v0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    invoke-virtual {v6, v2, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    iget-object v2, v0, Lcom/bytedance/crash/alog/c;->a:Ljava/lang/String;

    :goto_1
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    array-length v6, v5

    move-object v12, v7

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    :goto_2
    if-ge v13, v6, :cond_e

    aget-object v18, v5, v13

    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".hot"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_5

    :cond_4
    :goto_3
    const/4 v9, 0x0

    goto/16 :goto_5

    :cond_5
    if-eqz v1, :cond_6

    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_4

    :cond_6
    if-nez v1, :cond_7

    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_8

    goto :goto_3

    :cond_8
    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    array-length v9, v8

    const/4 v11, 0x4

    if-lt v9, v11, :cond_9

    const/4 v9, 0x3

    aget-object v8, v8, v9

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    move-wide/from16 v21, v8

    const/4 v9, 0x0

    goto :goto_4

    :cond_9
    if-eqz v8, :cond_a

    array-length v9, v8

    if-le v9, v3, :cond_a

    const/4 v9, 0x0

    aget-object v8, v8, v9

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v21

    goto :goto_4

    :cond_a
    const/4 v9, 0x0

    const-wide/16 v21, -0x1

    :goto_4
    const-wide/16 v19, 0x0

    cmp-long v8, p2, v19

    if-lez v8, :cond_b

    cmp-long v8, v21, p2

    if-lez v8, :cond_b

    goto :goto_5

    :cond_b
    cmp-long v8, v14, v21

    if-gez v8, :cond_c

    move-object v12, v7

    move-wide/from16 v16, v14

    move-object/from16 v7, v18

    move-wide/from16 v14, v21

    goto :goto_5

    :cond_c
    cmp-long v8, v16, v21

    if-gez v8, :cond_d

    move-object/from16 v12, v18

    move-wide/from16 v16, v21

    :cond_d
    :goto_5
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_e
    move-object v1, v7

    move-object v7, v12

    goto :goto_6

    :cond_f
    move-object v1, v7

    :goto_6
    if-eqz v7, :cond_10

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long v8, v2, v5

    if-lez v8, :cond_10

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    if-lez v7, :cond_11

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_11
    return-object v4
.end method
