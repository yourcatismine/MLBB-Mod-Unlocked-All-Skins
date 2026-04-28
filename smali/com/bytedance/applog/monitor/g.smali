.class Lcom/bytedance/applog/monitor/g;
.super Ljava/lang/Object;
.source "TransformUtils.java"


# static fields
.field static final a:Ljava/lang/String; = "key"

.field static final b:Ljava/lang/String; = "state"

.field static final c:Ljava/lang/String; = "total"

.field static final d:Ljava/lang/String; = "duration"

.field static final e:Ljava/lang/String; = "date"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Lcom/bytedance/applog/monitor/c$b;Lcom/bytedance/applog/monitor/c$b;)Lcom/bytedance/applog/monitor/c$b;
    .locals 5

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p0, :cond_1

    return-object p1

    :cond_1
    if-nez p1, :cond_2

    return-object p0

    :cond_2
    iget v0, p0, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget v1, p1, Lcom/bytedance/applog/monitor/c$b;->a:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->c:J

    iget-wide v2, p1, Lcom/bytedance/applog/monitor/c$b;->c:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->c:J

    iget-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->b:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_3

    iget-wide v0, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->b:J

    goto :goto_1

    :cond_3
    iget-wide v0, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    cmp-long v4, v0, v2

    iget-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->b:J

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    iget-wide v2, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    add-long/2addr v0, v2

    :goto_0
    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c$b;->b:J

    :goto_1
    return-object p0
.end method

.method static a([Ljava/util/HashMap;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/HashMap;",
            ")",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_4

    aget-object v2, p0, v1

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/applog/monitor/c$b;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v6, "key"

    invoke-static {}, Lcom/bytedance/applog/monitor/c$a;->values()[Lcom/bytedance/applog/monitor/c$a;

    move-result-object v7

    aget-object v7, v7, v1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "state"

    invoke-static {}, Lcom/bytedance/applog/monitor/c$c;->values()[Lcom/bytedance/applog/monitor/c$c;

    move-result-object v7

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v4, v7, v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "total"

    iget v6, v3, Lcom/bytedance/applog/monitor/c$b;->a:I

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "date"

    iget-wide v6, v3, Lcom/bytedance/applog/monitor/c$b;->c:J

    invoke-virtual {v5, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v6, v3, Lcom/bytedance/applog/monitor/c$b;->b:J

    const-wide/16 v8, -0x1

    cmp-long v4, v6, v8

    if-eqz v4, :cond_2

    const-string v4, "duration"

    iget-wide v6, v3, Lcom/bytedance/applog/monitor/c$b;->b:J

    invoke-virtual {v5, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_2
    const-string v3, "params_for_special"

    const-string v4, "applog_trace"

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method static a(Ljava/util/List;)[Ljava/util/HashMap;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)[",
            "Ljava/util/HashMap;"
        }
    .end annotation

    sget v0, Lcom/bytedance/applog/monitor/c;->b:I

    new-array v1, v0, [Ljava/util/HashMap;

    if-eqz p0, :cond_8

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    :try_start_0
    const-string v6, "key"

    sget-object v7, Lcom/bytedance/applog/monitor/c$a;->monitor_default:Lcom/bytedance/applog/monitor/c$a;

    invoke-virtual {v7}, Lcom/bytedance/applog/monitor/c$a;->name()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/bytedance/applog/monitor/c$a;->valueOf(Ljava/lang/String;)Lcom/bytedance/applog/monitor/c$a;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result v6

    const-string v7, "state"

    sget-object v8, Lcom/bytedance/applog/monitor/c$c;->monitor_default:Lcom/bytedance/applog/monitor/c$c;

    invoke-virtual {v8}, Lcom/bytedance/applog/monitor/c$c;->name()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/bytedance/applog/monitor/c$c;->valueOf(Ljava/lang/String;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v7

    invoke-virtual {v7}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "total"

    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v8, "duration"

    invoke-virtual {v2, v8, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    const-string v8, "date"

    const-wide/16 v9, 0x0

    invoke-virtual {v2, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    cmp-long v2, v11, v9

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {v2, v11, v12}, Lcom/bytedance/applog/monitor/c$b;-><init>(J)V

    iput v5, v2, Lcom/bytedance/applog/monitor/c$b;->a:I

    iput-wide v3, v2, Lcom/bytedance/applog/monitor/c$b;->b:J

    aget-object v3, v1, v6

    if-nez v3, :cond_2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    aput-object v3, v1, v6

    :cond_2
    aget-object v3, v1, v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_3
    :goto_1
    if-ge v5, v0, :cond_8

    aget-object p0, v1, v5

    if-nez p0, :cond_4

    goto/16 :goto_4

    :cond_4
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, p0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    :try_start_1
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6}, Lcom/bytedance/applog/monitor/c$c;->getStateById(I)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    const/4 v6, 0x0

    :goto_3
    invoke-static {v6}, Lcom/bytedance/applog/monitor/c$c;->getTodayState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v7

    invoke-static {v6}, Lcom/bytedance/applog/monitor/c$c;->getOldState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v6

    if-eqz v7, :cond_5

    if-eqz v6, :cond_5

    invoke-virtual {v7}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bytedance/applog/monitor/c$b;

    invoke-virtual {v6}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {p0, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/bytedance/applog/monitor/c$b;

    if-eqz v8, :cond_6

    iget-wide v10, v8, Lcom/bytedance/applog/monitor/c$b;->c:J

    invoke-static {v10, v11}, Lcom/bytedance/applog/monitor/f;->isToday(J)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-static {v8, v9}, Lcom/bytedance/applog/monitor/g;->a(Lcom/bytedance/applog/monitor/c$b;Lcom/bytedance/applog/monitor/c$b;)Lcom/bytedance/applog/monitor/c$b;

    move-result-object v9

    new-instance v8, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {v8}, Lcom/bytedance/applog/monitor/c$b;-><init>()V

    iput-wide v3, v8, Lcom/bytedance/applog/monitor/c$b;->b:J

    :cond_6
    invoke-virtual {v7}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_7
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    :cond_8
    :goto_5
    return-object v1
.end method

.method static varargs a([[Ljava/util/HashMap;)[Ljava/util/HashMap;
    .locals 17

    move-object/from16 v0, p0

    sget v1, Lcom/bytedance/applog/monitor/c;->b:I

    new-array v1, v1, [Ljava/util/HashMap;

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_8

    aget-object v5, v0, v4

    const/4 v6, 0x0

    :goto_1
    array-length v7, v5

    if-ge v6, v7, :cond_7

    aget-object v7, v5, v6

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Ljava/util/HashMap;->size()I

    move-result v8

    if-nez v8, :cond_0

    goto :goto_6

    :cond_0
    invoke-virtual {v7}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    :try_start_0
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bytedance/applog/monitor/c$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    const/4 v8, 0x0

    :goto_3
    aget-object v10, v1, v6

    if-nez v10, :cond_1

    new-instance v10, Ljava/util/HashMap;

    const/4 v11, 0x4

    invoke-direct {v10, v11}, Ljava/util/HashMap;-><init>(I)V

    aput-object v10, v1, v6

    :cond_1
    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/bytedance/applog/monitor/c$b;

    const-wide/16 v12, -0x1

    if-nez v11, :cond_2

    new-instance v11, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {v11}, Lcom/bytedance/applog/monitor/c$b;-><init>()V

    iput-wide v12, v11, Lcom/bytedance/applog/monitor/c$b;->b:J

    :cond_2
    if-nez v8, :cond_3

    goto :goto_2

    :cond_3
    iget v14, v11, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget v15, v8, Lcom/bytedance/applog/monitor/c$b;->a:I

    add-int/2addr v14, v15

    iput v14, v11, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget-wide v14, v11, Lcom/bytedance/applog/monitor/c$b;->b:J

    cmp-long v16, v14, v12

    if-nez v16, :cond_4

    iget-wide v12, v8, Lcom/bytedance/applog/monitor/c$b;->b:J

    iput-wide v12, v11, Lcom/bytedance/applog/monitor/c$b;->b:J

    goto :goto_5

    :cond_4
    iget-wide v14, v8, Lcom/bytedance/applog/monitor/c$b;->b:J

    cmp-long v16, v14, v12

    iget-wide v12, v11, Lcom/bytedance/applog/monitor/c$b;->b:J

    if-nez v16, :cond_5

    goto :goto_4

    :cond_5
    iget-wide v14, v8, Lcom/bytedance/applog/monitor/c$b;->b:J

    add-long/2addr v12, v14

    :goto_4
    iput-wide v12, v11, Lcom/bytedance/applog/monitor/c$b;->b:J

    :goto_5
    invoke-virtual {v10, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_6
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_8
    return-object v1
.end method

.method static b([Ljava/util/HashMap;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/HashMap;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/applog/monitor/d;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/bytedance/applog/monitor/g;->a([Ljava/util/HashMap;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    new-instance v2, Lcom/bytedance/applog/monitor/d;

    invoke-direct {v2, v1}, Lcom/bytedance/applog/monitor/d;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
