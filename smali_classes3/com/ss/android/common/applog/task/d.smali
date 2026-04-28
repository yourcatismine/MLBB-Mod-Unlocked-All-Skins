.class public Lcom/ss/android/common/applog/task/d;
.super Ljava/lang/Object;
.source "TaskSession.java"


# instance fields
.field private a:J

.field private b:Ljava/lang/String;

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Z

.field private f:Ljava/lang/String;

.field private g:J

.field private h:J

.field private i:J


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    iput-object v1, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/android/common/applog/task/d;->h:J

    iput-wide v0, p0, Lcom/ss/android/common/applog/task/d;->i:J

    return-void
.end method

.method public constructor <init>(J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    iput-object v1, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ss/android/common/applog/task/d;->h:J

    iput-wide v0, p0, Lcom/ss/android/common/applog/task/d;->i:J

    iput-wide p1, p0, Lcom/ss/android/common/applog/task/d;->a:J

    invoke-static {}, Lcom/ss/android/common/applog/TaskSessionDao;->genSessionId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/android/common/applog/task/d;->b:Ljava/lang/String;

    invoke-static {}, Lcom/ss/android/common/applog/TaskSessionDao;->genTeaEventIndex()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ss/android/common/applog/task/d;->i:J

    return-void
.end method

.method public static copyOf(Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/ss/android/common/applog/task/d;

    invoke-direct {v0}, Lcom/ss/android/common/applog/task/d;-><init>()V

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/d;->a:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/task/d;->a:J

    iget-object v1, p0, Lcom/ss/android/common/applog/task/d;->b:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/task/d;->b:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    iput-boolean v1, v0, Lcom/ss/android/common/applog/task/d;->c:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    iput-boolean v1, v0, Lcom/ss/android/common/applog/task/d;->e:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    iput-object v1, v0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/d;->g:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/task/d;->g:J

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/d;->h:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/task/d;->h:J

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/d;->i:J

    iput-wide v1, v0, Lcom/ss/android/common/applog/task/d;->i:J

    return-object v0
.end method

.method public static fromString(Ljava/lang/String;)Lcom/ss/android/common/applog/task/d;
    .locals 6

    const-string v0, ""

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo p0, "session_id"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Lcom/ss/android/common/applog/task/d;

    invoke-direct {v3}, Lcom/ss/android/common/applog/task/d;-><init>()V

    iput-object p0, v3, Lcom/ss/android/common/applog/task/d;->b:Ljava/lang/String;

    const-string/jumbo p0, "start_time"

    invoke-static {v1, p0}, Lcom/ss/android/common/applog/TeaUtils;->optLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/ss/android/common/applog/task/d;->a:J

    const-string p0, "is_front_continuous"

    const/4 v4, 0x0

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v3, Lcom/ss/android/common/applog/task/d;->c:Z

    const-string p0, "front_session_id"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    const-string p0, "is_end_continuous"

    invoke-virtual {v1, p0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v3, Lcom/ss/android/common/applog/task/d;->e:Z

    const-string p0, "end_session_id"

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    const-string p0, "latest_end_time"

    invoke-static {v1, p0}, Lcom/ss/android/common/applog/TeaUtils;->optLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/ss/android/common/applog/task/d;->g:J

    const-string p0, "non_task_time"

    invoke-static {v1, p0}, Lcom/ss/android/common/applog/TeaUtils;->optLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lcom/ss/android/common/applog/task/d;->h:J

    const-string/jumbo p0, "tea_event_index"

    invoke-static {v1, p0}, Lcom/ss/android/common/applog/TeaUtils;->optLong(Lorg/json/JSONObject;Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, v3, Lcom/ss/android/common/applog/task/d;->i:J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-object v2
.end method


# virtual methods
.method public addNonTaskTime(J)V
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/d;->h:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/ss/android/common/applog/task/d;->h:J

    return-void
.end method

.method public getDuration()J
    .locals 4

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/d;->g:J

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/d;->a:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/d;->h:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDurationInSecond()J
    .locals 4

    invoke-virtual {p0}, Lcom/ss/android/common/applog/task/d;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public getEndSessionId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getEventIndex()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/d;->i:J

    return-wide v0
.end method

.method public getFrontSessionId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getLatestEndTime()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/d;->g:J

    return-wide v0
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/d;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getSessionType()I
    .locals 2

    iget-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    iget-boolean v1, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    if-nez v0, :cond_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    if-eqz v0, :cond_1

    if-nez v1, :cond_1

    const/4 v0, 0x2

    return v0

    :cond_1
    if-nez v0, :cond_2

    if-eqz v1, :cond_2

    const/4 v0, 0x3

    return v0

    :cond_2
    const/4 v0, 0x4

    return v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/d;->a:J

    return-wide v0
.end method

.method public hasEndSession()Z
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hasFrontSession()Z
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isEndContinuous()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    return v0
.end method

.method public isFrontContinuous()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    return v0
.end method

.method public setEndSessionId(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    iput-object p1, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    return-void
.end method

.method public setFrontSessionId(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    iput-object p1, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    return-void
.end method

.method public setLatestEndTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/ss/android/common/applog/task/d;->g:J

    return-void
.end method

.method public toJsonString()Ljava/lang/String;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string/jumbo v1, "start_time"

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/d;->a:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "session_id"

    iget-object v2, p0, Lcom/ss/android/common/applog/task/d;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_front_continuous"

    iget-boolean v2, p0, Lcom/ss/android/common/applog/task/d;->c:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "front_session_id"

    iget-object v2, p0, Lcom/ss/android/common/applog/task/d;->d:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_end_continuous"

    iget-boolean v2, p0, Lcom/ss/android/common/applog/task/d;->e:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "end_session_id"

    iget-object v2, p0, Lcom/ss/android/common/applog/task/d;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "latest_end_time"

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/d;->g:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "non_task_time"

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/d;->h:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "tea_event_index"

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/d;->i:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const-string v0, ""

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/ss/android/common/applog/task/d;->toJsonString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
