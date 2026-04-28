.class Lcom/bytedance/monitor/collector/i$a;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:J

.field d:Z

.field e:I

.field f:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/monitor/collector/i$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/i$a;-><init>()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i$a;->a:J

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i$a;->b:J

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i$a;->c:J

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/monitor/collector/i$a;->e:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/monitor/collector/i$a;->f:Ljava/lang/String;

    return-void
.end method

.method b()Lcom/bytedance/monitor/collector/i$a;
    .locals 3

    new-instance v0, Lcom/bytedance/monitor/collector/i$a;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/i$a;-><init>()V

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$a;->a:J

    iput-wide v1, v0, Lcom/bytedance/monitor/collector/i$a;->a:J

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$a;->b:J

    iput-wide v1, v0, Lcom/bytedance/monitor/collector/i$a;->b:J

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$a;->c:J

    iput-wide v1, v0, Lcom/bytedance/monitor/collector/i$a;->c:J

    iget-boolean v1, p0, Lcom/bytedance/monitor/collector/i$a;->d:Z

    iput-boolean v1, v0, Lcom/bytedance/monitor/collector/i$a;->d:Z

    iget v1, p0, Lcom/bytedance/monitor/collector/i$a;->e:I

    iput v1, v0, Lcom/bytedance/monitor/collector/i$a;->e:I

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$a;->f:Ljava/lang/String;

    iput-object v1, v0, Lcom/bytedance/monitor/collector/i$a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "startTime"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$a;->a:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "cost"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$a;->b:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "delay"

    iget-wide v2, p0, Lcom/bytedance/monitor/collector/i$a;->c:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "isMessage"

    iget-boolean v2, p0, Lcom/bytedance/monitor/collector/i$a;->d:Z

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "seqNum"

    iget v2, p0, Lcom/bytedance/monitor/collector/i$a;->e:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "stack"

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$a;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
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
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startTime:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",cost:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$a;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",delay:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/monitor/collector/i$a;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",belongMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/monitor/collector/i$a;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",flag:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/monitor/collector/i$a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
