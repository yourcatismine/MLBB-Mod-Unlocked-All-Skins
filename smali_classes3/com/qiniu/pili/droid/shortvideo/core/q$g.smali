.class Lcom/qiniu/pili/droid/shortvideo/core/q$g;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private a:J

.field private b:J

.field final synthetic c:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video encode format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->f(Lcom/qiniu/pili/droid/shortvideo/core/q;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->I(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 13

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v5

    cmp-long v3, v1, v5

    if-ltz v3, :cond_2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->t(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v5

    cmp-long v3, v1, v5

    if-gtz v3, :cond_2

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->i(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v5

    cmp-long v3, v1, v5

    if-ltz v3, :cond_2

    :goto_0
    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "cache video timestamp: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v3, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->advance()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :cond_4
    move-object v12, v0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v0

    const-string/jumbo v1, "rotation-degrees"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v0

    const-string/jumbo v1, "rotation"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v1, Lcom/qiniu/droid/shortvideo/o/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v2

    const-string/jumbo v3, "width"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v7

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "height"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v10

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v11

    move-object v5, v1

    move-object v6, p1

    move v9, v4

    invoke-direct/range {v5 .. v12}, Lcom/qiniu/droid/shortvideo/o/a;-><init>(Landroid/view/Surface;IIIIILjava/util/List;)V

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/droid/shortvideo/o/a;)Lcom/qiniu/droid/shortvideo/o/a;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->u(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->p(Lcom/qiniu/pili/droid/shortvideo/core/q;)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/o/a;->a(D)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->v(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(Z)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->w(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->d(I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->x(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result p1

    if-lez p1, :cond_7

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->s0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->c(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->x(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v0

    if-le p1, v0, :cond_7

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->x(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->b(I)V

    :cond_7
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->y(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result p1

    if-lez p1, :cond_8

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->z(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result p1

    if-lez p1, :cond_8

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->B(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->C(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->y(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/q;->z(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/o/a;->a(IIII)V

    :cond_8
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->D(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->D(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->E(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->F(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a$b;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/qiniu/droid/shortvideo/o/a;->a(IILcom/qiniu/droid/shortvideo/o/a$b;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->G(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->H(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I

    move-result v0

    goto :goto_3

    :cond_9
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->H(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v0

    :goto_3
    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(I)V

    goto :goto_4

    :cond_a
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->F(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a$b;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/droid/shortvideo/o/a;->a(Lcom/qiniu/droid/shortvideo/o/a$b;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->s0(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/u/g;->e(Ljava/lang/Object;)I

    move-result p1

    sub-int/2addr p1, v4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->G(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1, p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;I)I

    move-result p1

    :cond_b
    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/o/a;->a(I)V

    :goto_4
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/o/a;->a()V

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 8

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "encoded video frame count: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->K(Lcom/qiniu/pili/droid/shortvideo/core/q;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " info.presentationTimeUs "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->L(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->M(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->M(Lcom/qiniu/pili/droid/shortvideo/core/q;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;

    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->isIncludeTimeUs(J)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLSpeedTimeRange;->getSpeed()D

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    :goto_0
    iget-wide v2, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->a:J

    iget-wide v6, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->b:J

    sub-long v6, v2, v6

    long-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v6, v0

    double-to-long v0, v6

    add-long/2addr v4, v0

    iput-wide v4, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->a:J

    iput-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->b:J

    :cond_2
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->L(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->q(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->k(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/q/b;

    move-result-object p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->e(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->A(Lcom/qiniu/pili/droid/shortvideo/core/q;)Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_4

    iget-wide p1, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    long-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->N(Lcom/qiniu/pili/droid/shortvideo/core/q;)J

    move-result-wide v0

    long-to-float p2, v0

    div-float/2addr p1, p2

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/q;->O(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    iget-wide v0, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;J)J

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->P(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public a(Z)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->r(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/droid/shortvideo/o/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/o/a;->b()V

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaExtractor;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->release()V

    const-string v0, "ShortVideoTranscoderCore"

    if-eqz p1, :cond_1

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "video encoder exceptional stopped !"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/16 v0, 0x13

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;IZ)V

    return-void

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string/jumbo v1, "video encode stopped"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->s(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    return-void
.end method

.method public b(Z)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "video encode started result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShortVideoTranscoderCore"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getBitrateMode()Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->CONSTANT_QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object p1

    const-string v0, "profile"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    const/16 v1, 0x8

    if-ne p1, v1, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "no support CONSTANT_QUALITY_PRIORITY , change it to QUALITY_PRIORITY and restart again!"

    invoke-virtual {p1, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object p1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b(Lcom/qiniu/pili/droid/shortvideo/core/q;)Landroid/media/MediaFormat;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/g;->a(I)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setProfileMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$ProfileMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object p1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->setEncodingBitrateMode(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/e;-><init>(Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;)V

    invoke-static {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;Lcom/qiniu/pili/droid/shortvideo/encode/e;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->o(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/a$a;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/encode/e;->a(Lcom/qiniu/pili/droid/shortvideo/encode/a$a;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/q;->p(Lcom/qiniu/pili/droid/shortvideo/core/q;)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(D)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->n(Lcom/qiniu/pili/droid/shortvideo/core/q;)Lcom/qiniu/pili/droid/shortvideo/encode/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->d()Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$g;->c:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v0, 0x6

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;IZ)V

    :cond_1
    :goto_0
    return-void
.end method
