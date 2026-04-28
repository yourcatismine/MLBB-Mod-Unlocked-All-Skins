.class Lcom/ss/android/common/applog/task/c$6;
.super Ljava/lang/Object;
.source "TaskPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/task/c;->onEnterBg(JLjava/lang/String;)V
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

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    iput-wide p2, p0, Lcom/ss/android/common/applog/task/c$6;->a:J

    iput-object p4, p0, Lcom/ss/android/common/applog/task/c$6;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "onEnterBg"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->b(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->l(Lcom/ss/android/common/applog/task/c;)V

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->f(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x753a

    invoke-virtual {v0, v1, v2, v3}, Lcom/ss/android/common/applog/TeaThread;->repost(Ljava/lang/Runnable;J)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    iget-wide v1, p0, Lcom/ss/android/common/applog/task/c$6;->a:J

    invoke-static {v0, v1, v2}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;J)J

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Z)Z

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->c(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;Z)Z

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "enter bg , bug there is already a bg task is running"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->w(Ljava/lang/String;)V

    :cond_0
    const-string/jumbo v0, "task is running , so create a new task session"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    new-instance v1, Lcom/ss/android/common/applog/task/d;

    iget-wide v2, p0, Lcom/ss/android/common/applog/task/c$6;->a:J

    invoke-direct {v1, v2, v3}, Lcom/ss/android/common/applog/task/d;-><init>(J)V

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$6;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/d;->setFrontSessionId(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$6;->c:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/common/applog/task/d;->getSessionId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
