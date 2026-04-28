.class public Lcom/bytedance/apm6/disk/config/a;
.super Ljava/lang/Object;
.source "DiskConfig.java"


# instance fields
.field private a:Z

.field private b:J

.field private c:J

.field private d:J

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:J

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private l:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCustomRelativePaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/disk/config/a;->j:Ljava/util/List;

    return-object v0
.end method

.method public getDiskThresholdBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/config/a;->b:J

    return-wide v0
.end method

.method public getFileThresholdBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/config/a;->d:J

    return-wide v0
.end method

.method public getFolderThresholdBytes()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/config/a;->c:J

    return-wide v0
.end method

.method public getIgnoredRelativePaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/disk/config/a;->k:Ljava/util/List;

    return-object v0
.end method

.method public getOutdatedIntervalMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/disk/config/a;->i:J

    return-wide v0
.end method

.method public getReportExceptionDirMaxCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/disk/config/a;->h:I

    return v0
.end method

.method public getReportMaxCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/disk/config/a;->e:I

    return v0
.end method

.method public getReportMaxOutdatedCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/disk/config/a;->f:I

    return v0
.end method

.method public getReportMaxTopCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/disk/config/a;->g:I

    return v0
.end method

.method public isEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/disk/config/a;->a:Z

    return v0
.end method

.method public isSample()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/disk/config/a;->l:Z

    return v0
.end method

.method public setCustomRelativePaths(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm6/disk/config/a;->j:Ljava/util/List;

    return-void
.end method

.method public setDiskThresholdBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/disk/config/a;->b:J

    return-void
.end method

.method public setEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/disk/config/a;->a:Z

    return-void
.end method

.method public setFileThresholdBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/disk/config/a;->d:J

    return-void
.end method

.method public setFolderThresholdBytes(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/disk/config/a;->c:J

    return-void
.end method

.method public setIgnoredRelativePaths(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm6/disk/config/a;->k:Ljava/util/List;

    return-void
.end method

.method public setOutdatedIntervalMs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/disk/config/a;->i:J

    return-void
.end method

.method public setReportExceptionDirMaxCount(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/disk/config/a;->h:I

    return-void
.end method

.method public setReportMaxCount(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/disk/config/a;->e:I

    return-void
.end method

.method public setReportMaxOutdatedCount(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/disk/config/a;->f:I

    return-void
.end method

.method public setReportMaxTopCount(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/disk/config/a;->g:I

    return-void
.end method

.method public setSample(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/disk/config/a;->l:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DiskConfig{isEnable="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/apm6/disk/config/a;->a:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", diskThresholdBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/disk/config/a;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", folderThresholdBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/disk/config/a;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", fileThresholdBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/disk/config/a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", reportMaxCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/disk/config/a;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reportMaxOutdatedCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/disk/config/a;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reportMaxTopCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/disk/config/a;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reportExceptionDirMaxCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/disk/config/a;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", outdatedIntervalMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/disk/config/a;->i:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", customRelativePaths="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/config/a;->j:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ignoredRelativePaths="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/disk/config/a;->k:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isSample="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/disk/config/a;->l:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
