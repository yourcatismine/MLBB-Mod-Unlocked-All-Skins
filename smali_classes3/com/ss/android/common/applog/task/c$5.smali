.class Lcom/ss/android/common/applog/task/c$5;
.super Ljava/lang/Object;
.source "TaskPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/task/c;->onTaskPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/ss/android/common/applog/task/c;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/task/c;J)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    iput-wide p2, p0, Lcom/ss/android/common/applog/task/c$5;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "onTaskPause"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;Z)Z

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->b(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "wait 15000 to close current session"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/c$5;->a:J

    invoke-virtual {v0, v1, v2}, Lcom/ss/android/common/applog/task/d;->setLatestEndTime(J)V

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->g(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Lcom/ss/android/common/applog/TeaThread;->repost(Ljava/lang/Runnable;J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToSp(Lcom/ss/android/common/applog/task/d;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$5;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->h(Lcom/ss/android/common/applog/task/c;)V

    goto :goto_0

    :cond_0
    const-string v0, "onTaskPause when bg, but no session available"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->w(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
