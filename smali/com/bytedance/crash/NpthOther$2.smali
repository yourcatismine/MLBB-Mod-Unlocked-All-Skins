.class final Lcom/bytedance/crash/NpthOther$2;
.super Ljava/lang/Object;
.source "NpthOther.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/NpthOther;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dumpDispatchingMessage()Lorg/json/JSONObject;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public dumpHistoryMessages()Lorg/json/JSONArray;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public dumpMessages()Lorg/json/JSONObject;
    .locals 6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v4

    const/16 v5, 0x64

    invoke-static {v5, v0, v1}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object v0

    :try_start_0
    const-string v1, "history_message"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "current_message"

    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "pending_messages"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v2
.end method

.method public dumpPendingMessages()Lorg/json/JSONArray;
    .locals 3

    const/16 v0, 0x32

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method
