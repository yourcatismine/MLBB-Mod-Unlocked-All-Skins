.class Lcom/bytedance/apm6/consumer/slardar/send/g;
.super Ljava/lang/Object;
.source "UploadLogManager.java"


# static fields
.field private static final a:Ljava/lang/String; = "debug_sender_number"

.field private static final b:Ljava/lang/String; = "debug_sender_sid"

.field private static final c:Ljava/lang/String; = "debug_total_bytes"

.field private static final d:Ljava/lang/String; = "debug_total_count"

.field private static final e:Ljava/lang/String; = "debug_merge_file_count"

.field private static final f:Ljava/lang/String; = "debug_left_file_count"

.field private static final g:Ljava/lang/String; = "debug_second_file_count"

.field private static final h:Ljava/lang/String; = "_debug_self"

.field private static i:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/consumer/slardar/send/f;",
            ">;"
        }
    .end annotation
.end field

.field private static final l:Lcom/bytedance/apm6/consumer/slardar/send/f$a;

.field private static final m:Lcom/bytedance/apm6/consumer/slardar/send/f$c;

.field private static final n:Lcom/bytedance/apm6/consumer/slardar/send/f$b;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/g;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    const-string v0, "tracing"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/g;->j:Ljava/util/List;

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/send/f$a;

    invoke-direct {v0}, Lcom/bytedance/apm6/consumer/slardar/send/f$a;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/g;->l:Lcom/bytedance/apm6/consumer/slardar/send/f$a;

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/send/f$c;

    invoke-direct {v1}, Lcom/bytedance/apm6/consumer/slardar/send/f$c;-><init>()V

    sput-object v1, Lcom/bytedance/apm6/consumer/slardar/send/g;->m:Lcom/bytedance/apm6/consumer/slardar/send/f$c;

    new-instance v2, Lcom/bytedance/apm6/consumer/slardar/send/f$b;

    invoke-direct {v2}, Lcom/bytedance/apm6/consumer/slardar/send/f$b;-><init>()V

    sput-object v2, Lcom/bytedance/apm6/consumer/slardar/send/g;->n:Lcom/bytedance/apm6/consumer/slardar/send/f$b;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sput-object v3, Lcom/bytedance/apm6/consumer/slardar/send/g;->k:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lorg/json/JSONObject;)Lcom/bytedance/apm6/consumer/slardar/send/f;
    .locals 1

    const-string v0, "log_type"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->EXCEPTION_TYPE:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/bytedance/apm6/consumer/slardar/send/g;->l:Lcom/bytedance/apm6/consumer/slardar/send/f$a;

    return-object p0

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/g;->j:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/bytedance/apm6/consumer/slardar/send/g;->m:Lcom/bytedance/apm6/consumer/slardar/send/f$c;

    return-object p0

    :cond_1
    sget-object p0, Lcom/bytedance/apm6/consumer/slardar/send/g;->n:Lcom/bytedance/apm6/consumer/slardar/send/f$b;

    return-object p0
.end method

.method private static a(Ljava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/consumer/slardar/persistent/b;",
            ">;>;)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendLog: input sendList merged into "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " group(s)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    sget-object v5, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v6, "----------------"

    invoke-static {v5, v6}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/b;->getInstance()Lcom/bytedance/apm6/consumer/slardar/header/b;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/bytedance/apm6/consumer/slardar/header/b;->getHeaderInfo(Ljava/lang/String;)Lcom/bytedance/apm6/consumer/slardar/header/a;

    move-result-object v3

    sget-object v5, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "group "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v2, 0x1

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " header:"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    sget-object v3, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "  log["

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "]="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/apm6/consumer/slardar/persistent/b;

    invoke-virtual {v7}, Lcom/bytedance/apm6/consumer/slardar/persistent/b;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    sget-object v2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    invoke-static {v2, v6}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v2, v8

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static getUploadType()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/consumer/slardar/send/f;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/g;->k:Ljava/util/List;

    return-object v0
.end method

.method public static serialize(Ljava/util/List;I)Ljava/util/Map;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/consumer/slardar/persistent/a;",
            ">;I)",
            "Ljava/util/Map<",
            "Lcom/bytedance/apm6/consumer/slardar/send/f;",
            "[B>;"
        }
    .end annotation

    const-string v0, "seq_no"

    const-string v1, "_debug_self"

    :try_start_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v3

    int-to-long v3, v3

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-wide/16 v6, 0x0

    move-wide v8, v6

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/bytedance/apm6/consumer/slardar/persistent/a;

    invoke-virtual {v10}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getStartID()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    if-nez v13, :cond_0

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v2, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v10}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getTotalBytes()I

    move-result v11

    int-to-long v11, v11

    add-long/2addr v6, v11

    invoke-virtual {v10}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getTotalCount()I

    move-result v11

    int-to-long v11, v11

    add-long/2addr v8, v11

    invoke-virtual {v10}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getLogList()Ljava/util/List;

    move-result-object v10

    invoke-interface {v13, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lcom/bytedance/apm6/consumer/slardar/send/g;->a(Ljava/util/Map;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/a;->a()Lcom/bytedance/apm6/consumer/slardar/send/a;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedance/apm6/consumer/slardar/send/a;->b()Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    array-length v5, v5

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Long;

    invoke-interface {v2, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    if-nez v15, :cond_3

    goto :goto_2

    :cond_3
    move-object/from16 v16, v2

    const/4 v10, 0x0

    :goto_3
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    if-ge v10, v2, :cond_9

    invoke-interface {v15, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm6/consumer/slardar/persistent/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v17, v13

    :try_start_1
    new-instance v13, Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v18, v15

    :try_start_2
    new-instance v15, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/bytedance/apm6/consumer/slardar/persistent/b;->getData()[B

    move-result-object v2

    invoke-direct {v15, v2}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v13, v15}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {v13}, Lcom/bytedance/apm6/consumer/slardar/send/g;->a(Lorg/json/JSONObject;)Lcom/bytedance/apm6/consumer/slardar/send/f;

    move-result-object v2

    instance-of v15, v2, Lcom/bytedance/apm6/consumer/slardar/send/f$b;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v15, :cond_6

    :try_start_4
    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_4

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v13, v1, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_4
    move-object/from16 v19, v1

    :try_start_5
    const-string v1, "debug_sender_number"

    sget-object v20, Lcom/bytedance/apm6/consumer/slardar/send/g;->i:Ljava/util/concurrent/atomic/AtomicInteger;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move/from16 v21, v10

    :try_start_6
    invoke-virtual/range {v20 .. v20}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v10

    invoke-virtual {v15, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "debug_sender_sid"
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object/from16 v20, v11

    :try_start_7
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getStartId()J

    move-result-wide v10

    invoke-virtual {v15, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "debug_total_bytes"

    invoke-virtual {v15, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "debug_total_count"

    invoke-virtual {v15, v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "debug_merge_file_count"

    invoke-virtual {v15, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "debug_second_file_count"

    invoke-virtual {v15, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "debug_left_file_count"
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move/from16 v10, p1

    :try_start_8
    invoke-virtual {v15, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_4

    :catch_0
    move/from16 v10, p1

    move-object/from16 v20, v11

    goto :goto_4

    :catch_1
    move-object/from16 v19, v1

    :catch_2
    move/from16 v21, v10

    move-object/from16 v20, v11

    :catch_3
    move/from16 v10, p1

    :catch_4
    :goto_4
    :try_start_9
    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    move-object/from16 v1, v20

    goto :goto_5

    :cond_6
    move-object/from16 v19, v1

    move/from16 v21, v10

    move/from16 v10, p1

    move-object v1, v11

    :goto_5
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map;

    if-nez v11, :cond_7

    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v1, v2, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    invoke-interface {v11, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v11, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    invoke-interface {v11, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONArray;

    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_7

    :catch_5
    move-object/from16 v19, v1

    move/from16 v21, v10

    move-object v1, v11

    goto :goto_6

    :catch_6
    move-object/from16 v19, v1

    move/from16 v21, v10

    move-object v1, v11

    move-object/from16 v18, v15

    :goto_6
    move/from16 v10, p1

    :goto_7
    add-int/lit8 v2, v21, 0x1

    move-object v11, v1

    move v10, v2

    move-object/from16 v13, v17

    move-object/from16 v15, v18

    move-object/from16 v1, v19

    goto/16 :goto_3

    :cond_9
    move/from16 v10, p1

    move-object/from16 v2, v16

    goto/16 :goto_2

    :cond_a
    move-object v1, v11

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/consumer/slardar/send/f;

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    invoke-interface {v3, v4}, Lcom/bytedance/apm6/consumer/slardar/send/f;->serialize(Ljava/util/HashMap;)[B

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_b
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v1

    sget-object v2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "seqNoList:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/bytedance/apm/logging/c;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :cond_c
    return-object v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v2, "LogSender serialize failed."

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method
