.class public Lcom/bytedance/apm/entity/b;
.super Ljava/lang/Object;
.source "BatteryLogEntity.java"


# instance fields
.field private a:J

.field private b:Z

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:J

.field private f:Ljava/lang/String;

.field private g:J

.field private h:Ljava/lang/String;

.field private i:Z

.field private j:Ljava/lang/String;

.field private k:Z

.field public time:J

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ZJLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    iput-wide p2, p0, Lcom/bytedance/apm/entity/b;->time:J

    iput-object p4, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ZJLjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    iput-wide p2, p0, Lcom/bytedance/apm/entity/b;->time:J

    iput-object p4, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    iput-wide p5, p0, Lcom/bytedance/apm/entity/b;->e:J

    return-void
.end method

.method public constructor <init>(ZJLjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    iput-wide p2, p0, Lcom/bytedance/apm/entity/b;->time:J

    iput-object p4, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/bytedance/apm/entity/b;->c:Z

    return-void
.end method

.method public constructor <init>(ZJLjava/lang/String;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    iput-wide p2, p0, Lcom/bytedance/apm/entity/b;->time:J

    iput-object p4, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/bytedance/apm/entity/b;->c:Z

    iput-object p6, p0, Lcom/bytedance/apm/entity/b;->d:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ZJLjava/lang/String;ZLjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    iput-wide p2, p0, Lcom/bytedance/apm/entity/b;->time:J

    iput-object p4, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/bytedance/apm/entity/b;->c:Z

    iput-object p6, p0, Lcom/bytedance/apm/entity/b;->d:Ljava/lang/String;

    iput-wide p7, p0, Lcom/bytedance/apm/entity/b;->e:J

    return-void
.end method

.method public constructor <init>(ZJLjava/lang/String;ZLjava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    iput-wide p2, p0, Lcom/bytedance/apm/entity/b;->time:J

    iput-object p4, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/bytedance/apm/entity/b;->c:Z

    iput-object p6, p0, Lcom/bytedance/apm/entity/b;->d:Ljava/lang/String;

    iput-wide p7, p0, Lcom/bytedance/apm/entity/b;->e:J

    iput-object p9, p0, Lcom/bytedance/apm/entity/b;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAccumulation()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/b;->e:J

    return-wide v0
.end method

.method public getId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/b;->a:J

    return-wide v0
.end method

.method public getProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/entity/b;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getScene()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/entity/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getSource()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/entity/b;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getStartUuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/entity/b;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/b;->time:J

    return-wide v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getVersionId()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/entity/b;->g:J

    return-wide v0
.end method

.method public isBack()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->b:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isDeleteFlag()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->k:Z

    return v0
.end method

.method public isFront()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->b:Z

    return v0
.end method

.method public isMainProcess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->i:Z

    return v0
.end method

.method public isOff()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->c:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isOn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->c:Z

    return v0
.end method

.method public isStatus()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/entity/b;->c:Z

    return v0
.end method

.method public setAccumulation(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/b;->e:J

    return-void
.end method

.method public setDeleteFlag(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->k:Z

    return-void
.end method

.method public setId(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/b;->a:J

    return-void
.end method

.method public setMainProcess(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/entity/b;->i:Z

    return-void
.end method

.method public setProcessName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/entity/b;->h:Ljava/lang/String;

    return-void
.end method

.method public setScene(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/entity/b;->d:Ljava/lang/String;

    return-void
.end method

.method public setStartUuid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/entity/b;->j:Ljava/lang/String;

    return-void
.end method

.method public setVersionId(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/entity/b;->g:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BatteryLogEntity{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/entity/b;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", front="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/entity/b;->b:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/b;->time:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", type=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/b;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/entity/b;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", scene=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/b;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', accumulation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/b;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", source=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/b;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', versionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/entity/b;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", processName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/b;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mainProcess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/entity/b;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", startUuid=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/entity/b;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', deleteFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/entity/b;->k:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
