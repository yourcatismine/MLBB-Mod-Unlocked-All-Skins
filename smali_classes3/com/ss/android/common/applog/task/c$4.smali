.class Lcom/ss/android/common/applog/task/c$4;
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

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c$4;->a:Lcom/ss/android/common/applog/task/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$4;->a:Lcom/ss/android/common/applog/task/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/task/c;->b(Lcom/ss/android/common/applog/task/c;Z)Z

    const-string v0, "fire pending Sessions"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c$4;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v1}, Lcom/ss/android/common/applog/task/c;->k(Lcom/ss/android/common/applog/task/c;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ss/android/common/applog/task/d;

    iget-object v2, p0, Lcom/ss/android/common/applog/task/c$4;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v2}, Lcom/ss/android/common/applog/task/c;->d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/ss/android/common/applog/task/b;->saveTaskSessionToDb(Lcom/ss/android/common/applog/task/d;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c$4;->a:Lcom/ss/android/common/applog/task/c;

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->k(Lcom/ss/android/common/applog/task/c;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method
