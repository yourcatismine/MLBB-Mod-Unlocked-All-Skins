.class public Lcom/bytedance/apm/config/g;
.super Ljava/lang/Object;
.source "FluencyConfig.java"


# instance fields
.field private a:Z

.field private b:Z

.field private c:J

.field private d:Z

.field private e:Z

.field private f:I

.field private g:Z

.field private h:J

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:J

.field private m:J

.field private n:Z

.field private o:Z

.field private p:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAtraceTag()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/g;->c:J

    return-wide v0
.end method

.method public getBlockMonitorMode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/config/g;->f:I

    return v0
.end method

.method public getBlockThreshold()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/g;->l:J

    return-wide v0
.end method

.method public getSeriousBlockThreshold()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/g;->h:J

    return-wide v0
.end method

.method public getSlowMethodDropThreshold()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/g;->m:J

    return-wide v0
.end method

.method public isAllowSceneEnable(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/config/g;->p:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public isBlockDumpStackEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->d:Z

    return v0
.end method

.method public isBlockEnableUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->n:Z

    return v0
.end method

.method public isDropEnableUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->j:Z

    return v0
.end method

.method public isDropSlowMethodSwitch()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->o:Z

    return v0
.end method

.method public isEnableGfxMonitor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->e:Z

    return v0
.end method

.method public isEnableStackSampling()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->a:Z

    return v0
.end method

.method public isEnableTrace()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->b:Z

    return v0
.end method

.method public isFpsEnableUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->k:Z

    return v0
.end method

.method public isSeriousBlockEnableUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->g:Z

    return v0
.end method

.method public isSlowMethodEnableUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/g;->i:Z

    return v0
.end method

.method public setAllowScene(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/g;->p:Lorg/json/JSONObject;

    return-void
.end method

.method public setAtraceTag(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/g;->c:J

    return-void
.end method

.method public setBlockDumpStackEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->d:Z

    return-void
.end method

.method public setBlockEnableUpload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->n:Z

    return-void
.end method

.method public setBlockMonitorMode(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/config/g;->f:I

    return-void
.end method

.method public setBlockThreshold(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/g;->l:J

    return-void
.end method

.method public setDropEnableUpload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->j:Z

    return-void
.end method

.method public setDropSlowMethodSwitch(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->o:Z

    return-void
.end method

.method public setEnableGfxMonitor(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->e:Z

    return-void
.end method

.method public setEnableStackSampling(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->a:Z

    return-void
.end method

.method public setEnableTrace(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->b:Z

    return-void
.end method

.method public setFpsEnableUpload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->k:Z

    return-void
.end method

.method public setSeriousBlockEnableUpload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->g:Z

    return-void
.end method

.method public setSeriousBlockThreshold(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/g;->h:J

    return-void
.end method

.method public setSlowMethodDropThreshold(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/g;->m:J

    return-void
.end method

.method public setSlowMethodEnableUpload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/g;->i:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FluencyConfig{enableStackSampling="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->a:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", enableTrace="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->b:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", atraceTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/config/g;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockDumpStackEnable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", enableGfxMonitor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", blockMonitorMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm/config/g;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", seriousBlockEnableUpload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->g:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", seriousBlockThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/config/g;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", slowMethodEnableUpload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", dropEnableUpload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->j:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", fpsEnableUpload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->k:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", blockThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/config/g;->l:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", slowMethodDropThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/config/g;->m:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockEnableUpload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->n:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", dropSlowMethodSwitch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/config/g;->o:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
