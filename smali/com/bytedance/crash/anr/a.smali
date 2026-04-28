.class Lcom/bytedance/crash/anr/a;
.super Ljava/lang/Object;
.source "ANRConstants.java"


# static fields
.field public static final ANR_HANDLER_STATUS_TRACE:I = 0xc8

.field public static final ANR_HANDLER__NOT_SUPPORT_TRACE:I = 0x64

.field public static final ANR_HAPPEN_INTERVAL:J = 0x4e20L

.field public static final ANR_MONITOR_TABLE:Ljava/lang/String; = "anr_monitor_table"

.field public static final ANR_TRACES_FILE:Ljava/lang/String; = "/data/anr/traces.txt"

.field public static final LAST_ANR_HAPPEN_TIME:Ljava/lang/String; = "trace_anr_happen_time"

.field public static final THREAD_REPORT_LIMIT:J = 0x1f4L

.field public static final THREAD_WAIT_TIME:J = 0x1388L


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
