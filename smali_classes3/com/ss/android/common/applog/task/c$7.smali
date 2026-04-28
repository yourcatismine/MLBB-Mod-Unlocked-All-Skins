.class Lcom/ss/android/common/applog/task/c$7;
.super Ljava/lang/Object;
.source "TaskPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/task/c;->onTaskResume()V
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

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    iput-wide p2, p0, Lcom/ss/android/common/applog/task/c$7;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "onTaskResume"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;Z)Z

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->b(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;Z)Z

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "pure bg launch , so create a new task session"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    new-instance v1, Lcom/ss/android/common/applog/task/d;

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/c$7;->a:J

    invoke-direct {v1, v2, v3}, Lcom/ss/android/common/applog/task/d;-><init>(J)V

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/b;->clearSessionSp()V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/common/applog/task/d;->getSessionId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/d;->getLatestEndTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/c$7;->a:J

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3a98

    const-string/jumbo v4, "task time diff "

    cmp-long v5, v2, v0

    if-gtz v5, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " , is less than 15000 so , merge in previous session"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->g(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/TeaThread;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Lcom/ss/android/common/applog/task/d;->addNonTaskTime(J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/c$7;->a:J

    invoke-virtual {v0, v1, v2}, Lcom/ss/android/common/applog/task/d;->setLatestEndTime(J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToSp(Lcom/ss/android/common/applog/task/d;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/common/applog/task/d;->getSessionId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " , is bigger than 15000 so close current session and create new session"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->g(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/TeaThread;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->g(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    new-instance v1, Lcom/ss/android/common/applog/task/d;

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/c$7;->a:J

    invoke-direct {v1, v2, v3}, Lcom/ss/android/common/applog/task/d;-><init>(J)V

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/b;->clearSessionSp()V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$7;->b:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/common/applog/task/d;->getSessionId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
