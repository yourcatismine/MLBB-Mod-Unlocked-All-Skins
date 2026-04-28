.class public Lcom/bytedance/framwork/core/sdkmonitor/a;
.super Ljava/lang/Object;
.source "ApiData.java"


# instance fields
.field public apiType:Ljava/lang/String;

.field public duration:J

.field public extJson:Lorg/json/JSONObject;

.field public sendIp:Ljava/lang/String;

.field public sendTime:J

.field public sendUrl:Ljava/lang/String;

.field public status:I

.field public traceCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->apiType:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->duration:J

    iput-wide p4, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendTime:J

    iput-object p6, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendUrl:Ljava/lang/String;

    iput-object p7, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->sendIp:Ljava/lang/String;

    iput-object p8, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->traceCode:Ljava/lang/String;

    iput p9, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->status:I

    iput-object p10, p0, Lcom/bytedance/framwork/core/sdkmonitor/a;->extJson:Lorg/json/JSONObject;

    return-void
.end method
