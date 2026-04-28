.class public Lcom/bytedance/apm6/cpu/config/a;
.super Ljava/lang/Object;
.source "CpuConfig.java"


# static fields
.field private static final a:J = 0x78L

.field private static final b:J = 0x258L

.field private static final c:J = 0x4b0L


# instance fields
.field private d:J

.field private e:J

.field private f:J

.field private g:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x78

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/config/a;->d:J

    const-wide/16 v0, 0x258

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/config/a;->e:J

    const-wide/16 v0, 0x4b0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/config/a;->f:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/a;->g:Z

    return-void
.end method


# virtual methods
.method public getBackCollectInterval()J
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/config/a;->e:J

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public getFrontCollectInterval()J
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/config/a;->d:J

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public getMonitorInterval()J
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/config/a;->f:J

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public isEnableUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/a;->g:Z

    return v0
.end method

.method public setBackCollectInterval(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/config/a;->e:J

    return-void
.end method

.method public setEnableUpload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/config/a;->g:Z

    return-void
.end method

.method public setFrontCollectInterval(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/config/a;->d:J

    return-void
.end method

.method public setMonitorInterval(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/config/a;->f:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CpuConfig{mFrontCollectInterval="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/config/a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mBackCollectInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/config/a;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mMonitorInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/config/a;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mEnableUpload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/config/a;->g:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
