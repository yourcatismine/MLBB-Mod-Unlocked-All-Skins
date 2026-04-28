.class public Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;
.super Ljava/lang/Object;
.source "AppAgent.java"


# static fields
.field private static final a:Ljava/lang/String; = "<init>"

.field private static final b:Ljava/lang/String; = "attachBaseContext"

.field private static final c:Ljava/lang/String; = "onCreate"

.field private static d:J

.field private static e:J

.field private static f:J

.field private static g:J

.field private static h:J

.field private static i:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onTrace(Ljava/lang/String;Z)V
    .locals 12

    const-string v0, "<init>"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->d:J

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->e:J

    goto :goto_0

    :cond_1
    const-string v0, "attachBaseContext"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->f:J

    goto :goto_0

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->g:J

    goto :goto_0

    :cond_3
    const-string v0, "onCreate"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    if-eqz p1, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->h:J

    goto :goto_0

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sput-wide v10, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->i:J

    sget-wide v0, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->d:J

    sget-wide v2, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->e:J

    sget-wide v4, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->f:J

    sget-wide v6, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->g:J

    sget-wide v8, Lcom/bytedance/apm/agent/v2/instrumentation/AppAgent;->h:J

    invoke-static/range {v0 .. v11}, Lcom/bytedance/apm/agent/tracing/a;->assignAppTime(JJJJJJ)V

    :cond_5
    :goto_0
    return-void
.end method
