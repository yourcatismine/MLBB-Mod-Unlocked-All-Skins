.class public Lcom/bytedance/apm/entity/a;
.super Lcom/bytedance/apm/entity/f;
.source "ApiAllLocalLog.java"


# instance fields
.field public front:I

.field public hitRules:I

.field public net:I

.field public sid:J

.field public trafficValue:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/entity/f;-><init>()V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/bytedance/apm/entity/f;-><init>(JLjava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;JLorg/json/JSONObject;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/bytedance/apm/entity/f;-><init>(JLjava/lang/String;JLorg/json/JSONObject;)V

    return-void
.end method


# virtual methods
.method public setData(Lorg/json/JSONObject;)Lcom/bytedance/apm/entity/f;
    .locals 5

    const-string v0, "front"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/entity/a;->front:I

    const-string v0, "sid"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/entity/a;->sid:J

    const-string v0, "network_type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/entity/a;->net:I

    const-string v0, "hit_rules"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/entity/a;->hitRules:I

    const-string v0, "timing_totalSendBytes"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    const-string v0, "timing_totalReceivedBytes"

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    add-long/2addr v3, v0

    iput-wide v3, p0, Lcom/bytedance/apm/entity/a;->trafficValue:J

    invoke-super {p0, p1}, Lcom/bytedance/apm/entity/f;->setData(Lorg/json/JSONObject;)Lcom/bytedance/apm/entity/f;

    move-result-object p1

    return-object p1
.end method
