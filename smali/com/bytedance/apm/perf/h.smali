.class public Lcom/bytedance/apm/perf/h;
.super Lcom/bytedance/apm/perf/a;
.source "StorageCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/h$c;,
        Lcom/bytedance/apm/perf/h$a;,
        Lcom/bytedance/apm/perf/h$d;,
        Lcom/bytedance/apm/perf/h$b;
    }
.end annotation


# static fields
.field private static final c:Ljava/lang/String; = "MonitorStorage"

.field private static final d:Ljava/lang/String; = "internal"

.field private static final e:Ljava/lang/String; = "external"

.field private static final f:J = 0x40000000L

.field private static m:J = 0x400000000L

.field private static o:Ljava/lang/String;

.field private static q:Ljava/lang/String;


# instance fields
.field private A:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private B:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private C:Lcom/bytedance/apm/util/ak;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm/perf/h$b;",
            ">;"
        }
    .end annotation
.end field

.field private D:Lcom/bytedance/apm/util/ak;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm/perf/h$b;",
            ">;"
        }
    .end annotation
.end field

.field private E:Lcom/bytedance/apm/util/ak;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm/util/ak<",
            "Lcom/bytedance/apm/perf/h$d;",
            ">;"
        }
    .end annotation
.end field

.field private g:Z

.field private h:Z

.field private i:J

.field private j:J

.field private k:I

.field private l:J

.field private n:Lcom/bytedance/apm/listener/e;

.field private p:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:J

.field private t:J

.field private u:J

.field private v:J

.field private w:Z

.field private x:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm/perf/h$a;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private z:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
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

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    const-wide/32 v0, 0x1f400000

    iput-wide v0, p0, Lcom/bytedance/apm/perf/h;->i:J

    iput-wide v0, p0, Lcom/bytedance/apm/perf/h;->j:J

    const/16 v0, 0x14

    iput v0, p0, Lcom/bytedance/apm/perf/h;->k:I

    const-wide v0, 0x9a7ec800L

    iput-wide v0, p0, Lcom/bytedance/apm/perf/h;->l:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->y:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->z:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->B:Ljava/util/List;

    const-string v0, "disk"

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->a:Ljava/lang/String;

    return-void
.end method

.method private a(JLjava/math/BigDecimal;)F
    .locals 1

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1, p2}, Ljava/math/BigDecimal;-><init>(J)V

    const/4 p1, 0x4

    invoke-virtual {v0, p3, p1, p1}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;II)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method private a(J)J
    .locals 2

    const-wide/32 v0, 0x40000000

    div-long/2addr p1, v0

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/perf/h;->i:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/h;->s:J

    return-wide p1
.end method

.method private a(Ljava/io/File;)J
    .locals 6

    const-wide/16 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    array-length v2, p1

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0, v4}, Lcom/bytedance/apm/perf/h;->a(Ljava/io/File;)J

    move-result-wide v4

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-wide v0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    return-wide v0
.end method

.method private static a(Lcom/bytedance/apm/util/ak;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/apm/util/ak<",
            "+",
            "Lcom/bytedance/apm/perf/h$b;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {p0}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/perf/h$b;

    invoke-static {v1}, Lcom/bytedance/apm/perf/h$b;->a(Lcom/bytedance/apm/perf/h$b;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private a(JJJJ)V
    .locals 17

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    const-string v9, "disk: data: "

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v10

    if-eqz v10, :cond_0

    sget-object v10, Lcom/bytedance/apm/logging/b;->TAG_PERF:Ljava/lang/String;

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " , cache: "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " , total: "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " , free: "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x0

    aput-object v9, v11, v12

    invoke-static {v10, v11}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    sget-wide v9, Lcom/bytedance/apm/perf/h;->m:J

    cmp-long v11, v1, v9

    if-lez v11, :cond_1

    move-wide v11, v9

    goto :goto_0

    :cond_1
    move-wide v11, v1

    :goto_0
    cmp-long v13, v3, v9

    if-lez v13, :cond_2

    goto :goto_1

    :cond_2
    move-wide v9, v3

    :goto_1
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    const-wide/16 v14, 0x0

    cmp-long v16, v1, v14

    if-lez v16, :cond_3

    const-string v1, "data"

    invoke-virtual {v13, v1, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_3
    cmp-long v1, v3, v14

    if-lez v1, :cond_4

    const-string v1, "cache"

    invoke-virtual {v13, v1, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_4
    cmp-long v1, v5, v14

    if-lez v1, :cond_5

    const-string v1, "total"

    invoke-direct {v0, v5, v6}, Lcom/bytedance/apm/perf/h;->a(J)J

    move-result-wide v2

    invoke-virtual {v13, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_5
    cmp-long v1, v7, v14

    if-lez v1, :cond_6

    const-string v1, "rom_free"

    invoke-direct {v0, v7, v8}, Lcom/bytedance/apm/perf/h;->a(J)J

    move-result-wide v2

    invoke-virtual {v13, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_6
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-boolean v2, v0, Lcom/bytedance/apm/perf/h;->h:Z

    if-eqz v2, :cond_16

    iget-wide v2, v0, Lcom/bytedance/apm/perf/h;->i:J

    cmp-long v4, v11, v2

    if-lez v4, :cond_16

    iget-object v2, v0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    if-eqz v2, :cond_9

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, v0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    invoke-virtual {v3}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/perf/h$b;

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/h$b;->toJSON()Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_2

    :cond_8
    const-string v3, "top_usage"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_9
    iget-object v2, v0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    if-eqz v2, :cond_c

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, v0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    invoke-virtual {v3}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_a
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/perf/h$b;

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/h$b;->toJSON()Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_3

    :cond_b
    const-string v3, "exception_folders"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_c
    iget-object v2, v0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    if-eqz v2, :cond_f

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    iget-object v3, v0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    invoke-virtual {v3}, Lcom/bytedance/apm/util/ak;->sortedList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/apm/perf/h$d;

    invoke-virtual {v4}, Lcom/bytedance/apm/perf/h$d;->toJSON()Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :cond_e
    const-string v3, "outdated_files"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_f
    iget-object v2, v0, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    if-eqz v2, :cond_14

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_14

    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v11, v12}, Ljava/math/BigDecimal;-><init>(J)V

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    iget-object v4, v0, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/apm/perf/h$a;

    invoke-direct {v0, v5}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/perf/h$a;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_10

    iput v7, v5, Lcom/bytedance/apm/perf/h$a;->sizeRate:F

    goto :goto_6

    :cond_10
    iget-wide v8, v5, Lcom/bytedance/apm/perf/h$a;->size:J

    invoke-direct {v0, v8, v9, v2}, Lcom/bytedance/apm/perf/h;->a(JLjava/math/BigDecimal;)F

    move-result v6

    iput v6, v5, Lcom/bytedance/apm/perf/h$a;->sizeRate:F

    :goto_6
    iget-object v6, v5, Lcom/bytedance/apm/perf/h$a;->nextDisk:Ljava/util/List;

    if-eqz v6, :cond_12

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_12

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bytedance/apm/perf/h$a;

    invoke-direct {v0, v8}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/perf/h$a;)Z

    move-result v9

    if-eqz v9, :cond_11

    iput v7, v8, Lcom/bytedance/apm/perf/h$a;->sizeRate:F

    goto :goto_7

    :cond_11
    iget-wide v9, v8, Lcom/bytedance/apm/perf/h$a;->size:J

    invoke-direct {v0, v9, v10, v2}, Lcom/bytedance/apm/perf/h;->a(JLjava/math/BigDecimal;)F

    move-result v9

    iput v9, v8, Lcom/bytedance/apm/perf/h$a;->sizeRate:F

    goto :goto_7

    :cond_12
    invoke-virtual {v5}, Lcom/bytedance/apm/perf/h$a;->toJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_5

    :cond_13
    const-string v2, "disk_info"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_14
    iget-object v2, v0, Lcom/bytedance/apm/perf/h;->n:Lcom/bytedance/apm/listener/e;

    if-eqz v2, :cond_15

    iget-object v2, v0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    invoke-static {v2}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/util/ak;)Ljava/util/List;

    move-result-object v2

    iget-object v3, v0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    invoke-static {v3}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/util/ak;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    invoke-static {v4}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/util/ak;)Ljava/util/List;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v5

    new-instance v6, Lcom/bytedance/apm/perf/h$1;

    move-object/from16 p1, v6

    move-object/from16 p2, p0

    move-wide/from16 p3, v11

    move-object/from16 p5, v2

    move-object/from16 p6, v3

    move-object/from16 p7, v4

    invoke-direct/range {p1 .. p7}, Lcom/bytedance/apm/perf/h$1;-><init>(Lcom/bytedance/apm/perf/h;JLjava/util/List;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v5, v6}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    :cond_15
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    iput-object v2, v0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    iput-object v2, v0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    iput-object v2, v0, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    :cond_16
    new-instance v2, Lcom/bytedance/apm/data/type/f;

    const-string v3, "disk"

    const-string v4, "storageUsed"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v13

    move-object/from16 p6, v6

    move-object/from16 p7, v1

    invoke-direct/range {p1 .. p7}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/perf/h;->a(Lcom/bytedance/apm/data/type/f;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h;Ljava/lang/String;JII)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/bytedance/apm/perf/h;->a(Ljava/lang/String;JII)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/h;Ljava/lang/String;JIJ)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/bytedance/apm/perf/h;->a(Ljava/lang/String;JIJ)V

    return-void
.end method

.method private a(Ljava/io/File;IZLjava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "IZ",
            "Ljava/util/List<",
            "Lcom/bytedance/apm/perf/h$a;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x2

    if-gt p2, v0, :cond_a

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const-string v2, "custom"

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_8

    if-eqz p3, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_6

    array-length v1, p1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    array-length v1, p1

    :goto_0
    if-ge v3, v1, :cond_a

    aget-object v2, p1, v3

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    new-instance v5, Lcom/bytedance/apm/perf/h$a;

    invoke-direct {v5, v4}, Lcom/bytedance/apm/perf/h$a;-><init>(Lcom/bytedance/apm/perf/h$1;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v6

    iput-boolean v6, v5, Lcom/bytedance/apm/perf/h$a;->isFolder:Z

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/bytedance/apm/perf/h$a;->path:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_4

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v5, Lcom/bytedance/apm/perf/h$a;->nextDisk:Ljava/util/List;

    if-ne p2, v0, :cond_3

    invoke-direct {p0, v2}, Lcom/bytedance/apm/perf/h;->a(Ljava/io/File;)J

    move-result-wide v7

    iput-wide v7, v5, Lcom/bytedance/apm/perf/h$a;->size:J

    :cond_3
    add-int/lit8 v7, p2, 0x1

    invoke-direct {p0, v2, v7, p3, v6}, Lcom/bytedance/apm/perf/h;->a(Ljava/io/File;IZLjava/util/List;)V

    invoke-interface {p4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    iput-wide v6, v5, Lcom/bytedance/apm/perf/h$a;->size:J

    invoke-interface {p4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    :goto_2
    return-void

    :cond_7
    new-instance p2, Lcom/bytedance/apm/perf/h$a;

    invoke-direct {p2, v4}, Lcom/bytedance/apm/perf/h$a;-><init>(Lcom/bytedance/apm/perf/h$1;)V

    const/4 p3, 0x1

    iput-boolean p3, p2, Lcom/bytedance/apm/perf/h$a;->isFolder:Z

    iput-object v2, p2, Lcom/bytedance/apm/perf/h$a;->reportType:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/bytedance/apm/perf/h$a;->path:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/h;->a(Ljava/io/File;)J

    move-result-wide v0

    iput-wide v0, p2, Lcom/bytedance/apm/perf/h$a;->size:J

    invoke-interface {p4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    new-instance p2, Lcom/bytedance/apm/perf/h$a;

    invoke-direct {p2, v4}, Lcom/bytedance/apm/perf/h$a;-><init>(Lcom/bytedance/apm/perf/h$1;)V

    iput-boolean v3, p2, Lcom/bytedance/apm/perf/h$a;->isFolder:Z

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/bytedance/apm/perf/h$a;->path:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p2, Lcom/bytedance/apm/perf/h$a;->size:J

    if-nez p3, :cond_9

    iput-object v2, p2, Lcom/bytedance/apm/perf/h$a;->reportType:Ljava/lang/String;

    :cond_9
    invoke-interface {p4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    :goto_3
    return-void
.end method

.method private a(Ljava/lang/String;J)V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "appendExceptionFileQueue: path: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "MonitorStorage"

    invoke-static {v2, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    sget-wide v2, Lcom/bytedance/apm/perf/h;->m:J

    cmp-long v0, p2, v2

    if-lez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    if-nez v0, :cond_2

    new-instance v0, Lcom/bytedance/apm/util/ak;

    iget v2, p0, Lcom/bytedance/apm/perf/h;->k:I

    invoke-direct {v0, v2}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->C:Lcom/bytedance/apm/util/ak;

    new-instance v2, Lcom/bytedance/apm/perf/h$b;

    invoke-direct {v2, p1, p2, p3, v1}, Lcom/bytedance/apm/perf/h$b;-><init>(Ljava/lang/String;JI)V

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    return-void
.end method

.method private a(Ljava/lang/String;JII)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "appendExceptionFolderQueue: path: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":  size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " , accumulateNum: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " , num: "

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "MonitorStorage"

    invoke-static {v0, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-wide v0, Lcom/bytedance/apm/perf/h;->m:J

    cmp-long p4, p2, v0

    if-lez p4, :cond_1

    return-void

    :cond_1
    iget-object p4, p0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    if-nez p4, :cond_2

    new-instance p4, Lcom/bytedance/apm/util/ak;

    iget v0, p0, Lcom/bytedance/apm/perf/h;->k:I

    invoke-direct {p4, v0}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    iput-object p4, p0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    :cond_2
    iget-object p4, p0, Lcom/bytedance/apm/perf/h;->D:Lcom/bytedance/apm/util/ak;

    new-instance v0, Lcom/bytedance/apm/perf/h$b;

    invoke-direct {v0, p1, p2, p3, p5}, Lcom/bytedance/apm/perf/h$b;-><init>(Ljava/lang/String;JI)V

    invoke-virtual {p4, v0}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    return-void
.end method

.method private a(Ljava/lang/String;JIJ)V
    .locals 9

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "appendutdatedFileQueue: path: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "MonitorStorage"

    invoke-static {v1, v0}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    const-wide/32 v0, 0x19000

    cmp-long v2, p2, v0

    if-ltz v2, :cond_3

    sget-wide v0, Lcom/bytedance/apm/perf/h;->m:J

    cmp-long v2, p2, v0

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    if-nez v0, :cond_2

    new-instance v0, Lcom/bytedance/apm/util/ak;

    iget v1, p0, Lcom/bytedance/apm/perf/h;->k:I

    invoke-direct {v0, v1}, Lcom/bytedance/apm/util/ak;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->E:Lcom/bytedance/apm/util/ak;

    new-instance v8, Lcom/bytedance/apm/perf/h$d;

    move-object v1, v8

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    move-wide v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/apm/perf/h$d;-><init>(Ljava/lang/String;JIJ)V

    invoke-virtual {v0, v8}, Lcom/bytedance/apm/util/ak;->add(Ljava/lang/Comparable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private a(Lcom/bytedance/apm/perf/h$a;)Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p1, Lcom/bytedance/apm/perf/h$a;->path:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private b(J)J
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    iget-wide p1, p0, Lcom/bytedance/apm/perf/h;->l:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_0

    const-wide p1, 0xea515a000L

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    return-wide v0

    :cond_0
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/h;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/h;->t:J

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/h;)Lcom/bytedance/apm/listener/e;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/h;->n:Lcom/bytedance/apm/listener/e;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/h;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/perf/h;->j:J

    return-wide v0
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/h;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/h;->u:J

    return-wide p1
.end method

.method static synthetic d(Lcom/bytedance/apm/perf/h;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/h;->v:J

    return-wide p1
.end method

.method static synthetic d(Lcom/bytedance/apm/perf/h;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/h;->p:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic e(Lcom/bytedance/apm/perf/h;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/h;->r:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic g()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/perf/h;->o:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic h()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/perf/h;->q:Ljava/lang/String;

    return-object v0
.end method

.method private i()V
    .locals 6

    sget-object v0, Lcom/bytedance/apm/perf/h;->o:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm/perf/h;->o:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/apm/perf/h;->p:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/apm/perf/h;->q:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->r:Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->z:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "external"

    const-string v2, "internal"

    if-eqz v0, :cond_4

    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    sget-object v5, Lcom/bytedance/apm/perf/h;->o:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    sget-object v5, Lcom/bytedance/apm/perf/h;->q:Ljava/lang/String;

    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/bytedance/apm/perf/h;->y:Ljava/util/List;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lcom/bytedance/apm/perf/h;->B:Ljava/util/List;

    sget-object v5, Lcom/bytedance/apm/perf/h;->o:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/bytedance/apm/perf/h;->B:Ljava/util/List;

    sget-object v5, Lcom/bytedance/apm/perf/h;->q:Ljava/lang/String;

    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/h;->w:Z

    :cond_7
    return-void
.end method

.method private j()V
    .locals 10

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/d;->getUsedStorageSize(Landroid/content/Context;)J

    move-result-wide v2

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/d;->getUsedCacheSize(Landroid/content/Context;)J

    move-result-wide v4

    invoke-static {}, Lcom/bytedance/apm/util/d;->getDiskTotalSize()J

    move-result-wide v6

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v8

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lcom/bytedance/apm/perf/h;->a(JJJJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private k()V
    .locals 13

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/apm/perf/h;->checkExceptionDisk()V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/h;->s:J

    iget-wide v2, p0, Lcom/bytedance/apm/perf/h;->t:J

    add-long v5, v0, v2

    iget-wide v0, p0, Lcom/bytedance/apm/perf/h;->u:J

    iget-wide v2, p0, Lcom/bytedance/apm/perf/h;->v:J

    add-long v7, v0, v2

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v0

    invoke-static {}, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v2

    add-long v9, v0, v2

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v11

    move-object v4, p0

    invoke-direct/range {v4 .. v12}, Lcom/bytedance/apm/perf/h;->a(JJJJ)V

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v0

    const-string v1, "check_disk_last_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/apm/internal/c;->saveAsync(Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 9

    const-string v0, "dump_switch"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/h;->h:Z

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/bytedance/apm/internal/c;->getInstance()Lcom/bytedance/apm/internal/c;

    move-result-object v0

    const-string v2, "check_disk_last_time"

    invoke-virtual {v0, v2}, Lcom/bytedance/apm/internal/c;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/32 v2, 0x5265c00

    cmp-long v0, v4, v2

    if-gez v0, :cond_0

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_0

    iput-boolean v1, p0, Lcom/bytedance/apm/perf/h;->g:Z

    :cond_0
    const-string v0, "dump_threshold"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-wide/16 v5, 0x400

    if-lez v4, :cond_1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v7, v0

    mul-long v7, v7, v5

    mul-long v7, v7, v5

    iput-wide v7, p0, Lcom/bytedance/apm/perf/h;->i:J

    :cond_1
    const-string v0, "abnormal_folder_size"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v7, v0

    mul-long v7, v7, v5

    mul-long v7, v7, v5

    iput-wide v7, p0, Lcom/bytedance/apm/perf/h;->j:J

    :cond_2
    const-string v0, "dump_top_count"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_3

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/perf/h;->k:I

    :cond_3
    const-string v0, "outdated_days"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v4, v0

    mul-long v4, v4, v2

    iput-wide v4, p0, Lcom/bytedance/apm/perf/h;->l:J

    :cond_4
    const-string v0, "disk_customed_paths"

    invoke-static {p1, v0}, Lcom/bytedance/apm/util/w;->parseMapList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->y:Ljava/util/List;

    const-string v0, "ignored_relative_paths"

    invoke-static {p1, v0}, Lcom/bytedance/apm/util/w;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/perf/h;->z:Ljava/util/List;

    :cond_5
    const-string v0, "enable_collect_apm6"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_6

    iput-boolean v1, p0, Lcom/bytedance/apm/perf/h;->g:Z

    :cond_6
    return-void
.end method

.method protected a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected b()J
    .locals 2

    const-wide/32 v0, 0x1d4c0

    return-wide v0
.end method

.method public checkExceptionDisk()V
    .locals 18

    move-object/from16 v7, p0

    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/String;

    sget-object v0, Lcom/bytedance/apm/perf/h;->o:Ljava/lang/String;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    sget-object v0, Lcom/bytedance/apm/perf/h;->q:Ljava/lang/String;

    const/4 v11, 0x1

    aput-object v0, v9, v11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v7, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v8, :cond_d

    aget-object v0, v9, v12

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v2, v7, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    invoke-direct {v7, v1, v11, v11, v2}, Lcom/bytedance/apm/perf/h;->a(Ljava/io/File;IZLjava/util/List;)V

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/bytedance/apm/perf/h$c;

    const/4 v13, 0x0

    invoke-direct {v2, v7, v13}, Lcom/bytedance/apm/perf/h$c;-><init>(Lcom/bytedance/apm/perf/h;Lcom/bytedance/apm/perf/h$1;)V

    invoke-static {v2, v0}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lcom/bytedance/apm/perf/h$c;

    invoke-direct {v0, v7, v13}, Lcom/bytedance/apm/perf/h$c;-><init>(Lcom/bytedance/apm/perf/h;Lcom/bytedance/apm/perf/h$1;)V

    iput-object v0, v2, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_c

    array-length v1, v0

    if-nez v1, :cond_0

    goto/16 :goto_6

    :cond_0
    array-length v0, v0

    invoke-static {v2, v0}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;I)I

    new-instance v14, Ljava/util/LinkedList;

    invoke-direct {v14}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v14, v2}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    :cond_1
    invoke-virtual {v14}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {v14}, Ljava/util/LinkedList;->size()I

    move-result v15

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v15, :cond_1

    invoke-virtual {v14}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/h$c;

    if-nez v0, :cond_2

    move/from16 v17, v5

    move-object/from16 v16, v9

    goto/16 :goto_5

    :cond_2
    invoke-static {v0}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object v3, v7, Lcom/bytedance/apm/perf/h;->A:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    move-object/from16 v16, v9

    const-wide/16 v8, 0x0

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v6, v3, v8

    if-lez v6, :cond_4

    invoke-direct {v7, v1, v3, v4}, Lcom/bytedance/apm/perf/h;->a(Ljava/lang/String;J)V

    :cond_4
    iget-object v6, v0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    if-eqz v6, :cond_5

    iget-object v6, v0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    invoke-virtual {v6, v3, v4}, Lcom/bytedance/apm/perf/h$c;->appendChildInfo(J)V

    iget-object v0, v0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    invoke-static {v0}, Lcom/bytedance/apm/perf/h$c;->c(Lcom/bytedance/apm/perf/h$c;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-direct {v7, v10, v11}, Lcom/bytedance/apm/perf/h;->b(J)J

    move-result-wide v10

    cmp-long v0, v10, v8

    if-lez v0, :cond_5

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-wide v2, v3

    move v4, v6

    move/from16 v17, v5

    move-wide v5, v10

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/perf/h;->a(Ljava/lang/String;JIJ)V

    goto :goto_5

    :cond_5
    move/from16 v17, v5

    goto :goto_5

    :cond_6
    move/from16 v17, v5

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_9

    array-length v2, v1

    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    array-length v2, v1

    invoke-static {v0, v2}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;I)I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_b

    aget-object v4, v1, v3

    new-instance v5, Lcom/bytedance/apm/perf/h$c;

    invoke-direct {v5, v7, v13}, Lcom/bytedance/apm/perf/h$c;-><init>(Lcom/bytedance/apm/perf/h;Lcom/bytedance/apm/perf/h$1;)V

    iput-object v0, v5, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-static {v0}, Lcom/bytedance/apm/perf/h$c;->c(Lcom/bytedance/apm/perf/h$c;)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-direct {v7, v10, v11}, Lcom/bytedance/apm/perf/h;->b(J)J

    move-result-wide v10

    cmp-long v4, v10, v8

    if-lez v4, :cond_8

    const/4 v4, 0x1

    invoke-static {v5, v4}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;Z)Z

    invoke-static {v5, v10, v11}, Lcom/bytedance/apm/perf/h$c;->a(Lcom/bytedance/apm/perf/h$c;J)J

    :cond_8
    invoke-virtual {v14, v5}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_9
    :goto_3
    iget-object v0, v0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    invoke-virtual {v0, v8, v9}, Lcom/bytedance/apm/perf/h$c;->appendChildInfo(J)V

    goto :goto_5

    :cond_a
    :goto_4
    move/from16 v17, v5

    move-object/from16 v16, v9

    iget-object v0, v0, Lcom/bytedance/apm/perf/h$c;->parent:Lcom/bytedance/apm/perf/h$c;

    invoke-static {v0}, Lcom/bytedance/apm/perf/h$c;->b(Lcom/bytedance/apm/perf/h$c;)I

    :cond_b
    :goto_5
    add-int/lit8 v5, v17, 0x1

    move-object/from16 v9, v16

    const/4 v8, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto/16 :goto_1

    :cond_c
    :goto_6
    move-object/from16 v16, v9

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v9, v16

    const/4 v8, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto/16 :goto_0

    :cond_d
    iget-object v0, v7, Lcom/bytedance/apm/perf/h;->B:Ljava/util/List;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_e

    iget-object v0, v7, Lcom/bytedance/apm/perf/h;->B:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v7, v2, v4, v3, v1}, Lcom/bytedance/apm/perf/h;->a(Ljava/io/File;IZLjava/util/List;)V

    goto :goto_7

    :cond_e
    iget-object v0, v7, Lcom/bytedance/apm/perf/h;->x:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/perf/h$a;

    const-string v2, "normal"

    iget-object v3, v1, Lcom/bytedance/apm/perf/h$a;->reportType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, v1, Lcom/bytedance/apm/perf/h$a;->nextDisk:Ljava/util/List;

    if-eqz v2, :cond_f

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/perf/h$a;

    iget-wide v4, v1, Lcom/bytedance/apm/perf/h$a;->size:J

    iget-wide v8, v3, Lcom/bytedance/apm/perf/h$a;->size:J

    add-long/2addr v4, v8

    iput-wide v4, v1, Lcom/bytedance/apm/perf/h$a;->size:J

    goto :goto_8

    :cond_10
    return-void
.end method

.method public onStart()V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/h;->f()Z

    move-result v0

    iget-boolean v1, p0, Lcom/bytedance/apm/perf/h;->g:Z

    if-nez v1, :cond_3

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/perf/h;->i()V

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/h;->w:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/bytedance/apm/perf/h;->g:Z

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/apm/perf/h;->h:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/h;->k()V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/apm/perf/h;->j()V

    :goto_0
    iput-boolean v1, p0, Lcom/bytedance/apm/perf/h;->g:Z

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/h;->stop()V

    invoke-virtual {p0}, Lcom/bytedance/apm/perf/h;->destroy()V

    :cond_3
    :goto_1
    return-void
.end method

.method public setStorageCheckListener(Lcom/bytedance/apm/listener/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/h;->n:Lcom/bytedance/apm/listener/e;

    return-void
.end method
