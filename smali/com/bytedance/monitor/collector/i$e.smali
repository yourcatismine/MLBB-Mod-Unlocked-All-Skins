.class public Lcom/bytedance/monitor/collector/i$e;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:I

.field d:I

.field e:J

.field f:J

.field g:Lcom/bytedance/monitor/collector/service/c;

.field h:Ljava/lang/String;

.field i:[Ljava/lang/StackTraceElement;

.field j:[Ljava/lang/StackTraceElement;

.field k:Ljava/lang/String;

.field l:Ljava/lang/String;

.field m:Lcom/bytedance/monitor/collector/i$d;

.field public mLastScheduleMsg:Ljava/lang/String;

.field public startTime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->i:[Ljava/lang/StackTraceElement;

    if-eqz v0, :cond_0

    const-string v1, "block_stack"

    invoke-static {v0}, Lcom/bytedance/monitor/collector/s;->stackToString([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string v0, "block_uuid"

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->l:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->j:[Ljava/lang/StackTraceElement;

    if-eqz v0, :cond_1

    const-string v1, "sblock_stack"

    invoke-static {v0}, Lcom/bytedance/monitor/collector/s;->stackToString([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string v0, "sblock_uuid"

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->l:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->k:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "evil_msg"

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->k:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    const-string v1, "belong_frame"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    if-eqz v0, :cond_4

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->b:J

    iget-wide v3, v0, Lcom/bytedance/monitor/collector/i$d;->a:J

    const-wide/32 v5, 0xf4240

    div-long/2addr v3, v5

    sub-long/2addr v1, v3

    const-string/jumbo v0, "vsyncDelayTime"

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v0, v0, Lcom/bytedance/monitor/collector/i$d;->b:J

    div-long/2addr v0, v5

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->b:J

    sub-long/2addr v0, v2

    const-string v2, "doFrameTime"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v0, v0, Lcom/bytedance/monitor/collector/i$d;->c:J

    div-long/2addr v0, v5

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v2, v2, Lcom/bytedance/monitor/collector/i$d;->b:J

    div-long/2addr v2, v5

    sub-long/2addr v0, v2

    const-string v2, "inputHandlingTime"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v0, v0, Lcom/bytedance/monitor/collector/i$d;->d:J

    div-long/2addr v0, v5

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v2, v2, Lcom/bytedance/monitor/collector/i$d;->c:J

    div-long/2addr v2, v5

    sub-long/2addr v0, v2

    const-string v2, "animationsTime"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v0, v0, Lcom/bytedance/monitor/collector/i$d;->e:J

    div-long/2addr v0, v5

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v2, v2, Lcom/bytedance/monitor/collector/i$d;->d:J

    div-long/2addr v2, v5

    sub-long/2addr v0, v2

    const-string v2, "performTraversalsTime"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/i$e;->a:J

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iget-wide v2, v2, Lcom/bytedance/monitor/collector/i$d;->e:J

    div-long/2addr v2, v5

    sub-long/2addr v0, v2

    const-string v2, "drawTime"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_4
    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    if-eqz v0, :cond_5

    const-string v1, "service_name"

    iget-object v0, v0, Lcom/bytedance/monitor/collector/service/c;->mServiceName:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    iget v0, v0, Lcom/bytedance/monitor/collector/service/c;->mWhat:I

    const-string v1, "service_what"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    iget-wide v0, v0, Lcom/bytedance/monitor/collector/service/c;->mTimeStamp:J

    const-string v2, "service_time"

    invoke-virtual {p1, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    iget-object v0, v0, Lcom/bytedance/monitor/collector/service/c;->mThreadName:Ljava/lang/String;

    const-string v1, "service_thread"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    iget-object v0, v0, Lcom/bytedance/monitor/collector/service/c;->mToken:Ljava/lang/String;

    const-string v1, "service_token"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    return-void
.end method


# virtual methods
.method a()Z
    .locals 6

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/i$e;->a:J

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->b:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x11

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-gtz v5, :cond_4

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/i$e;->e:J

    const-wide/16 v2, 0x190

    cmp-long v5, v0, v2

    if-lez v5, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/monitor/collector/i$e;->d:I

    const/16 v1, 0x12c

    if-gt v0, v1, :cond_4

    const/16 v1, 0x14

    if-ge v0, v1, :cond_1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/bytedance/monitor/collector/i$e;->c:I

    if-ne v0, v4, :cond_2

    return v4

    :cond_2
    iget-wide v0, p0, Lcom/bytedance/monitor/collector/i$e;->f:J

    const-wide/16 v2, 0x14

    cmp-long v5, v0, v2

    if-gez v5, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :cond_4
    :goto_0
    return v4
.end method

.method b()V
    .locals 2

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/monitor/collector/i$e;->c:I

    iput v0, p0, Lcom/bytedance/monitor/collector/i$e;->d:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i$e;->e:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->h:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->i:[Ljava/lang/StackTraceElement;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->j:[Ljava/lang/StackTraceElement;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->k:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->l:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->m:Lcom/bytedance/monitor/collector/i$d;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->g:Lcom/bytedance/monitor/collector/service/c;

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$e;->mLastScheduleMsg:Ljava/lang/String;

    return-void
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 6

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "msg"

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$e;->h:Ljava/lang/String;

    invoke-static {v2}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "cpuDuration"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->f:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "duration"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->e:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "type"

    iget v2, p0, Lcom/bytedance/monitor/collector/i$e;->c:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "messageCount"

    iget v2, p0, Lcom/bytedance/monitor/collector/i$e;->d:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "lastDuration"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->a:J

    iget-wide v4, p0, Lcom/bytedance/monitor/collector/i$e;->b:J

    sub-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "start"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->startTime:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "end"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$e;->a:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lcom/bytedance/monitor/collector/i$e;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public toLog()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "msg:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$e;->h:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",cpuDuration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",duration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/monitor/collector/i$e;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",messageCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/monitor/collector/i$e;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",lastDuration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->a:J

    iget-wide v3, p0, Lcom/bytedance/monitor/collector/i$e;->b:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",start:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->startTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",end:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$e;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateBlockInfo(Ljava/lang/String;[Ljava/lang/StackTraceElement;[Ljava/lang/StackTraceElement;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$e;->l:Ljava/lang/String;

    :cond_0
    if-eqz p2, :cond_1

    iput-object p2, p0, Lcom/bytedance/monitor/collector/i$e;->i:[Ljava/lang/StackTraceElement;

    :cond_1
    if-eqz p3, :cond_2

    iput-object p3, p0, Lcom/bytedance/monitor/collector/i$e;->j:[Ljava/lang/StackTraceElement;

    :cond_2
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    iput-object p4, p0, Lcom/bytedance/monitor/collector/i$e;->k:Ljava/lang/String;

    :cond_3
    return-void
.end method
