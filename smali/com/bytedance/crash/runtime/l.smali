.class public final Lcom/bytedance/crash/runtime/l;
.super Ljava/lang/Object;
.source "MainThreadEvents.java"


# static fields
.field private static a:Lorg/json/JSONObject;

.field private static b:J

.field private static c:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onStartEnd()V
    .locals 7

    const-string v0, "npth init total cost : "

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    :try_start_0
    sget-object v3, Lcom/bytedance/crash/runtime/l;->a:Lorg/json/JSONObject;

    const-string v4, "total"

    sget-wide v5, Lcom/bytedance/crash/runtime/l;->c:J

    sub-long v5, v1, v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v4, Lcom/bytedance/crash/runtime/l;->c:J

    sub-long/2addr v1, v4

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static onStartStep(Ljava/lang/String;)V
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-object v2, Lcom/bytedance/crash/runtime/l;->a:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    sput-object p0, Lcom/bytedance/crash/runtime/l;->a:Lorg/json/JSONObject;

    sput-wide v0, Lcom/bytedance/crash/runtime/l;->c:J

    goto :goto_0

    :cond_0
    :try_start_0
    sget-wide v3, Lcom/bytedance/crash/runtime/l;->b:J

    sub-long v3, v0, v3

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    sput-wide v0, Lcom/bytedance/crash/runtime/l;->b:J

    return-void
.end method

.method public static uploadStartEvent()V
    .locals 3

    const/4 v0, 0x0

    sget-object v1, Lcom/bytedance/crash/runtime/l;->a:Lorg/json/JSONObject;

    const-string v2, "npthStart"

    invoke-static {v2, v0, v1}, Lcom/bytedance/crash/runtime/m;->reportEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method
