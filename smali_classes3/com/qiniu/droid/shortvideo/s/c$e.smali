.class Lcom/qiniu/droid/shortvideo/s/c$e;
.super Ljava/lang/Object;
.source "MultiVideoMixer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/s/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field private volatile a:J

.field private b:J

.field private c:Ljava/lang/String;

.field final synthetic d:Lcom/qiniu/droid/shortvideo/s/c;


# direct methods
.method public constructor <init>(Lcom/qiniu/droid/shortvideo/s/c;Ljava/lang/String;J)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->c:Ljava/lang/String;

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->b:J

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 2

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    sget-object p2, Lcom/qiniu/droid/shortvideo/s/c;->D:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "video decode frame, elapseTimestampUs : "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p5, p6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p4, " curMixDurationUs : "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p4}, Lcom/qiniu/droid/shortvideo/s/c;->h(Lcom/qiniu/droid/shortvideo/s/c;)J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p4, " path : "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->c:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->i(Lcom/qiniu/droid/shortvideo/s/c;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    if-eqz p7, :cond_0

    const-wide p1, 0x7fffffffffffffffL

    goto :goto_0

    :cond_0
    iget-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->b:J

    const-wide/16 p3, 0x3e8

    mul-long p1, p1, p3

    add-long/2addr p1, p5

    :goto_0
    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->a:J

    :goto_1
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/c$e;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->j(Lcom/qiniu/droid/shortvideo/s/c;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    :goto_2
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/s/c$e;->b()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->j(Lcom/qiniu/droid/shortvideo/s/c;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    return-void
.end method

.method public a()Z
    .locals 6

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->h(Lcom/qiniu/droid/shortvideo/s/c;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->b:J

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public b()Z
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->d:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->h(Lcom/qiniu/droid/shortvideo/s/c;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/s/c$e;->a:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
