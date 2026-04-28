.class public Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;
.super Ljava/lang/Object;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Layout"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;,
        Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Builder;
    }
.end annotation


# instance fields
.field private appData:Ljava/lang/String;

.field private backgroundColor:Ljava/lang/String;

.field private regions:[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->regions:[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    return-object p0
.end method

.method static synthetic access$002(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->regions:[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    return-object p1
.end method

.method static synthetic access$100(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->appData:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$102(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->appData:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->backgroundColor:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->backgroundColor:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public getAppData()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->appData:Ljava/lang/String;

    return-object v0
.end method

.method public getBackgroundColor()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->backgroundColor:Ljava/lang/String;

    return-object v0
.end method

.method public getRegions()[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->regions:[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    return-object v0
.end method

.method public setAppData(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->appData:Ljava/lang/String;

    return-void
.end method

.method public setBackgroundColor(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->backgroundColor:Ljava/lang/String;

    return-void
.end method

.method public setRegions([Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->regions:[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v3, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->regions:[Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;

    if-eqz v3, :cond_0

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string/jumbo v8, "uid"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$300(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v8, "roomID"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$400(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v8, "x"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$500(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v8, "y"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$600(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v8, "w"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$700(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v8, "h"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$800(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v8, "zorder"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$900(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v8, "alpha"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1000(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)D

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v8, "contentControl"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1100(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v8, "renderMode"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1200(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)I

    move-result v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo v8, "screen"

    invoke-static {v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;->access$1300(Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout$Region;)Z

    move-result v6

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-string v3, "canvas"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "regions"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "app_data"

    iget-object v2, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$Layout;->appData:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "LiveTranscoding"

    const-string v2, "create layout json message happen exception"

    invoke-static {v1, v2, v0}, Lcom/ss/bytertc/engine/utils/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method
