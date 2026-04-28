.class Lcom/qiniu/droid/shortvideo/s/b$b;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/b;->b(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/u/f;

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/droid/shortvideo/u/f;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->a:Lcom/qiniu/droid/shortvideo/u/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->w(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->a:Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->e()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    const-wide/16 v3, 0x0

    :goto_0
    cmp-long v5, v3, v1

    if-gez v5, :cond_0

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v5}, Lcom/qiniu/droid/shortvideo/s/b;->y(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v5

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    iget-object v7, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v7}, Lcom/qiniu/droid/shortvideo/s/b;->x(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v7

    add-long/2addr v7, v3

    invoke-virtual {v5, v0, v6, v7, v8}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v5}, Lcom/qiniu/droid/shortvideo/s/b;->z(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->x(Lcom/qiniu/droid/shortvideo/s/b;)J

    move-result-wide v1

    add-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/b;->c(Lcom/qiniu/droid/shortvideo/s/b;J)J

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->A(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->A(Lcom/qiniu/droid/shortvideo/s/b;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$b;->b:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->y(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    :goto_1
    return-void
.end method
