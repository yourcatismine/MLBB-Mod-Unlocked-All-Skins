.class public Lcom/bytedance/apm6/cpu/config/c;
.super Ljava/lang/Object;
.source "CpuExceptionConfig.java"


# static fields
.field private static final a:D = 3.0

.field private static final b:D = 6.0

.field private static final c:D = 0.05


# instance fields
.field private d:Z

.field private e:Z

.field private f:D

.field private g:D

.field private h:D

.field private i:Z

.field private j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/c;->d:Z

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/c;->e:Z

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    iput-wide v1, p0, Lcom/bytedance/apm6/cpu/config/c;->f:D

    const-wide/high16 v1, 0x4018000000000000L    # 6.0

    iput-wide v1, p0, Lcom/bytedance/apm6/cpu/config/c;->g:D

    const-wide v1, 0x3fa999999999999aL    # 0.05

    iput-wide v1, p0, Lcom/bytedance/apm6/cpu/config/c;->h:D

    iput-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/c;->i:Z

    return-void
.end method


# virtual methods
.method public getBackSceneMaxSpeedMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/config/c;->j:Ljava/util/Map;

    return-object v0
.end method

.method public getForeSceneMaxSpeedMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/config/c;->k:Ljava/util/Map;

    return-object v0
.end method

.method public getMaxProcessBackCpuSpeed()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/config/c;->f:D

    return-wide v0
.end method

.method public getMaxProcessForeCpuSpeed()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/config/c;->g:D

    return-wide v0
.end method

.method public getMaxThreadCpuRate()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/config/c;->h:D

    return-wide v0
.end method

.method public isCollectAllProcess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/c;->i:Z

    return v0
.end method

.method public isCollectMainThread()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/c;->e:Z

    return v0
.end method

.method public isOpen()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/cpu/config/c;->d:Z

    return v0
.end method

.method public setBackSceneMaxSpeedMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/config/c;->j:Ljava/util/Map;

    return-void
.end method

.method public setCollectAllProcess(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/config/c;->i:Z

    return-void
.end method

.method public setCollectMainThread(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/config/c;->e:Z

    return-void
.end method

.method public setForeSceneMaxSpeedMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/config/c;->k:Ljava/util/Map;

    return-void
.end method

.method public setMaxProcessBackCpuSpeed(D)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/config/c;->f:D

    return-void
.end method

.method public setMaxProcessForeCpuSpeed(D)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/config/c;->g:D

    return-void
.end method

.method public setMaxThreadCpuRate(D)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/config/c;->h:D

    return-void
.end method

.method public setOpen(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/cpu/config/c;->d:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CpuExceptionConfig{isOpen="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/config/c;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isCollectMainThread="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/config/c;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", maxProcessBackCpuSpeed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/config/c;->f:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", maxProcessForeCpuSpeed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/config/c;->g:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", maxThreadCpuRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/cpu/config/c;->h:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", isCollectAllProcess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm6/cpu/config/c;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", backSceneMaxSpeedMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/config/c;->j:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", foreSceneMaxSpeedMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/config/c;->k:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
