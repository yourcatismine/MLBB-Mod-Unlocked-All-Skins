.class public Lcom/bytedance/applog/monitor/d;
.super Ljava/lang/Object;
.source "ReportData.java"


# static fields
.field static final a:Ljava/lang/String; = "applog_trace"


# instance fields
.field public event:Ljava/lang/String;

.field public jsonObject:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "applog_trace"

    iput-object v0, p0, Lcom/bytedance/applog/monitor/d;->event:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/applog/monitor/d;->jsonObject:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public getEvent()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/applog/monitor/d;->event:Ljava/lang/String;

    return-object v0
.end method

.method public getJsonObject()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/applog/monitor/d;->jsonObject:Lorg/json/JSONObject;

    return-object v0
.end method
