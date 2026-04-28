.class Lcom/qiniu/droid/shortvideo/s/a$h;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "h"
.end annotation


# instance fields
.field private a:J

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/a;


# direct methods
.method private constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/droid/shortvideo/s/a$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/a$h;-><init>(Lcom/qiniu/droid/shortvideo/s/a;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 0

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->g(Lcom/qiniu/droid/shortvideo/s/a;)J

    move-result-wide p2

    iget-wide p4, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->a:J

    iget-object p6, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p6}, Lcom/qiniu/droid/shortvideo/s/a;->q(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object p6

    invoke-virtual {p6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result p6

    const p7, 0xf4240

    div-int/2addr p7, p6

    int-to-long p6, p7

    add-long/2addr p4, p6

    add-long/2addr p2, p4

    invoke-static {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/s/a;->c(Lcom/qiniu/droid/shortvideo/s/a;J)J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->r(Lcom/qiniu/droid/shortvideo/s/a;)V

    return-void

    :cond_0
    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->a:J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->n(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :goto_0
    :try_start_0
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/a;->o(Lcom/qiniu/droid/shortvideo/s/a;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_1

    :try_start_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/a;->n(Lcom/qiniu/droid/shortvideo/s/a;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p2

    :try_start_2
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;Z)Z

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->s(Lcom/qiniu/droid/shortvideo/s/a;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "MultiItemComposer"

    const-string p3, "cancel marked, stop video things now."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->f(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->i(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/a;->b()V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$h;->b:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/a;->p(Lcom/qiniu/droid/shortvideo/s/a;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_2
    return-void

    :catchall_0
    move-exception p2

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :goto_1
    throw p2

    :goto_2
    goto :goto_1
.end method
