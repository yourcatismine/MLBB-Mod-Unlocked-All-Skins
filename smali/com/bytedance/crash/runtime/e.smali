.class public Lcom/bytedance/crash/runtime/e;
.super Lcom/bytedance/crash/runtime/config/a;
.source "ConfigAid.java"


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/crash/runtime/config/a;-><init>(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public static configInvalid(Ljava/util/Map;Ljava/lang/String;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_5

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-wide/32 v3, 0x36ee80

    if-nez p0, :cond_2

    const-string p0, "config should be updated cause no config."

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    if-eqz v2, :cond_1

    invoke-static {v3, v4}, Lcom/bytedance/crash/upload/n;->checkAndUpdateConfigAsync(J)V

    :cond_1
    return v1

    :cond_2
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_4

    const-string p0, "config should be updated cause config not complete."

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    if-eqz v2, :cond_3

    invoke-static {v3, v4}, Lcom/bytedance/crash/upload/n;->checkAndUpdateConfigAsync(J)V

    :cond_3
    return v1

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_5

    return v0

    :cond_5
    :try_start_1
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {p1}, Lcom/bytedance/crash/runtime/e;->configInterval(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    sub-long/2addr v3, v5

    cmp-long v5, v3, p0

    if-lez v5, :cond_7

    if-eqz v2, :cond_6

    :try_start_2
    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/n;->checkAndUpdateConfigAsync(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    const/4 v0, 0x1

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v0, 0x1

    goto :goto_3

    :cond_7
    if-eqz v2, :cond_8

    sub-long/2addr p0, v3

    :try_start_3
    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/n;->checkAndUpdateConfigAsync(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    :goto_2
    :try_start_4
    invoke-static {p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_8
    :goto_3
    if-eqz v0, :cond_9

    const-string p0, "config should be updated cause delayed"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_4

    :cond_9
    const-string p0, "config should not be updated"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_4
    return v0

    :goto_5
    const-string p1, "npth"

    const-string v0, "err"

    invoke-static {p1, v0, p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return v1
.end method

.method public static enableANR(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static enableJavaCrash(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static enableLaunchCrash(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static enableNativeCrash(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static isInited(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public configInterval()J
    .locals 5

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/e;->getRawJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "fetch_setting"

    const-string v2, "fetch_setting_interval"

    const-string v3, "general"

    const-string v4, "slardar_api_settings"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getStringFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method
