.class Lcom/ss/android/common/applog/task/c$2;
.super Ljava/lang/Object;
.source "TaskPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/task/c;->onExitBg(JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/ss/android/common/applog/task/c;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/task/c;JLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    iput-wide p2, p0, Lcom/ss/android/common/applog/task/c$2;->a:J

    iput-object p4, p0, Lcom/ss/android/common/applog/task/c$2;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "onExitBg"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->b(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Z)Z

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->f(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/TeaThread;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->g(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/TeaThread;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->h(Lcom/ss/android/common/applog/task/c;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/b;->clearSessionSp()V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->i(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/c$2;->a:J

    iget-object v2, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v2}, Lcom/ss/android/common/applog/task/c;->j(Lcom/ss/android/common/applog/task/c;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7530

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gtz v5, :cond_0

    const-string/jumbo v0, "time diff is less than 30000 , so clear current session"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->k(Lcom/ss/android/common/applog/task/c;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0, v4}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v0, "close current session"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$2;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/d;->setEndSessionId(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/c$2;->a:J

    invoke-virtual {v0, v1, v2}, Lcom/ss/android/common/applog/task/d;->setLatestEndTime(J)V

    :cond_1
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToDb(Lcom/ss/android/common/applog/task/d;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0, v4}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    :cond_2
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->f(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$2;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->l(Lcom/ss/android/common/applog/task/c;)V

    :cond_4
    return-void
.end method
