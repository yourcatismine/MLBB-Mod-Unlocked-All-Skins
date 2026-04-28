.class public Lcom/bytedance/applog/monitor/f;
.super Ljava/lang/Object;
.source "TimeUtils.java"


# static fields
.field static final a:I = 0x5265c00

.field static b:J

.field static c:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a()V
    .locals 4

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/applog/monitor/f;->b:J

    const-wide/32 v2, 0x5265c00

    add-long/2addr v0, v2

    sput-wide v0, Lcom/bytedance/applog/monitor/f;->c:J

    return-void
.end method

.method private static b()J
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/bytedance/applog/monitor/f;->c:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    invoke-static {}, Lcom/bytedance/applog/monitor/f;->a()V

    :cond_0
    sget-wide v0, Lcom/bytedance/applog/monitor/f;->b:J

    return-wide v0
.end method

.method public static isToday(J)Z
    .locals 3

    invoke-static {}, Lcom/bytedance/applog/monitor/f;->b()J

    move-result-wide v0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
