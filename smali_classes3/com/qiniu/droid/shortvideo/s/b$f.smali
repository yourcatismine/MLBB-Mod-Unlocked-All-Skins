.class Lcom/qiniu/droid/shortvideo/s/b$f;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/o/a$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->k(Lcom/qiniu/droid/shortvideo/s/b;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Landroid/view/Surface;)V
    .locals 6

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->i(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    new-instance v0, Lcom/qiniu/droid/shortvideo/s/b$h;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/b$h;-><init>(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/droid/shortvideo/s/b$a;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Lcom/qiniu/droid/shortvideo/q/b$c;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->i(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/qiniu/droid/shortvideo/q/b;->b(Landroid/view/Surface;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->j(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/util/LinkedList;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->j(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/b;->i(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p2

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getStartTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoRange;->getEndTime()J

    move-result-wide v4

    mul-long v4, v4, v2

    invoke-virtual {p2, v0, v1, v4, v5}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJ)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->i(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/q/b;->d()Z

    :goto_0
    return-void
.end method

.method public onDrawFrame(IIIJ[F)I
    .locals 0

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/b;->k(Lcom/qiniu/droid/shortvideo/s/b;)V

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p6, "offscreen surface onDrawFrame: "

    invoke-direct {p3, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p6, "MultiVideoComposer"

    invoke-virtual {p2, p6, p3}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$f;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/s/b;->l(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p2

    invoke-virtual {p2, p4, p5}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(J)Z

    return p1
.end method

.method public onSurfaceChanged(II)V
    .locals 0

    return-void
.end method

.method public onSurfaceDestroy()V
    .locals 0

    return-void
.end method
