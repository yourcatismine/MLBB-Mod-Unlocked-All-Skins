.class public abstract Lcom/bytedance/apm6/cpu/exception/a;
.super Ljava/lang/Object;
.source "BaseCpuExceptionState.java"

# interfaces
.implements Lcom/bytedance/apm6/cpu/exception/g;


# static fields
.field protected static final b:Z


# instance fields
.field protected a:Lcom/bytedance/apm6/cpu/exception/d;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm6/cpu/exception/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/exception/a;->a:Lcom/bytedance/apm6/cpu/exception/d;

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/a;->provideType()Lcom/bytedance/apm6/cpu/exception/h;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "APM-CPU"

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onEnterThisState(Lcom/bytedance/apm6/cpu/config/c;Z)V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "enter : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/a;->provideType()Lcom/bytedance/apm6/cpu/exception/h;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "APM-CPU"

    invoke-static {p2, p1}, Lcom/bytedance/apm6/util/log/b;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onLifeCycleChange(Z)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onLifeCycleChange when state is : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/a;->provideType()Lcom/bytedance/apm6/cpu/exception/h;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "APM-CPU"

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onStopDetect()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stop detect when state is : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm6/cpu/exception/a;->provideType()Lcom/bytedance/apm6/cpu/exception/h;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
