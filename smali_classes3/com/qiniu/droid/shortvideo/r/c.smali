.class public Lcom/qiniu/droid/shortvideo/r/c;
.super Ljava/lang/Object;
.source "MultiMixAudioPlayer.java"


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a()Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    return-object v0
.end method

.method public a(I)V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v3

    mul-int/lit16 v4, p1, 0x3e8

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b(J)Z

    move-result v4

    if-eqz v4, :cond_1

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/qiniu/droid/shortvideo/r/a;->g()V

    :cond_0
    invoke-virtual {v2, v0}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->setNeedUpdatePosition(Z)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public a(J)V
    .locals 4

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    const-wide/16 v2, 0x3e8

    mul-long v2, v2, p1

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b(J)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/a;->e()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(JZ)V
    .locals 5

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b(J)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/r/a;->c()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/r/a;->d()V

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_3

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/r/a;->c()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/r/a;->e()V

    :cond_2
    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->f()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v1, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->a(J)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/r/a;->a(J)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->setNeedUpdatePosition(Z)V

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    return-object v0
.end method

.method public b(J)V
    .locals 4

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    const-wide/16 v2, 0x3e8

    mul-long v2, v2, p1

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b(J)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/a;->f()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public b(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->r:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "MultiMixAudioPlayer"

    const-string v1, "can not find the mix audio file!"

    invoke-virtual {p1, v0, v1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/r/a;->g()V

    :cond_1
    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->b()V

    return-void
.end method

.method public c()I
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public c(Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public d()V
    .locals 7

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v2

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->getStartTime()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/r/a;->a(J)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public e()V
    .locals 2

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/a;->d()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public f()V
    .locals 2

    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/r/c;->a:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/PLMixAudioFile;->c()Lcom/qiniu/droid/shortvideo/r/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/r/a;->g()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
