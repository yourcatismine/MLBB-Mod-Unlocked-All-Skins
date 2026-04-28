.class Lcom/qiniu/droid/shortvideo/s/b$h;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "h"
.end annotation


# instance fields
.field private a:J

.field private b:J

.field final synthetic c:Lcom/qiniu/droid/shortvideo/s/b;


# direct methods
.method private constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/droid/shortvideo/s/b$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/droid/shortvideo/s/b$h;-><init>(Lcom/qiniu/droid/shortvideo/s/b;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 2

    const-wide/16 p1, 0x0

    if-eqz p7, :cond_2

    iget-object p3, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p3}, Lcom/qiniu/droid/shortvideo/s/b;->m(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide p4

    iget-wide p6, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->a:J

    iget-wide v0, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->b:J

    sub-long/2addr p6, v0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->n(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingFps()I

    move-result v0

    const v1, 0xf4240

    div-int/2addr v1, v0

    int-to-long v0, v1

    add-long/2addr p6, v0

    add-long/2addr p4, p6

    invoke-static {p3, p4, p5}, Lcom/qiniu/droid/shortvideo/s/b;->b(Lcom/qiniu/droid/shortvideo/s/b;J)J

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->b:J

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->j(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/util/LinkedList;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->j(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->b(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->b(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/s/b;->b(Lcom/qiniu/droid/shortvideo/s/b;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "MultiVideoComposer"

    const-string/jumbo p3, "video tracks concate done, stop video encoder now."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->l(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_0
    return-void

    :cond_2
    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->a:J

    iget-object p5, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p5}, Lcom/qiniu/droid/shortvideo/s/b;->j(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p6

    invoke-static {p5, p6}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/util/LinkedList;)Z

    move-result p5

    if-eqz p5, :cond_3

    iget-wide p5, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->b:J

    cmp-long p7, p5, p1

    if-nez p7, :cond_3

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->b:J

    :cond_3
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->p(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :goto_1
    :try_start_0
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/b;->q(Lcom/qiniu/droid/shortvideo/s/b;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p2, :cond_4

    :try_start_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/b;->p(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p2

    :try_start_2
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    :cond_4
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Z)Z

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->r(Lcom/qiniu/droid/shortvideo/s/b;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string p2, "MultiVideoComposer"

    const-string p3, "cancel marked, stop video things now."

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->i(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->s(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/a;->b()V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$h;->c:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->l(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :cond_5
    return-void

    :catchall_0
    move-exception p2

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :goto_2
    throw p2

    :goto_3
    goto :goto_2
.end method
