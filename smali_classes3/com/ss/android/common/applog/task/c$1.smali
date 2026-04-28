.class Lcom/ss/android/common/applog/task/c$1;
.super Landroid/os/Handler;
.source "TaskPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/task/c;->a()Landroid/os/Handler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/common/applog/task/c;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/task/c;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_2

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/d;->getSessionId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/TeaUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v2}, Lcom/ss/android/common/applog/task/c;->b(Lcom/ss/android/common/applog/task/c;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v2}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/ss/android/common/applog/task/d;->setLatestEndTime(J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToSp(Lcom/ss/android/common/applog/task/d;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0, p1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {p1}, Lcom/ss/android/common/applog/task/c;->e(Lcom/ss/android/common/applog/task/c;)V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {p1}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/b;->clearSessionSp()V

    iget-object p1, p0, Lcom/ss/android/common/applog/task/c$1;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {p1}, Lcom/ss/android/common/applog/task/c;->e(Lcom/ss/android/common/applog/task/c;)V

    :goto_1
    return-void
.end method
