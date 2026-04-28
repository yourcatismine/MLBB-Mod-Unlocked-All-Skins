.class Lcom/bytedance/crash/anr/g;
.super Ljava/lang/Object;
.source "AnrAtribution.java"


# instance fields
.field private A:I

.field private final B:J

.field private a:F

.field private b:F

.field private c:F

.field private d:F

.field private e:F

.field private f:F

.field private g:F

.field private h:F

.field private i:F

.field private j:F

.field private k:F

.field private l:F

.field private m:F

.field private n:F

.field private o:F

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private r:I

.field private s:Lorg/json/JSONArray;

.field private t:Lorg/json/JSONObject;

.field private u:Lorg/json/JSONObject;

.field private v:Lorg/json/JSONObject;

.field private w:Lorg/json/JSONObject;

.field private x:Lorg/json/JSONArray;

.field private y:F

.field private final z:I


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/crash/anr/g;->r:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->v:Lorg/json/JSONObject;

    const/16 v1, 0x3e8

    iput v1, p0, Lcom/bytedance/crash/anr/g;->z:I

    iput v0, p0, Lcom/bytedance/crash/anr/g;->A:I

    const-wide/16 v0, 0x64

    iput-wide v0, p0, Lcom/bytedance/crash/anr/g;->B:J

    return-void
.end method

.method private b()I
    .locals 2

    iget v0, p0, Lcom/bytedance/crash/anr/g;->A:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x3e8

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->anrAtributeLongMessageTime(I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/anr/g;->A:I

    :cond_0
    iget v0, p0, Lcom/bytedance/crash/anr/g;->A:I

    return v0
.end method


# virtual methods
.method a()Ljava/lang/Float;
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/anr/g;->c:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method

.method a(FFFFF)V
    .locals 0

    iput p1, p0, Lcom/bytedance/crash/anr/g;->f:F

    iput p2, p0, Lcom/bytedance/crash/anr/g;->g:F

    iput p3, p0, Lcom/bytedance/crash/anr/g;->h:F

    iput p4, p0, Lcom/bytedance/crash/anr/g;->i:F

    iput p5, p0, Lcom/bytedance/crash/anr/g;->j:F

    return-void
.end method

.method a(ILjava/lang/Float;)V
    .locals 0

    iget-object p1, p0, Lcom/bytedance/crash/anr/g;->x:Lorg/json/JSONArray;

    if-nez p1, :cond_0

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/anr/g;->x:Lorg/json/JSONArray;

    :cond_0
    iget-object p1, p0, Lcom/bytedance/crash/anr/g;->x:Lorg/json/JSONArray;

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-void
.end method

.method a(Ljava/lang/Float;)V
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/anr/g;->c:F

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    add-float/2addr v0, p1

    iput v0, p0, Lcom/bytedance/crash/anr/g;->c:F

    return-void
.end method

.method a(Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;)V
    .locals 1

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/g;->s:Lorg/json/JSONArray;

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object p1, p0, Lcom/bytedance/crash/anr/g;->s:Lorg/json/JSONArray;

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object p1, p0, Lcom/bytedance/crash/anr/g;->s:Lorg/json/JSONArray;

    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    return-void
.end method

.method a(Ljava/lang/String;ILjava/lang/Float;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->u:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/g;->u:Lorg/json/JSONObject;

    :cond_0
    iget v0, p0, Lcom/bytedance/crash/anr/g;->r:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->p:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/anr/g;->r:I

    iput-object p1, p0, Lcom/bytedance/crash/anr/g;->q:Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->u:Lorg/json/JSONObject;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "process_name"

    invoke-static {v1, v2, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "cpu"

    invoke-static {p1, v1, p3}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p2, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;IIIJJJ)V
    .locals 1

    iget-object p1, p0, Lcom/bytedance/crash/anr/g;->w:Lorg/json/JSONObject;

    if-nez p1, :cond_0

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/anr/g;->w:Lorg/json/JSONObject;

    :cond_0
    const-string p1, "main"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    int-to-float p1, p4

    iput p1, p0, Lcom/bytedance/crash/anr/g;->y:F

    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "thread_name"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "cpu"

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "nice"

    invoke-virtual {p1, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "runTime"

    invoke-virtual {p1, p2, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo p2, "waitTime"

    invoke-virtual {p1, p2, p8, p9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "switchCount"

    invoke-virtual {p1, p2, p10, p11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/bytedance/crash/anr/g;->w:Lorg/json/JSONObject;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method b(FFFFF)V
    .locals 0

    iput p1, p0, Lcom/bytedance/crash/anr/g;->k:F

    iput p2, p0, Lcom/bytedance/crash/anr/g;->l:F

    iput p3, p0, Lcom/bytedance/crash/anr/g;->m:F

    iput p4, p0, Lcom/bytedance/crash/anr/g;->n:F

    iput p5, p0, Lcom/bytedance/crash/anr/g;->o:F

    return-void
.end method

.method b(Ljava/lang/Float;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/bytedance/crash/anr/g;->b:F

    return-void
.end method

.method b(Ljava/lang/String;ILjava/lang/Float;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->v:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/g;->v:Lorg/json/JSONObject;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->v:Lorg/json/JSONObject;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "process_name"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "cpu"

    invoke-virtual {p1, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method c(Ljava/lang/Float;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/bytedance/crash/anr/g;->a:F

    return-void
.end method

.method c(Ljava/lang/String;ILjava/lang/Float;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->t:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/g;->t:Lorg/json/JSONObject;

    :cond_0
    iget v0, p0, Lcom/bytedance/crash/anr/g;->r:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->p:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/anr/g;->r:I

    iput-object p1, p0, Lcom/bytedance/crash/anr/g;->q:Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->t:Lorg/json/JSONObject;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "process_name"

    invoke-static {v1, v2, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "cpu"

    invoke-static {p1, v1, p3}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p2, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method d(Ljava/lang/Float;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/bytedance/crash/anr/g;->d:F

    return-void
.end method

.method e(Ljava/lang/Float;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/bytedance/crash/anr/g;->e:F

    return-void
.end method

.method public getAnrAtribution()Lorg/json/JSONObject;
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "kswapd"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->a:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "mmcqd"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->b:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "kwork"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->c:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "system_server"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->d:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "lmkd"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->e:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "user"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->f:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "sys"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->g:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "iowait"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->h:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "minor"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->i:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "major"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->j:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "user2"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->k:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "sys2"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->l:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "iowait2"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->m:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "minor2"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->n:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "major2"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->o:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "process_name"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->p:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "top_cpu_process_name"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->q:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "top_cpu_process_is_anrapp"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->r:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "load"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->s:Lorg/json/JSONArray;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "before_cpu_list"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->t:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "after_cpu_list"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->u:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "cpu_thread_list"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->w:Lorg/json/JSONObject;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "dex2oat"

    iget-object v3, p0, Lcom/bytedance/crash/anr/g;->x:Lorg/json/JSONArray;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "main_thread_cpu"

    iget v3, p0, Lcom/bytedance/crash/anr/g;->y:F

    float-to-double v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "cpu"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    invoke-virtual {p0}, Lcom/bytedance/crash/anr/g;->reset()V

    return-object v0
.end method

.method public getTopProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/g;->q:Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public reset()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/crash/anr/g;->a:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->b:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->c:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->d:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->e:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->f:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->g:F

    iput v0, p0, Lcom/bytedance/crash/anr/g;->h:F

    const/4 v1, -0x1

    iput v1, p0, Lcom/bytedance/crash/anr/g;->r:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->q:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->s:Lorg/json/JSONArray;

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->t:Lorg/json/JSONObject;

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->u:Lorg/json/JSONObject;

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->w:Lorg/json/JSONObject;

    iput-object v1, p0, Lcom/bytedance/crash/anr/g;->x:Lorg/json/JSONArray;

    iput v0, p0, Lcom/bytedance/crash/anr/g;->y:F

    return-void
.end method

.method public setCurProcessName(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/g;->p:Ljava/lang/String;

    return-void
.end method
