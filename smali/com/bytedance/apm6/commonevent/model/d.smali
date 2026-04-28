.class public Lcom/bytedance/apm6/commonevent/model/d;
.super Ljava/lang/Object;
.source "TracingData.java"

# interfaces
.implements Lcom/bytedance/apm6/monitor/c;


# instance fields
.field private a:Lorg/json/JSONArray;


# direct methods
.method public constructor <init>(Lorg/json/JSONArray;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/commonevent/model/d;->a:Lorg/json/JSONArray;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iput-object v0, p0, Lcom/bytedance/apm6/commonevent/model/d;->a:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public getLogType()Ljava/lang/String;
    .locals 1

    const-string v0, "tracing"

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final toJsonObject()Lorg/json/JSONObject;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/d;->getLogType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/commonevent/model/d;->a:Lorg/json/JSONArray;

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/b;->wrapData(Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method
