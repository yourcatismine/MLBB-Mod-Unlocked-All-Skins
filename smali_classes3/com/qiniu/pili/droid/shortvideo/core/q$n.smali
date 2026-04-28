.class Lcom/qiniu/pili/droid/shortvideo/core/q$n;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "n"
.end annotation


# instance fields
.field private a:I

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/core/q$c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q$n;-><init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 2

    iget p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->a:I

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object p3

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object p3

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->f(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object p3

    :goto_0
    iget-object p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p4, p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->h(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)I

    move-result p3

    iput p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->a:I

    :cond_1
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->a:I

    invoke-static {p3, p1, p2, p4}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/nio/ByteBuffer;II)I

    move-result p2

    sget-object p3, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "audio frame size: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ts: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " eof: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "ShortVideoTranscoderCore"

    invoke-virtual {p3, v0, p4}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p7, :cond_4

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p3

    if-nez p3, :cond_4

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p3

    if-eqz p3, :cond_2

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->N(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide p3

    cmp-long v1, p5, p3

    if-ltz v1, :cond_2

    goto :goto_1

    :cond_2
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->M(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/util/ArrayList;

    move-result-object p3

    if-eqz p3, :cond_3

    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3, p5, p6}, Lcom/qiniu/pili/droid/shortvideo/core/q;->c(Lcom/qiniu/pili/droid/shortvideo/core/q;J)V

    :cond_3
    iget-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->R(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    move-result-object p3

    invoke-virtual {p3, p1, p2, p5, p6}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Ljava/nio/ByteBuffer;IJ)V

    goto :goto_3

    :cond_4
    :goto_1
    if-eqz p7, :cond_5

    const-string p1, "eof"

    goto :goto_2

    :cond_5
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->l0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "cancel"

    goto :goto_2

    :cond_6
    const-string p1, "music exceed video duration"

    :goto_2
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "received "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", mark audio encoder to stop."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :cond_7
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :cond_8
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$n;->b:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->g(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_3
    return-void
.end method
