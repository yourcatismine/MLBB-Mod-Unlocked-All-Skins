.class public Lcom/ss/android/common/lib/a;
.super Ljava/lang/Object;
.source "MobClickCombiner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/lib/a$a;
    }
.end annotation


# static fields
.field private static a:Lcom/ss/android/common/lib/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/ss/android/common/lib/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v1, :cond_0

    invoke-interface {v1, p0}, Lcom/ss/android/common/lib/a$a;->init(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_2

    invoke-interface {v0, p0, p1}, Lcom/ss/android/common/lib/a$a;->onEvent(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_2

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0, p0, p1}, Lcom/ss/android/common/lib/a$a;->onEvent(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-interface {v0, p0, p1, p2}, Lcom/ss/android/common/lib/a$a;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 9

    const-string v1, "event_v1"

    const/4 v8, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/lib/a;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 9

    const-string v1, "event_v1"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    move-object/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/lib/a;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 9

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/lib/a;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 13

    move-object v9, p0

    move-object v10, p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v11, "event_v1"

    if-eqz v0, :cond_1

    move-object v12, v11

    goto :goto_0

    :cond_1
    move-object v12, p1

    :goto_0
    if-eqz v9, :cond_4

    move-object v0, p0

    move-object v1, v12

    move-object v2, p2

    move-object/from16 v3, p3

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_4

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0, p0, p2}, Lcom/ss/android/common/lib/a$a;->onEvent(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object/from16 v1, p3

    invoke-interface {v0, p0, p2, v1}, Lcom/ss/android/common/lib/a$a;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public static onEventCount(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    const-string v2, "event_v1"

    int-to-long v5, p3

    const-wide/16 v7, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v1 .. v8}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    :cond_1
    return-void
.end method

.method public static onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 9

    const-string v1, "event_v1"

    const/4 v8, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/lib/a;->onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 9

    const-string v1, "event_v1"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    move-object/from16 v8, p7

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/lib/a;->onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 9

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-static/range {v0 .. v8}, Lcom/ss/android/common/lib/a;->onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    return-void
.end method

.method public static onEventWithoutAgent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 10

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "event_v1"

    move-object v2, v0

    goto :goto_0

    :cond_1
    move-object v2, p1

    :goto_0
    if-eqz p0, :cond_2

    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    invoke-static/range {v1 .. v9}, Lcom/ss/android/common/applog/AppLog;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    :cond_2
    return-void
.end method

.method public static onPause(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onPause(Landroid/content/Context;)V

    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/ss/android/common/lib/a$a;->onPause(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onPauseWithoutAgent(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onPause(Landroid/content/Context;)V

    return-void
.end method

.method public static onResume(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onResume(Landroid/content/Context;)V

    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/ss/android/common/lib/a$a;->onResume(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static onResumeWithoutAgent(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->onResume(Landroid/content/Context;)V

    return-void
.end method

.method public static setAgent(Lcom/ss/android/common/lib/a$a;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    return-void
.end method

.method public static setAgentChannel(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/ss/android/common/lib/a$a;->setAgentChannel(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setCustomVersion(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/ss/android/common/lib/a$a;->setCustomVersion(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setVersionInfo(Ljava/lang/String;I)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/lib/a;->a:Lcom/ss/android/common/lib/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/ss/android/common/lib/a$a;->setCustomVersion(Ljava/lang/String;)V

    invoke-interface {v0, p1}, Lcom/ss/android/common/lib/a$a;->setCustomVersionCode(I)V

    :cond_0
    return-void
.end method
