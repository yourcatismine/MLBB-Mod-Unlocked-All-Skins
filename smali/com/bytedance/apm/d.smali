.class public Lcom/bytedance/apm/d;
.super Ljava/lang/Object;
.source "ApmDebugger.java"


# static fields
.field private static a:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile b:I

.field private static volatile c:Z

.field private static volatile d:J

.field private static volatile e:Z

.field private static volatile f:J

.field private static volatile g:Z

.field private static volatile h:I

.field private static volatile i:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm/d;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v0, 0x78

    sput v0, Lcom/bytedance/apm/d;->b:I

    sput-boolean v1, Lcom/bytedance/apm/d;->c:Z

    const-wide/32 v2, 0x186a0

    sput-wide v2, Lcom/bytedance/apm/d;->d:J

    sput-boolean v1, Lcom/bytedance/apm/d;->e:Z

    sput-wide v2, Lcom/bytedance/apm/d;->f:J

    sput-boolean v1, Lcom/bytedance/apm/d;->g:Z

    const/16 v0, 0x3e8

    sput v0, Lcom/bytedance/apm/d;->h:I

    sput-boolean v1, Lcom/bytedance/apm/d;->i:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static endForceReportBattery()V
    .locals 1

    sget-object v0, Lcom/bytedance/apm/d;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void
.end method

.method public static forceReportBattery()V
    .locals 0

    return-void
.end method

.method public static getCpuInterval()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/d;->d:J

    return-wide v0
.end method

.method public static getMemInterval()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/d;->f:J

    return-wide v0
.end method

.method public static getReportInterval()I
    .locals 1

    sget v0, Lcom/bytedance/apm/d;->b:I

    return v0
.end method

.method public static hasCpuInterval()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/d;->e:Z

    return v0
.end method

.method public static hasMemInterval()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/d;->g:Z

    return v0
.end method

.method public static hasReportInterval()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/d;->c:Z

    return v0
.end method

.method public static setAsyncTimer(J)V
    .locals 0

    return-void
.end method

.method public static setBatteryTimer(J)V
    .locals 0

    return-void
.end method

.method public static setCpuInterval(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/d;->d:J

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/apm/d;->e:Z

    return-void
.end method

.method public static setMemInterval(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/d;->f:J

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/apm/d;->g:Z

    return-void
.end method

.method public static setReportInterval(I)V
    .locals 0

    sput p0, Lcom/bytedance/apm/d;->b:I

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/apm/d;->c:Z

    return-void
.end method

.method public static shouldForceReportBattery()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
