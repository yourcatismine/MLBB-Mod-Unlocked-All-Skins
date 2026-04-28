.class public Lcom/bytedance/apm/battery/config/a;
.super Ljava/lang/Object;
.source "BatteryDetectConfig.java"


# static fields
.field public static final KEY_MAX_NORMAL_ALARM_INVOKE_COUNT_10_MINS:Ljava/lang/String; = "max_normal_alarm_invoke_count"

.field public static final KEY_MAX_SINGLE_LOC_REQUEST_TIME:Ljava/lang/String; = "max_single_loc_request_time_second"

.field public static final KEY_MAX_SINGLE_WAKE_LOCK_HOLD_TIME:Ljava/lang/String; = "max_single_wake_lock_hold_time_second"

.field public static final KEY_MAX_TOTAL_LOC_REQUEST_COUNT_10_MINS:Ljava/lang/String; = "max_total_loc_request_count"

.field public static final KEY_MAX_TOTAL_LOC_REQUEST_TIME_10_MINS:Ljava/lang/String; = "max_total_loc_request_time_second"

.field public static final KEY_MAX_TOTAL_WAKE_LOCK_ACQUIRE_COUNT_10_MINS:Ljava/lang/String; = "max_total_wake_lock_acquire_count"

.field public static final KEY_MAX_TOTAL_WAKE_LOCK_HOLD_TIME_10_MINS:Ljava/lang/String; = "max_total_wake_lock_hold_time_second"

.field public static final KEY_MAX_WAKE_UP_ALARM_INVOKE_COUNT_10_MINS:Ljava/lang/String; = "max_wake_up_alarm_invoke_count"

.field public static final MAX_NORMAL_ALARM_INVOKE_COUNT_10_MINS:I = 0xa

.field public static final MAX_SINGLE_LOC_REQUEST_TIME_SECONDS:J = 0x78L

.field public static final MAX_SINGLE_WAKE_LOCK_HOLD_TIME_SECOND:J = 0x78L

.field public static final MAX_TOTAL_LOC_REQUEST_COUNT_10_MINS:I = 0x5

.field public static final MAX_TOTAL_LOC_REQUEST_TIME_10_MINS_SECOND:I = 0xf0

.field public static final MAX_TOTAL_WAKE_LOCK_ACQUIRE_COUNT_10_MINS:I = 0x5

.field public static final MAX_TOTAL_WAKE_LOCK_HOLD_TIME_10_MINS_SECOND:J = 0xf0L

.field public static final MAX_WAKE_UP_ALARM_INVOKE_COUNT_10_MINS:I = 0x5

.field private static a:J = 0x1d4c0L

.field private static b:J = 0x5L

.field private static c:J = 0x3a980L

.field private static d:I = 0x5

.field private static e:I = 0xa

.field private static f:J = 0x1d4c0L

.field private static g:I = 0x5

.field private static h:J = 0x3a980L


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

.method public static getMaxNormalAlarmInvokeCount()I
    .locals 1

    sget v0, Lcom/bytedance/apm/battery/config/a;->e:I

    return v0
.end method

.method public static getMaxSingleLocRequestTimeMs()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/battery/config/a;->f:J

    return-wide v0
.end method

.method public static getMaxSingleWakeLockHoldTimeMs()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/battery/config/a;->a:J

    return-wide v0
.end method

.method public static getMaxTotalLocRequestCount()I
    .locals 1

    sget v0, Lcom/bytedance/apm/battery/config/a;->g:I

    return v0
.end method

.method public static getMaxTotalLocRequestTimeMs()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/battery/config/a;->h:J

    return-wide v0
.end method

.method public static getMaxTotalWakeLockAcquireCount()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/battery/config/a;->b:J

    return-wide v0
.end method

.method public static getMaxTotalWakeLockHoldTimeMs()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/battery/config/a;->c:J

    return-wide v0
.end method

.method public static getMaxWakeUpAlarmInvokeCount()I
    .locals 1

    sget v0, Lcom/bytedance/apm/battery/config/a;->d:I

    return v0
.end method

.method public static setMaxNormalAlarmInvokeCount(I)V
    .locals 0

    sput p0, Lcom/bytedance/apm/battery/config/a;->e:I

    return-void
.end method

.method public static setMaxSingleLocRequestTimeMs(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/battery/config/a;->f:J

    return-void
.end method

.method public static setMaxSingleWakeLockHoldTimeMs(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/battery/config/a;->a:J

    return-void
.end method

.method public static setMaxTotalLocRequestCount(I)V
    .locals 0

    sput p0, Lcom/bytedance/apm/battery/config/a;->g:I

    return-void
.end method

.method public static setMaxTotalLocRequestTimeMs(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/battery/config/a;->h:J

    return-void
.end method

.method public static setMaxTotalWakeLockAcquireCount(I)V
    .locals 2

    int-to-long v0, p0

    sput-wide v0, Lcom/bytedance/apm/battery/config/a;->b:J

    return-void
.end method

.method public static setMaxTotalWakeLockHoldTimeMs(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/battery/config/a;->c:J

    return-void
.end method

.method public static setMaxWakeUpAlarmInvokeCount(I)V
    .locals 0

    sput p0, Lcom/bytedance/apm/battery/config/a;->d:I

    return-void
.end method
