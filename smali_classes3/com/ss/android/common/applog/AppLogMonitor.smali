.class public Lcom/ss/android/common/applog/AppLogMonitor;
.super Ljava/lang/Object;
.source "AppLogMonitor.java"


# static fields
.field private static final sMonitor:Lcom/bytedance/applog/monitor/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/bytedance/applog/monitor/c;

    const/4 v1, 0x0

    const-string v2, "applog_"

    invoke-direct {v0, v1, v1, v2}, Lcom/bytedance/applog/monitor/c;-><init>(Landroid/os/Looper;Lcom/bytedance/applog/monitor/b;Ljava/lang/String;)V

    sput-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initMonitor(Landroid/content/Context;Lcom/bytedance/applog/monitor/b;)V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[setContextAndUploader]context: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", monitorUploader: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_0
    invoke-virtual {v0, p0}, Lcom/bytedance/applog/monitor/c;->setContext(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/bytedance/applog/monitor/c;->setMonitorUploader(Lcom/bytedance/applog/monitor/b;)V

    :cond_1
    return-void
.end method

.method public static record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0, p1}, Lcom/bytedance/applog/monitor/c;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    return-void
.end method

.method public static recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/applog/monitor/c;->recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V

    return-void
.end method

.method public static recordEvent(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "event_v3"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/bytedance/applog/monitor/c$a;->event_v3:Lcom/bytedance/applog/monitor/c$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/applog/monitor/c;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/bytedance/applog/monitor/c$a;->event:Lcom/bytedance/applog/monitor/c$a;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/applog/monitor/c;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :goto_0
    return-void
.end method

.method public static recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-eqz v0, :cond_1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Lorg/json/JSONObject;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[recordPack]state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static recordPack(Lorg/json/JSONObject;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "event"

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->event:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string v0, "event_v3"

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->event_v3:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string v0, "launch"

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->launch:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string/jumbo v0, "terminate"

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->terminate:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string v0, "log_data"

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->log_data:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string v0, "item_impression"

    sget-object v1, Lcom/bytedance/applog/monitor/c$a;->item_impression:Lcom/bytedance/applog/monitor/c$a;

    invoke-static {p0, v0, v1, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static recordPackItem(Lorg/json/JSONObject;Ljava/lang/String;Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 10

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_5

    const-string v1, "_gen_time"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    const-string p0, "launch"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge p0, p1, :cond_1

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v1, "is_background"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    add-int/lit8 v7, v7, 0x1

    :cond_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    if-lez v7, :cond_5

    cmp-long p0, v8, v2

    if-lez p0, :cond_2

    sget-object p0, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    if-ne p0, p3, :cond_2

    sget-object v4, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v4 .. v9}, Lcom/bytedance/applog/monitor/c;->recordCountWithTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;IJ)V

    goto :goto_1

    :cond_2
    sget-object p0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    invoke-virtual {p0, p2, p3, v7}, Lcom/bytedance/applog/monitor/c;->recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V

    goto :goto_1

    :cond_3
    cmp-long p0, v8, v2

    if-lez p0, :cond_4

    sget-object p0, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    if-ne p0, p3, :cond_4

    sget-object v4, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v4 .. v9}, Lcom/bytedance/applog/monitor/c;->recordCountWithTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;IJ)V

    goto :goto_1

    :cond_4
    sget-object p0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    invoke-virtual {p0, p2, p3, p1}, Lcom/bytedance/applog/monitor/c;->recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V

    :cond_5
    :goto_1
    return-void
.end method

.method public static recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/AppLogMonitor;->sMonitor:Lcom/bytedance/applog/monitor/c;

    if-nez v0, :cond_0

    return-void

    :cond_0
    long-to-int p3, p2

    int-to-long p2, p3

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/bytedance/applog/monitor/c;->recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V

    return-void
.end method

.method public static setContextAndUploader(Landroid/content/Context;Lcom/bytedance/applog/monitor/b;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setContextAndUploader(Landroid/content/Context;Lcom/bytedance/applog/monitor/b;)V

    return-void
.end method
