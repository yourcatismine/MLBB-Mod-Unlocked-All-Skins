.class public Lcom/bytedance/apm/perf/methodtrace/a;
.super Ljava/lang/Object;
.source "MethodTraceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/methodtrace/a$a;
    }
.end annotation


# static fields
.field private static final a:I = 0x0

.field private static final b:I = 0x1

.field private static final c:I = 0x2000

.field private static final d:I = 0xff

.field private static volatile p:Lcom/bytedance/apm/perf/methodtrace/a;


# instance fields
.field private e:J

.field private f:[B

.field private g:I

.field private h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/bytedance/apm/perf/methodtrace/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private j:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/StackTraceElement;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field

.field private l:I

.field private volatile m:Z

.field private n:Lorg/json/JSONObject;

.field private o:Lcom/bytedance/monitor/util/thread/d;

.field private q:Lcom/bytedance/monitor/util/thread/e;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    new-instance v0, Lcom/bytedance/apm/perf/methodtrace/a$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/perf/methodtrace/a$1;-><init>(Lcom/bytedance/apm/perf/methodtrace/a;)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->q:Lcom/bytedance/monitor/util/thread/e;

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->o:Lcom/bytedance/monitor/util/thread/d;

    return-void
.end method

.method private static a(II)B
    .locals 0

    shr-int/2addr p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    return p0
.end method

.method private static a(JI)B
    .locals 2

    shr-long/2addr p0, p2

    const-wide/16 v0, 0xff

    and-long/2addr p0, v0

    long-to-int p1, p0

    int-to-byte p0, p1

    return p0
.end method

.method private a(Ljava/lang/StackTraceElement;)I
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->j:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->j:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->j:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method private a()V
    .locals 14

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->k:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/Thread;

    if-nez v6, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v6}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v6}, Ljava/lang/Thread;->getId()J

    move-result-wide v9

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/methodtrace/a$a;

    const-wide/16 v11, 0x3e8

    if-nez v0, :cond_2

    new-instance v13, Lcom/bytedance/apm/perf/methodtrace/a$a;

    invoke-virtual {v6}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    mul-long v3, v0, v11

    const/4 v5, 0x0

    move-object v0, v13

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/perf/methodtrace/a$a;-><init>(Lcom/bytedance/apm/perf/methodtrace/a;Ljava/lang/String;J[Ljava/lang/StackTraceElement;)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-virtual {v6}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, v13

    goto :goto_1

    :cond_2
    move-object v3, v0

    :goto_1
    invoke-virtual {v6}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    mul-long v5, v0, v11

    move-object v0, p0

    move-wide v1, v9

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JLcom/bytedance/apm/perf/methodtrace/a$a;[Ljava/lang/StackTraceElement;J)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->i:Ljava/util/Set;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(J)V

    goto :goto_2

    :cond_4
    iput-object v7, p0, Lcom/bytedance/apm/perf/methodtrace/a;->i:Ljava/util/Set;

    return-void
.end method

.method private a(I)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/4 v2, 0x0

    invoke-static {p1, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(II)B

    move-result v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x8

    invoke-static {p1, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(II)B

    move-result p1

    aput-byte p1, v0, v1

    return-void
.end method

.method private a(J)V
    .locals 12

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/perf/methodtrace/a$a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    iget-wide v3, p0, Lcom/bytedance/apm/perf/methodtrace/a;->e:J

    sub-long v3, v1, v3

    long-to-int v4, v3

    iget-wide v5, v0, Lcom/bytedance/apm/perf/methodtrace/a$a;->b:J

    sub-long/2addr v1, v5

    long-to-int v2, v1

    const/4 v1, 0x0

    :goto_0
    iget-object v3, v0, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    array-length v3, v3

    if-ge v1, v3, :cond_1

    iget-object v3, v0, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    aget-object v10, v3, v1

    const/4 v11, 0x1

    move-object v5, p0

    move-wide v6, p1

    move v8, v2

    move v9, v4

    invoke-direct/range {v5 .. v11}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JIILjava/lang/StackTraceElement;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    iput-object p1, v0, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    return-void
.end method

.method private a(JIILjava/lang/StackTraceElement;I)V
    .locals 4

    iget v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v1, v0, 0xe

    iget-object v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    array-length v3, v2

    if-lt v1, v3, :cond_0

    array-length v1, v2

    add-int/lit16 v1, v1, 0x2000

    new-array v1, v1, [B

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    :cond_0
    long-to-int p2, p1

    invoke-direct {p0, p2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(I)V

    invoke-direct {p0, p5}, Lcom/bytedance/apm/perf/methodtrace/a;->a(Ljava/lang/StackTraceElement;)I

    move-result p1

    shl-int/lit8 p1, p1, 0x2

    or-int/2addr p1, p6

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/methodtrace/a;->b(I)V

    invoke-direct {p0, p3}, Lcom/bytedance/apm/perf/methodtrace/a;->b(I)V

    invoke-direct {p0, p4}, Lcom/bytedance/apm/perf/methodtrace/a;->b(I)V

    return-void
.end method

.method private a(JLcom/bytedance/apm/perf/methodtrace/a$a;[Ljava/lang/StackTraceElement;J)V
    .locals 15

    move-object v7, p0

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    iget-wide v0, v7, Lcom/bytedance/apm/perf/methodtrace/a;->e:J

    sub-long v0, p5, v0

    long-to-int v10, v0

    iget-wide v0, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->b:J

    sub-long v0, p5, v0

    long-to-int v11, v0

    iget-object v0, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    if-eqz v0, :cond_4

    iget-object v0, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    iget-object v0, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    array-length v1, v9

    add-int/lit8 v1, v1, -0x1

    move v12, v0

    move v13, v1

    :goto_0
    if-ltz v12, :cond_1

    if-ltz v13, :cond_1

    iget-object v0, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    aget-object v0, v0, v12

    aget-object v1, v9, v13

    invoke-virtual {v0, v1}, Ljava/lang/StackTraceElement;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 v12, v12, -0x1

    add-int/lit8 v13, v13, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    const/4 v14, 0x0

    :goto_1
    if-gt v14, v12, :cond_2

    iget-object v0, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    aget-object v5, v0, v14

    const/4 v6, 0x1

    move-object v0, p0

    move-wide/from16 v1, p1

    move v3, v11

    move v4, v10

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JIILjava/lang/StackTraceElement;I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    if-ltz v13, :cond_3

    aget-object v5, v9, v13

    const/4 v6, 0x0

    move-object v0, p0

    move-wide/from16 v1, p1

    move v3, v11

    move v4, v10

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JIILjava/lang/StackTraceElement;I)V

    add-int/lit8 v13, v13, -0x1

    goto :goto_2

    :cond_3
    iput-object v9, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    iget-object v0, v7, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_4
    :goto_3
    array-length v0, v9

    add-int/lit8 v0, v0, -0x1

    move v12, v0

    :goto_4
    if-ltz v12, :cond_5

    aget-object v5, v9, v12

    const/4 v6, 0x0

    move-object v0, p0

    move-wide/from16 v1, p1

    move v3, v11

    move v4, v10

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JIILjava/lang/StackTraceElement;I)V

    add-int/lit8 v12, v12, -0x1

    goto :goto_4

    :cond_5
    iput-object v9, v8, Lcom/bytedance/apm/perf/methodtrace/a$a;->c:[Ljava/lang/StackTraceElement;

    iget-object v0, v7, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->n:Lorg/json/JSONObject;

    const-string v1, "trace_data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm/data/type/d;

    const-string v1, "cpu_trace"

    iget-object v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->n:Lorg/json/JSONObject;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/methodtrace/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/methodtrace/a;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->l:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->l:I

    return v0
.end method

.method private b()V
    .locals 2

    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const v0, 0x574f4c53

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/methodtrace/a;->b(I)V

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/methodtrace/a;->a(I)V

    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/methodtrace/a;->a(I)V

    iget-wide v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->e:J

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/perf/methodtrace/a;->b(J)V

    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/methodtrace/a;->a(I)V

    return-void
.end method

.method private b(I)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/bytedance/apm/perf/methodtrace/a;->a(I)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x10

    invoke-static {p1, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(II)B

    move-result v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x18

    invoke-static {p1, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(II)B

    move-result p1

    aput-byte p1, v0, v1

    return-void
.end method

.method private b(J)V
    .locals 3

    long-to-int v0, p1

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/methodtrace/a;->b(I)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x20

    invoke-static {p1, p2, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JI)B

    move-result v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x28

    invoke-static {p1, p2, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JI)B

    move-result v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x30

    invoke-static {p1, p2, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JI)B

    move-result v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    iget v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v2, 0x38

    invoke-static {p1, p2, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(JI)B

    move-result p1

    aput-byte p1, v0, v1

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/perf/methodtrace/a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->l:I

    return p0
.end method

.method private c()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->o:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->q:Lcom/bytedance/monitor/util/thread/e;

    invoke-interface {v0, v1}, Lcom/bytedance/monitor/util/thread/d;->removeTask(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/bytedance/apm/perf/methodtrace/a;->a(J)V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    const/16 v1, 0x12

    if-le v0, v1, :cond_3

    invoke-direct {p0}, Lcom/bytedance/apm/perf/methodtrace/a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/perf/methodtrace/a;->a(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method private d()Ljava/lang/String;
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x190

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "*version\n3\ndata-file-overflow=false\nclock=dual\nelapsed-time-usec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    iget-wide v3, p0, Lcom/bytedance/apm/perf/methodtrace/a;->e:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\nnum-method-calls="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->j:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\nclock-call-overhead-nsec=zzz\nvm=art\npid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\n*threads\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "\n"

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\t"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/perf/methodtrace/a$a;

    iget-object v2, v2, Lcom/bytedance/apm/perf/methodtrace/a$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "*methods\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/bytedance/apm/perf/methodtrace/a;->j:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/StackTraceElement;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    const-string v8, "\t0x"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    shl-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\tat "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const-string v1, "*end\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->f:[B

    const/4 v2, 0x0

    iget v3, p0, Lcom/bytedance/apm/perf/methodtrace/a;->g:I

    invoke-static {v1, v2, v3, v6}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d(Lcom/bytedance/apm/perf/methodtrace/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/methodtrace/a;->c()V

    return-void
.end method

.method static synthetic e(Lcom/bytedance/apm/perf/methodtrace/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/methodtrace/a;->a()V

    return-void
.end method

.method static synthetic f(Lcom/bytedance/apm/perf/methodtrace/a;)Lcom/bytedance/monitor/util/thread/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->o:Lcom/bytedance/monitor/util/thread/d;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/methodtrace/a;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/perf/methodtrace/a;->p:Lcom/bytedance/apm/perf/methodtrace/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/perf/methodtrace/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/perf/methodtrace/a;->p:Lcom/bytedance/apm/perf/methodtrace/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-direct {v1}, Lcom/bytedance/apm/perf/methodtrace/a;-><init>()V

    sput-object v1, Lcom/bytedance/apm/perf/methodtrace/a;->p:Lcom/bytedance/apm/perf/methodtrace/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm/perf/methodtrace/a;->p:Lcom/bytedance/apm/perf/methodtrace/a;

    return-object v0
.end method


# virtual methods
.method public start(Ljava/util/List;Lorg/json/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;",
            "Lorg/json/JSONObject;",
            ")V"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->k:Ljava/util/List;

    iput-object p2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->n:Lorg/json/JSONObject;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->h:Ljava/util/Map;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    iput-wide p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->e:J

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->j:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->i:Ljava/util/Set;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    invoke-direct {p0}, Lcom/bytedance/apm/perf/methodtrace/a;->b()V

    const/16 p1, 0xc8

    iput p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->l:I

    iget-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a;->o:Lcom/bytedance/monitor/util/thread/d;

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/bytedance/apm/perf/methodtrace/a;->q:Lcom/bytedance/monitor/util/thread/e;

    invoke-interface {p1, p2}, Lcom/bytedance/monitor/util/thread/d;->post(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_1
    return-void
.end method

.method public stopTrace()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->m:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a;->o:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/bytedance/apm/perf/methodtrace/a$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/perf/methodtrace/a$2;-><init>(Lcom/bytedance/apm/perf/methodtrace/a;)V

    const-string v2, "stop-trace"

    invoke-static {v2, v1}, Lcom/bytedance/monitor/util/thread/c;->wrapTimeSensitiveTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bytedance/monitor/util/thread/d;->post(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_0
    return-void
.end method
