.class public Lcom/bytedance/framwork/core/sdklib/config/c;
.super Ljava/lang/Object;
.source "MonitorConfigure.java"


# static fields
.field private static a:Lcom/bytedance/framwork/core/sdklib/config/b;

.field private static b:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/framwork/core/sdklib/config/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/bytedance/framwork/core/sdklib/config/a;

    invoke-direct {v0}, Lcom/bytedance/framwork/core/sdklib/config/a;-><init>()V

    sput-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "default"

    sget-object v2, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLogRemoveSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->getRemoveSwitch()Z

    move-result p0

    return p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->getRemoveSwitch()Z

    move-result p0

    return p0
.end method

.method public static getMaxMonitorLogSaveCount(Ljava/lang/String;)J
    .locals 2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->getMonitorLogMaxSaveCount()J

    move-result-wide v0

    return-wide v0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->getMonitorLogMaxSaveCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getReportCount(Ljava/lang/String;)I
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportCount()I

    move-result p0

    return p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportCount()I

    move-result p0

    return p0
.end method

.method public static getReportFailBaseTime(Ljava/lang/String;)I
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportFailRepeatBaseTime()I

    move-result p0

    :goto_0
    mul-int/lit16 p0, p0, 0x3e8

    return p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportFailRepeatBaseTime()I

    move-result p0

    goto :goto_0
.end method

.method public static getReportFailRepeatCount(Ljava/lang/String;)I
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportFailRepeatCount()I

    move-result p0

    return p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportFailRepeatCount()I

    move-result p0

    return p0
.end method

.method public static getReportInterval(Ljava/lang/String;)I
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportInterval()I

    move-result p0

    return p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportInterval()I

    move-result p0

    return p0
.end method

.method public static getReportJsonHeaderInfo(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportJsonHeaderInfo()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportJsonHeaderInfo()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static getReportUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0, p1}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportUrl(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0, p1}, Lcom/bytedance/framwork/core/sdklib/config/b;->reportUrl(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getStopMoreChannelInterval(Ljava/lang/String;)J
    .locals 2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->stopMoreChannelInterval()J

    move-result-wide v0

    return-wide v0

    :cond_0
    sget-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    invoke-interface {p0}, Lcom/bytedance/framwork/core/sdklib/config/b;->stopMoreChannelInterval()J

    move-result-wide v0

    return-wide v0
.end method

.method public static setCommonConfig(Lcom/bytedance/framwork/core/sdklib/config/b;)V
    .locals 1

    sput-object p0, Lcom/bytedance/framwork/core/sdklib/config/c;->a:Lcom/bytedance/framwork/core/sdklib/config/b;

    const-string v0, "default"

    invoke-static {v0, p0}, Lcom/bytedance/framwork/core/sdklib/config/c;->setCommonConfig(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklib/config/b;)V

    return-void
.end method

.method public static setCommonConfig(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklib/config/b;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/framwork/core/sdklib/config/c;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
