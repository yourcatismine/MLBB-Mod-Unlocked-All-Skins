.class public abstract Lcom/bytedance/apm6/cpu/exception/normal/a;
.super Lcom/bytedance/apm6/cpu/exception/a;
.source "BaseProcessDetectState.java"


# instance fields
.field protected c:Z

.field private d:Lcom/bytedance/apm6/cpu/config/c;

.field private e:Lcom/bytedance/apm6/util/timetask/a;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 6

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    new-instance p1, Lcom/bytedance/apm6/cpu/exception/normal/a$1;

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/normal/a;->a()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/normal/a;->a()J

    move-result-wide v4

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/cpu/exception/normal/a$1;-><init>(Lcom/bytedance/apm6/cpu/exception/normal/a;JJ)V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->e:Lcom/bytedance/apm6/util/timetask/a;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/exception/normal/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/exception/normal/a;->c()V

    return-void
.end method

.method private c()V
    .locals 5

    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/b;->isNeedSkipJudge()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/normal/a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/cpu/exception/e;->collectSpeed()D

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v2}, Lcom/bytedance/apm6/cpu/exception/d;->getAssistStat()Lcom/bytedance/watson/assist/api/c;

    move-result-object v2

    if-eqz v2, :cond_2

    double-to-float v3, v0

    invoke-interface {v2, v3}, Lcom/bytedance/watson/assist/api/c;->isCpuAbnormalProcess(F)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->d:Lcom/bytedance/apm6/cpu/config/c;

    iget-boolean v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->c:Z

    invoke-static {v2, v0, v1, v3}, Lcom/bytedance/apm6/cpu/exception/b;->judge(Lcom/bytedance/apm6/cpu/config/c;DZ)Z

    move-result v2

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->d:Lcom/bytedance/apm6/cpu/config/c;

    iget-boolean v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->c:Z

    invoke-static {v2, v0, v1, v3}, Lcom/bytedance/apm6/cpu/exception/b;->judge(Lcom/bytedance/apm6/cpu/config/c;DZ)Z

    move-result v2

    :cond_3
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "run judge process cpu usage task, is over max threshold?: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " speed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", back max speed: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->d:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessBackCpuSpeed()D

    move-result-wide v0

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, ", fore max speed: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->d:Lcom/bytedance/apm6/cpu/config/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/config/c;->getMaxProcessForeCpuSpeed()D

    move-result-wide v0

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/cpu/exception/normal/a;->a(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/bytedance/apm6/cpu/exception/normal/a;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :cond_4
    return-void
.end method


# virtual methods
.method protected abstract a()J
.end method

.method protected abstract a(Z)Z
.end method

.method protected abstract b()Z
.end method

.method public onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/bytedance/apm6/cpu/exception/a;->onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->d:Lcom/bytedance/apm6/cpu/config/c;

    iput-boolean p2, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->c:Z

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public onLifeCycleChange(Z)V
    .locals 1

    invoke-super {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;->onLifeCycleChange(Z)V

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/d;->onIdle()V

    return-void
.end method

.method public onStopDetect()V
    .locals 2

    invoke-super {p0}, Lcom/bytedance/apm6/cpu/exception/a;->onStopDetect()V

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/a;->e:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method
