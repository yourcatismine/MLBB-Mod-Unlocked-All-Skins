.class public Lcom/bytedance/article/common/monitor/backfetch/b;
.super Ljava/lang/Object;
.source "FetchUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activeUploadLegacyLog(Landroid/content/Context;JJZ)V
    .locals 0

    return-void
.end method

.method public static activeUploadRecentLog(Landroid/content/Context;Z)V
    .locals 10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x1499700

    sub-long v5, v0, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-object v4, p0

    move v9, p1

    invoke-static/range {v4 .. v9}, Lcom/bytedance/article/common/monitor/backfetch/b;->activeUploadLegacyLog(Landroid/content/Context;JJZ)V

    return-void
.end method

.method public static checkFetchInterval(JJ)Z
    .locals 1

    cmp-long v0, p0, p2

    if-gez v0, :cond_0

    sub-long/2addr p2, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr p2, p0

    const-wide/16 p0, 0xe10

    div-long/2addr p2, p0

    const-wide/16 p0, 0x1

    cmp-long v0, p2, p0

    if-lez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static fetchAllData()V
    .locals 0

    return-void
.end method

.method public static getVersionName(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    const-string v0, "update_version_code"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    const-string v0, "app_version"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method
