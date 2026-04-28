.class Lcom/qiniu/droid/shortvideo/p/c$a;
.super Ljava/lang/Object;
.source "MVEffect.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/p/c;->b(II)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/p/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/p/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/p/c$a;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c$a;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/p/c;->a(Lcom/qiniu/droid/shortvideo/p/c;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c$a;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/p/c;->b(Lcom/qiniu/droid/shortvideo/p/c;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/p/c$a;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/p/c;->c(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c$a;->a:Lcom/qiniu/droid/shortvideo/p/c;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/p/c;->b(Lcom/qiniu/droid/shortvideo/p/c;Z)Z

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/p/c$a;->a:Lcom/qiniu/droid/shortvideo/p/c;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/p/c;->c(Lcom/qiniu/droid/shortvideo/p/c;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
