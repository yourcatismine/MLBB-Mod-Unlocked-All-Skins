.class public Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;
.super Ljava/lang/Object;
.source "ActivityInstrumentation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ActivityInstrumentation"

.field static isFirstWindowFocusChanged:Z

.field private static sActivityName:Ljava/lang/String;

.field private static sMethodSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sOnCreateEnd:J

.field private static sOnCreateStart:J

.field private static sOnResumeEnd:J

.field private static sOnResumeStart:J

.field private static sOnWindowFocusedChangeStart:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sMethodSet:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isValid(Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static onTrace(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 10

    const-string v0, "onCreate"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p2, :cond_0

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    sget-boolean p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isFirstWindowFocusChanged:Z

    if-nez p0, :cond_8

    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnCreateStart(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_0
    invoke-static {p0}, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateEnd:J

    sget-boolean p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isFirstWindowFocusChanged:Z

    if-nez p0, :cond_8

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnCreateEnd()V

    goto/16 :goto_1

    :cond_1
    const-string v1, "onResume"

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    if-eqz v2, :cond_4

    invoke-static {p0}, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz p2, :cond_3

    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v4

    if-lez p2, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnResumeStart:J

    sget-boolean p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isFirstWindowFocusChanged:Z

    if-nez p0, :cond_2

    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnResumeStart(Ljava/lang/String;)V

    :cond_2
    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {p0, v3}, Lcom/bytedance/apm/agent/helper/d;->onPageShowHideAction(Ljava/lang/Object;Z)V

    goto/16 :goto_1

    :cond_3
    sget-wide p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    cmp-long p2, p0, v4

    if-lez p2, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnResumeEnd:J

    sget-boolean p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isFirstWindowFocusChanged:Z

    if-nez p0, :cond_8

    invoke-static {}, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnResumeEnd()V

    goto/16 :goto_1

    :cond_4
    const-string p2, "onWindowFocusChanged"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-static {p0}, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isValid(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    cmp-long p0, v6, v4

    if-lez p0, :cond_8

    sget-boolean p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isFirstWindowFocusChanged:Z

    if-nez p0, :cond_5

    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnWindowFocusChangedStart(Ljava/lang/String;)V

    sput-boolean v3, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->isFirstWindowFocusChanged:Z

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnWindowFocusedChangeStart:J

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x1388

    cmp-long p0, v6, v8

    if-gez p0, :cond_7

    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "begin_time"

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    invoke-virtual {p0, p2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "end_time"

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnWindowFocusedChangeStart:J

    invoke-virtual {p0, p2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p2, "page_type"

    const-string v2, "activity"

    invoke-virtual {p0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateEnd:J

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    sub-long/2addr v6, v8

    invoke-virtual {p2, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnResumeEnd:J

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnResumeStart:J

    sub-long/2addr v6, v8

    invoke-virtual {p2, v1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "activityOnCreateToWindowFocusChanged"

    sget-wide v1, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnWindowFocusedChangeStart:J

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    sub-long/2addr v1, v6

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "scene"

    sget-object v2, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_first"

    sget-object v2, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sMethodSet:Ljava/util/HashSet;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sMethodSet:Ljava/util/HashSet;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p1, "page_load"

    invoke-static {p1, p2, v0, p0}, Lcom/bytedance/apm/agent/monitor/a;->monitorPerformance(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    sput-wide v4, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sOnCreateStart:J

    const/4 p0, 0x0

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/ActivityInstrumentation;->sActivityName:Ljava/lang/String;

    :cond_8
    :goto_1
    return-void
.end method
