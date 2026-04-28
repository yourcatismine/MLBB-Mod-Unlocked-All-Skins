.class Lcom/ss/android/common/applog/task/c$3;
.super Ljava/lang/Object;
.source "TaskPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/common/applog/task/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/common/applog/task/c;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/task/c;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "closeCurrentSession currentSession is null : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->m(Lcom/ss/android/common/applog/task/c;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "is fired : so save session to Db"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToDb(Lcom/ss/android/common/applog/task/d;)V

    goto :goto_1

    :cond_1
    const-string v0, "is not fired : so save session in pendingSessions"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->k(Lcom/ss/android/common/applog/task/c;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$3;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ss/android/common/applog/task/b;->clearSessionSp()V

    goto :goto_2

    :cond_2
    const-string v0, "closeCurrentSession found that currentSession is null"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->w(Ljava/lang/String;)V

    :goto_2
    return-void
.end method
