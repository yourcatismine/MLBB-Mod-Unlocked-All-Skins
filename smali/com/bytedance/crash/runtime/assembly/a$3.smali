.class Lcom/bytedance/crash/runtime/assembly/a$3;
.super Ljava/lang/Object;
.source "ActivityDataManager.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/runtime/assembly/a;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/runtime/assembly/a;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/assembly/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bytedance/crash/outer/a;->getActivityName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;J)J

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-static {p2}, Lcom/bytedance/crash/runtime/assembly/a;->a(Z)Z

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->b(Z)Z

    iget-object p2, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {p2}, Lcom/bytedance/crash/runtime/assembly/a;->c(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->b(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {p2}, Lcom/bytedance/crash/runtime/assembly/a;->e(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->d(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->b(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v2

    iget-object p2, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {p2}, Lcom/bytedance/crash/runtime/assembly/a;->d(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v3

    const-string v5, "onCreate"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V

    iget-object p2, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {p2}, Lcom/bytedance/crash/runtime/assembly/a;->f(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/ArrayList;

    move-result-object p2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/crash/outer/a;->getActivityName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v2, v0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->c(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->c(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->c(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->e(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->s(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->t(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;

    move-result-object v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    const-string v5, "onDestroy"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bytedance/crash/outer/a;->getActivityName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->d(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->d(Lcom/bytedance/crash/runtime/assembly/a;J)J

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->n(Lcom/bytedance/crash/runtime/assembly/a;)I

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->o(Lcom/bytedance/crash/runtime/assembly/a;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Z)Z

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->b(Z)Z

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->e(Lcom/bytedance/crash/runtime/assembly/a;J)J

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->o(Lcom/bytedance/crash/runtime/assembly/a;)I

    move-result v0

    if-gez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;I)I

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Z)Z

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->b(Z)Z

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->e(Lcom/bytedance/crash/runtime/assembly/a;J)J

    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v3}, Lcom/bytedance/crash/runtime/assembly/a;->l(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->p(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v5

    const-string v7, "onPause"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v8

    invoke-static/range {v3 .. v8}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bytedance/crash/outer/a;->getActivityName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->c(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->c(Lcom/bytedance/crash/runtime/assembly/a;J)J

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->i(Lcom/bytedance/crash/runtime/assembly/a;)I

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->j(Lcom/bytedance/crash/runtime/assembly/a;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Z)Z

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->c(Z)Z

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(I)I

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->k(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(J)J

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->m(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->l(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->c()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(I)I

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->k(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(J)J

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->b()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(I)I

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->k(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(J)J

    :cond_4
    :goto_1
    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v2}, Lcom/bytedance/crash/runtime/assembly/a;->m(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->k(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v4

    const-string v6, "onResume"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v7

    invoke-static/range {v2 .. v7}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bytedance/crash/outer/a;->getActivityName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->b(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->b(Lcom/bytedance/crash/runtime/assembly/a;J)J

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v3}, Lcom/bytedance/crash/runtime/assembly/a;->g(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->h(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v5

    const-string v7, "onStart"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v8

    invoke-static/range {v3 .. v8}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/bytedance/crash/outer/a;->getActivityName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->e(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;->f(Lcom/bytedance/crash/runtime/assembly/a;J)J

    iget-object v3, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v3}, Lcom/bytedance/crash/runtime/assembly/a;->q(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a$3;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {v0}, Lcom/bytedance/crash/runtime/assembly/a;->r(Lcom/bytedance/crash/runtime/assembly/a;)J

    move-result-wide v5

    const-string v7, "onStop"

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v8

    invoke-static/range {v3 .. v8}, Lcom/bytedance/crash/runtime/assembly/a;->a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V

    return-void
.end method
