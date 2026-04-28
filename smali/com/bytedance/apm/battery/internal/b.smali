.class public Lcom/bytedance/apm/battery/internal/b;
.super Ljava/lang/Object;
.source "BatteryStatsRet.java"


# instance fields
.field private A:J

.field private a:J

.field private b:J

.field private c:J

.field private d:J

.field private e:J

.field private f:J

.field private g:J

.field private h:J

.field private i:J

.field private j:J

.field private k:J

.field private l:J

.field private m:Z

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:J

.field private q:J

.field private r:I

.field private s:I

.field private t:I

.field private u:I

.field private v:J

.field private w:I

.field private x:I

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->c:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->d:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->e:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->f:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->g:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->h:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->i:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->j:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->k:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->l:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    return-void
.end method

.method private b(Z)Z
    .locals 7

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/battery/internal/b;->computeAndReturnJSONObject(Z)Lorg/json/JSONObject;

    move-result-object v3

    const/4 p1, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "is_main_process"

    iget-boolean v1, p0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "process_name"

    iget-object v1, p0, Lcom/bytedance/apm/battery/internal/b;->n:Ljava/lang/String;

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "sid"

    iget-object v1, p0, Lcom/bytedance/apm/battery/internal/b;->o:Ljava/lang/String;

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v6, Lcom/bytedance/apm/data/type/f;

    const-string v1, "battery"

    const-string v2, ""

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v2, v1, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "stats report, processName: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/bytedance/apm/battery/internal/b;->n:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, p1

    invoke-static {v0, v2}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return v1

    :cond_1
    return p1
.end method


# virtual methods
.method a()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->a:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->b:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->c:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->d:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->e:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->f:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->g:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->h:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->i:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->j:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->k:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->l:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/apm/battery/internal/b;->n:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/apm/battery/internal/b;->o:Ljava/lang/String;

    return-void
.end method

.method a(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->b:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->b:J

    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/internal/b;->n:Ljava/lang/String;

    return-void
.end method

.method a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    return-void
.end method

.method public addBackCpuMs(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->h:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->h:J

    return-void
.end method

.method public addBackLocMs(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->i:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->i:J

    return-void
.end method

.method public addBackTrafficBytes(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->l:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->l:J

    return-void
.end method

.method public addBackWakeLockMs(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->j:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->j:J

    return-void
.end method

.method public addBackWakeUpAlarmCount(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->k:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->k:J

    return-void
.end method

.method public addFrontCpuMs(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->c:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->c:J

    return-void
.end method

.method public addFrontLocMs(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->d:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->d:J

    return-void
.end method

.method public addFrontTrafficBytes(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->g:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->g:J

    return-void
.end method

.method public addFrontWakeLockMs(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->e:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->e:J

    return-void
.end method

.method public addFrontWakeUpAlarmCount(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->f:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->f:J

    return-void
.end method

.method b()V
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->r:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->f:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->u:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->c:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->s:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->d:J

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->v:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->g:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->t:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->e:J

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->p:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->a:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->w:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->k:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->z:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->h:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->x:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->i:J

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->A:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->l:J

    iget v0, p0, Lcom/bytedance/apm/battery/internal/b;->y:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->j:J

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->q:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->b:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    const-string v1, "all_process"

    iput-object v1, p0, Lcom/bytedance/apm/battery/internal/b;->n:Ljava/lang/String;

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/bytedance/apm/battery/internal/b;->report(Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method b(J)V
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->a:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->a:J

    return-void
.end method

.method b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/internal/b;->o:Ljava/lang/String;

    return-void
.end method

.method c()Z
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->a:J

    const-wide/32 v2, 0xea60

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public computeAndReturnJSONObject(Z)Lorg/json/JSONObject;
    .locals 26

    move-object/from16 v0, p0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/bytedance/apm/battery/internal/b;->c()Z

    move-result v2

    const-wide/16 v7, 0x400

    const-wide v9, 0x3edd208a60000000L    # 6.944444521650439E-6

    const-wide v11, 0x3edf751040000000L    # 7.499999810534064E-6

    const-wide v13, 0x3f12345680000000L    # 6.944444612599909E-5

    const-wide v15, 0x3f61111118000000L    # 0.002083333383779973

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/4 v3, 0x1

    const/16 v20, 0x0

    const/high16 v21, 0x447a0000    # 1000.0f

    const-wide/16 v22, 0x3e8

    if-nez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v2, "front_alarm"

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->f:J

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->d:J

    div-long v4, v4, v22

    const-string v2, "front_loc_p_time"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->e:J

    div-long v4, v4, v22

    const-string v2, "front_power_p_time"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->c:J

    cmp-long v2, v4, v17

    if-gez v2, :cond_2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " report data invalid, frontCpuMs < 0 : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->c:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v19

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return-object v20

    :cond_2
    const-string v2, "front_cpu_active_time_p_time"

    div-long v4, v4, v22

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->g:J

    cmp-long v2, v4, v17

    if-gez v2, :cond_4

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " report data invalid, mFrontTrafficBytes < 0 : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->g:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v19

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_3
    return-object v20

    :cond_4
    if-nez p1, :cond_5

    const-string v2, "front_traffic_p_capacity"

    div-long/2addr v4, v7

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_5
    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->f:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v15

    iget-wide v7, v0, Lcom/bytedance/apm/battery/internal/b;->c:J

    long-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v13

    add-double/2addr v4, v6

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->d:J

    long-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v11

    add-double/2addr v4, v6

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->e:J

    long-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v9

    add-double/2addr v4, v6

    if-nez p1, :cond_6

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->g:J

    long-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v24, 0x3f41e7f060000000L    # 5.464481073431671E-4

    mul-double v6, v6, v24

    add-double/2addr v4, v6

    :cond_6
    const-wide/16 v6, 0x0

    cmpg-double v2, v4, v6

    if-gez v2, :cond_8

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, " report data invalid, frontScore < 0 : "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v19

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_7
    return-object v20

    :cond_8
    const-string v2, "front_score"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->a:J

    div-long v6, v6, v22

    const-string v2, "front_p_time"

    invoke-virtual {v1, v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->a:J

    long-to-float v2, v6

    const v6, 0x476a6000    # 60000.0f

    div-float v2, v6, v2

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->f:J

    long-to-float v6, v6

    mul-float v6, v6, v2

    float-to-double v6, v6

    const-string v8, "front_alarm_per_min"

    invoke-virtual {v1, v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->d:J

    long-to-float v6, v6

    div-float v6, v6, v21

    mul-float v6, v6, v2

    float-to-double v6, v6

    const-string v8, "front_loc_per_min_p_time"

    invoke-virtual {v1, v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->e:J

    long-to-float v6, v6

    div-float v6, v6, v21

    mul-float v6, v6, v2

    float-to-double v6, v6

    const-string v8, "front_power_per_min_p_time"

    invoke-virtual {v1, v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->c:J

    long-to-float v6, v6

    div-float v6, v6, v21

    mul-float v6, v6, v2

    float-to-double v6, v6

    const-string v8, "front_cpu_active_time_per_min_p_time"

    invoke-virtual {v1, v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    if-nez p1, :cond_9

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->g:J

    long-to-float v6, v6

    const/high16 v7, 0x44800000    # 1024.0f

    div-float/2addr v6, v7

    mul-float v6, v6, v2

    float-to-double v6, v6

    const-string v8, "front_traffic_per_min_p_capacity"

    invoke-virtual {v1, v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_9
    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    const-string v2, "front_score_per_min"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    if-eqz p1, :cond_b

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->r:I

    int-to-long v4, v2

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->f:J

    add-long/2addr v4, v6

    long-to-int v2, v4

    iput v2, v0, Lcom/bytedance/apm/battery/internal/b;->r:I

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->u:I

    int-to-long v4, v2

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->c:J

    add-long/2addr v4, v6

    long-to-int v2, v4

    iput v2, v0, Lcom/bytedance/apm/battery/internal/b;->u:I

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->s:I

    int-to-long v4, v2

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->d:J

    add-long/2addr v4, v6

    long-to-int v2, v4

    iput v2, v0, Lcom/bytedance/apm/battery/internal/b;->s:I

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->t:I

    int-to-long v4, v2

    iget-wide v6, v0, Lcom/bytedance/apm/battery/internal/b;->e:J

    add-long/2addr v4, v6

    long-to-int v2, v4

    iput v2, v0, Lcom/bytedance/apm/battery/internal/b;->t:I

    iget-boolean v2, v0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    if-eqz v2, :cond_a

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->g:J

    iput-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->v:J

    :cond_a
    if-eqz v2, :cond_b

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->a:J

    iput-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->p:J

    :cond_b
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/bytedance/apm/battery/internal/b;->d()Z

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_1

    :cond_c
    const-string v2, "back_alarm"

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->k:J

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->i:J

    div-long v4, v4, v22

    const-string v2, "back_loc_p_time"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->j:J

    div-long v4, v4, v22

    const-string v2, "back_power_p_time"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->h:J

    cmp-long v2, v4, v17

    if-gez v2, :cond_e

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " report data invalid, mBackCpuMs < 0 : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->h:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v19

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_d
    return-object v20

    :cond_e
    const-string v2, "back_cpu_active_time_p_time"

    div-long v4, v4, v22

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->l:J

    cmp-long v2, v4, v17

    if-gez v2, :cond_10

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_f

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " report data invalid, mBackTrafficBytes < 0 : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->l:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v19

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->w(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_f
    return-object v20

    :cond_10
    if-nez p1, :cond_11

    const-string v2, "back_traffic_p_capacity"

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_11
    iget-wide v2, v0, Lcom/bytedance/apm/battery/internal/b;->k:J

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v15

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->h:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v13

    add-double/2addr v2, v4

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->i:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v11

    add-double/2addr v2, v4

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->j:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v9

    add-double/2addr v2, v4

    if-nez p1, :cond_12

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->l:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v6, 0x3f41e7f060000000L    # 5.464481073431671E-4

    mul-double v4, v4, v6

    add-double/2addr v2, v4

    :cond_12
    const-string v4, "back_score"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->b:J

    div-long v4, v4, v22

    const-string v6, "back_p_time"

    invoke-virtual {v1, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->b:J

    long-to-float v4, v4

    const v5, 0x476a6000    # 60000.0f

    div-float v4, v5, v4

    iget-wide v5, v0, Lcom/bytedance/apm/battery/internal/b;->k:J

    long-to-float v5, v5

    mul-float v5, v5, v4

    float-to-double v5, v5

    const-string v7, "back_alarm_per_min"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v5, v0, Lcom/bytedance/apm/battery/internal/b;->i:J

    long-to-float v5, v5

    div-float v5, v5, v21

    mul-float v5, v5, v4

    float-to-double v5, v5

    const-string v7, "back_loc_per_min_p_time"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v5, v0, Lcom/bytedance/apm/battery/internal/b;->j:J

    long-to-float v5, v5

    div-float v5, v5, v21

    mul-float v5, v5, v4

    float-to-double v5, v5

    const-string v7, "back_power_per_min_p_time"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v5, v0, Lcom/bytedance/apm/battery/internal/b;->h:J

    long-to-float v5, v5

    div-float v5, v5, v21

    mul-float v5, v5, v4

    float-to-double v5, v5

    const-string v7, "back_cpu_active_time_per_min_p_time"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    if-nez p1, :cond_13

    iget-wide v5, v0, Lcom/bytedance/apm/battery/internal/b;->l:J

    long-to-float v5, v5

    const/high16 v6, 0x44800000    # 1024.0f

    div-float/2addr v5, v6

    mul-float v5, v5, v4

    float-to-double v5, v5

    const-string v7, "back_traffic_per_min_p_capacity"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_13
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    const-string v4, "back_score_per_min"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    if-eqz p1, :cond_15

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->w:I

    int-to-long v2, v2

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->k:J

    add-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, v0, Lcom/bytedance/apm/battery/internal/b;->w:I

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->z:I

    int-to-long v2, v2

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->h:J

    add-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, v0, Lcom/bytedance/apm/battery/internal/b;->z:I

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->x:I

    int-to-long v2, v2

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->i:J

    add-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, v0, Lcom/bytedance/apm/battery/internal/b;->x:I

    iget v2, v0, Lcom/bytedance/apm/battery/internal/b;->y:I

    int-to-long v2, v2

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->j:J

    add-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, v0, Lcom/bytedance/apm/battery/internal/b;->y:I

    iget-boolean v2, v0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    if-eqz v2, :cond_14

    iget-wide v2, v0, Lcom/bytedance/apm/battery/internal/b;->l:J

    iput-wide v2, v0, Lcom/bytedance/apm/battery/internal/b;->A:J

    :cond_14
    iget-wide v2, v0, Lcom/bytedance/apm/battery/internal/b;->b:J

    iget-wide v4, v0, Lcom/bytedance/apm/battery/internal/b;->q:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_15

    iput-wide v2, v0, Lcom/bytedance/apm/battery/internal/b;->q:J

    :cond_15
    :goto_1
    return-object v1
.end method

.method d()Z
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm/battery/internal/b;->b:J

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isMainProcess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/internal/b;->m:Z

    return v0
.end method

.method public report(Z)Z
    .locals 4

    invoke-direct {p0, p1}, Lcom/bytedance/apm/battery/internal/b;->b(Z)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_BATTERY:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "stats report failed, processName: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/bytedance/apm/battery/internal/b;->n:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/apm/battery/internal/b;->a()V

    return p1
.end method
