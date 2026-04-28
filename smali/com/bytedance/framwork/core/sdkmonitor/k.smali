.class Lcom/bytedance/framwork/core/sdkmonitor/k;
.super Ljava/lang/Object;
.source "ServiceMonitorData.java"


# instance fields
.field a:Ljava/lang/String;

.field b:I

.field c:Lorg/json/JSONObject;

.field public category:Lorg/json/JSONObject;

.field d:Lorg/json/JSONObject;

.field e:J

.field public metric:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->a:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->b:I

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->c:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->category:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->metric:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->d:Lorg/json/JSONObject;

    iput-wide p7, p0, Lcom/bytedance/framwork/core/sdkmonitor/k;->e:J

    return-void
.end method
