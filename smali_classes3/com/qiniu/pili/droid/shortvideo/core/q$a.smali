.class Lcom/qiniu/pili/droid/shortvideo/core/q$a;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$a;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->Z(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
