.class public Lcom/bytedance/apm6/cpu/exception/normal/d;
.super Lcom/bytedance/apm6/service/lifecycle/b;
.source "NormalCpuExceptionPolicy.java"

# interfaces
.implements Lcom/bytedance/apm6/cpu/exception/f;


# instance fields
.field private volatile a:Lcom/bytedance/apm6/cpu/exception/d;

.field private b:Lcom/bytedance/apm6/service/lifecycle/a;

.field private c:Lcom/bytedance/apm6/cpu/exception/g;

.field private d:Lcom/bytedance/apm6/cpu/exception/g;

.field private e:Lcom/bytedance/apm6/cpu/exception/g;

.field private f:Lcom/bytedance/apm6/cpu/exception/g;

.field private g:Lcom/bytedance/apm6/cpu/exception/g;


# direct methods
.method public constructor <init>()V
    .locals 8

    invoke-direct {p0}, Lcom/bytedance/apm6/service/lifecycle/b;-><init>()V

    const-class v0, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/service/lifecycle/a;

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->b:Lcom/bytedance/apm6/service/lifecycle/a;

    new-instance v1, Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {v1, v0}, Lcom/bytedance/apm6/cpu/exception/d;-><init>(Lcom/bytedance/apm6/service/lifecycle/a;)V

    iput-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/f;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/exception/normal/f;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->c:Lcom/bytedance/apm6/cpu/exception/g;

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/g;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/exception/normal/g;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->d:Lcom/bytedance/apm6/cpu/exception/g;

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/h;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/exception/normal/h;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->e:Lcom/bytedance/apm6/cpu/exception/g;

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/c;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/exception/normal/c;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->f:Lcom/bytedance/apm6/cpu/exception/g;

    new-instance v0, Lcom/bytedance/apm6/cpu/exception/normal/e;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/exception/normal/e;-><init>(Lcom/bytedance/apm6/cpu/exception/d;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->g:Lcom/bytedance/apm6/cpu/exception/g;

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->c:Lcom/bytedance/apm6/cpu/exception/g;

    iget-object v4, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->d:Lcom/bytedance/apm6/cpu/exception/g;

    iget-object v5, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->e:Lcom/bytedance/apm6/cpu/exception/g;

    iget-object v6, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->f:Lcom/bytedance/apm6/cpu/exception/g;

    iget-object v7, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->g:Lcom/bytedance/apm6/cpu/exception/g;

    invoke-virtual/range {v2 .. v7}, Lcom/bytedance/apm6/cpu/exception/d;->init(Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;Lcom/bytedance/apm6/cpu/exception/g;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->b:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v0, p0}, Lcom/bytedance/apm6/service/lifecycle/a;->register(Lcom/bytedance/apm6/service/lifecycle/c;)V

    return-void
.end method


# virtual methods
.method public onBackground(Landroid/app/Activity;)V
    .locals 1

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/cpu/exception/d;->onLifeCycleChange(Z)V

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 1

    iget-object p1, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm6/cpu/exception/d;->onLifeCycleChange(Z)V

    return-void
.end method

.method public startDetect(Lcom/bytedance/apm6/cpu/config/c;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/cpu/exception/d;->start(Lcom/bytedance/apm6/cpu/config/c;)V

    return-void
.end method

.method public stopDetect()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/exception/normal/d;->a:Lcom/bytedance/apm6/cpu/exception/d;

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/exception/d;->stop()V

    return-void
.end method
