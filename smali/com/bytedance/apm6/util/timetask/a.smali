.class public abstract Lcom/bytedance/apm6/util/timetask/a;
.super Ljava/lang/Object;
.source "AsyncTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:J

.field private b:Z

.field private c:J


# direct methods
.method public constructor <init>()V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm6/util/timetask/a;-><init>(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/apm6/util/timetask/a;->a:J

    iput-wide p3, p0, Lcom/bytedance/apm6/util/timetask/a;->c:J

    const-wide/16 p1, 0x0

    cmp-long v0, p3, p1

    if-lez v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/apm6/util/timetask/a;->b:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public final getInitialDelay()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/util/timetask/a;->a:J

    return-wide v0
.end method

.method public final getLoopInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/util/timetask/a;->c:J

    return-wide v0
.end method

.method public final isLoop()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/util/timetask/a;->b:Z

    return v0
.end method
