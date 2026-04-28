.class public Lcom/bytedance/apm6/cpu/exception/normal/e;
.super Lcom/bytedance/apm6/cpu/exception/a;
.source "NormalIdleState.java"


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    return-void
.end method


# virtual methods
.method public onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/bytedance/apm6/cpu/exception/a;->onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/e;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V

    return-void
.end method

.method public onLifeCycleChange(Z)V
    .locals 2

    invoke-super {p0, p1}, Lcom/bytedance/apm6/cpu/exception/a;->onLifeCycleChange(Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "life cycle change when state is idle, lifecycle change to back?: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm6/cpu/exception/normal/e;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/e;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/exception/d;->onProcessDetect()V

    return-void
.end method

.method public onStopDetect()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/apm6/cpu/exception/a;->onStopDetect()V

    return-void
.end method

.method public provideType()Lcom/bytedance/apm6/cpu/exception/h;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/exception/h;->IDLE:Lcom/bytedance/apm6/cpu/exception/h;

    return-object v0
.end method
