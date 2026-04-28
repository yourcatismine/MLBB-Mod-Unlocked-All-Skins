.class public final Lcom/bytedance/apm6/memory/config/a;
.super Ljava/lang/Object;
.source "MemoryConfig.java"


# static fields
.field public static final BENCHMARK_RATE:D = 0.8

.field public static final MEM_MONITOR_INTERVAL_SECONDS:J = 0x78L

.field public static final REACH_TOP_MIN_RATE:D = 0.5


# instance fields
.field private a:J

.field private b:D

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:Z


# direct methods
.method public constructor <init>(JDZZZZ)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    const-wide/16 p1, 0x78

    iput-wide p1, p0, Lcom/bytedance/apm6/memory/config/a;->a:J

    goto :goto_0

    :cond_0
    iput-wide p1, p0, Lcom/bytedance/apm6/memory/config/a;->a:J

    :goto_0
    iput-wide p3, p0, Lcom/bytedance/apm6/memory/config/a;->b:D

    iput-boolean p8, p0, Lcom/bytedance/apm6/memory/config/a;->f:Z

    iput-boolean p5, p0, Lcom/bytedance/apm6/memory/config/a;->c:Z

    iput-boolean p6, p0, Lcom/bytedance/apm6/memory/config/a;->d:Z

    iput-boolean p7, p0, Lcom/bytedance/apm6/memory/config/a;->e:Z

    return-void
.end method


# virtual methods
.method public isApm6SampleEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/config/a;->f:Z

    return v0
.end method

.method public isRealTimeMemEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/config/a;->d:Z

    return v0
.end method

.method public isStopWhenBackground()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/config/a;->c:Z

    return v0
.end method

.method public isUploadEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/memory/config/a;->e:Z

    return v0
.end method

.method public memoryCollectionInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/memory/config/a;->a:J

    return-wide v0
.end method

.method public memoryTopCheckThreshold()D
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm6/memory/config/a;->b:D

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    return-wide v0

    :cond_0
    const-wide v0, 0x3fe999999999999aL    # 0.8

    return-wide v0
.end method

.method public setRealTimeMemEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/memory/config/a;->d:Z

    return-void
.end method

.method public setStopWhenBackground(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/memory/config/a;->c:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MemoryConfig{memoryCollectionInterval="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/config/a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", memoryTopCheckThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/memory/config/a;->b:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", isStopWhenBackground="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/config/a;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isRealTimeMemEnable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/config/a;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isUploadEnable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/config/a;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isApm6SampleEnable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/memory/config/a;->f:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
