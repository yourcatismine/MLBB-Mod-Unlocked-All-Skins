.class Lcom/bytedance/framwork/core/sdkmonitor/c;
.super Ljava/lang/Object;
.source "CommonLogData.java"


# instance fields
.field a:Ljava/lang/String;

.field b:Lorg/json/JSONObject;

.field c:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/c;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/c;->b:Lorg/json/JSONObject;

    iput-wide p3, p0, Lcom/bytedance/framwork/core/sdkmonitor/c;->c:J

    return-void
.end method
