.class public Lcom/qiniu/droid/shortvideo/q/b;
.super Lcom/qiniu/droid/shortvideo/u/l;
.source "RawFrameExtractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/droid/shortvideo/q/b$b;,
        Lcom/qiniu/droid/shortvideo/q/b$a;,
        Lcom/qiniu/droid/shortvideo/q/b$e;,
        Lcom/qiniu/droid/shortvideo/q/b$d;,
        Lcom/qiniu/droid/shortvideo/q/b$c;
    }
.end annotation


# instance fields
.field private A:J

.field private B:J

.field private C:I

.field private D:Ljava/lang/String;

.field private E:Ljava/lang/String;

.field protected d:Landroid/media/MediaExtractor;

.field private e:Landroid/media/MediaFormat;

.field private f:Landroid/view/Surface;

.field protected g:Landroid/media/MediaCodec;

.field private h:[Ljava/nio/ByteBuffer;

.field private i:[Ljava/nio/ByteBuffer;

.field private j:Lcom/qiniu/droid/shortvideo/q/b$c;

.field private k:Lcom/qiniu/droid/shortvideo/q/b$e;

.field protected l:Lcom/qiniu/droid/shortvideo/q/b$a;

.field protected m:Lcom/qiniu/droid/shortvideo/q/b$d;

.field private n:Lcom/qiniu/droid/shortvideo/q/b$b;

.field private o:I

.field private p:J

.field private q:J

.field protected r:Z

.field private s:Z

.field private t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private u:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private v:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private w:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private x:I

.field private y:I

.field private z:J


# direct methods
.method public constructor <init>(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;)V
    .locals 2

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/u/l;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->z:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->A:J

    iput-wide v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->B:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->C:I

    const-string/jumbo v0, "unknown"

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->D:Ljava/lang/String;

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->E:Ljava/lang/String;

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->e:Landroid/media/MediaFormat;

    return-void
.end method

.method private j()V
    .locals 8

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->t:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->u:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->v:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->w:Ljava/util/List;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->g()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->p:J

    const-string/jumbo v6, "the gop frame num is : "

    cmp-long v7, v2, v4

    if-ltz v7, :cond_3

    iget-wide v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->q:J

    cmp-long v7, v2, v4

    if-gtz v7, :cond_3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->t:Ljava/util/List;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {v4}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v4

    const/4 v5, 0x1

    and-int/2addr v4, v5

    if-lez v4, :cond_2

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->u:Ljava/util/List;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->u:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v5, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->v:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    :cond_2
    add-int/2addr v1, v5

    :cond_3
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->advance()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->v:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->t:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->v:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->u:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-void
.end method

.method private k()V
    .locals 11

    const-string v0, "read size <= 0 need loop: "

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const-wide/16 v2, 0x2710

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v5

    const/4 v1, -0x1

    if-ne v5, v1, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dequeueInputBuffer INFO_TRY_AGAIN_LATER"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->h:[Ljava/nio/ByteBuffer;

    aget-object v2, v2, v5

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v7

    if-lez v7, :cond_1

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v8

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->r:Z

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x4

    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->f()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :cond_2
    :goto_0
    return-void
.end method

.method private l()Z
    .locals 6

    const-string v0, "decoder output format changed: "

    const-string/jumbo v1, "unexpected result from decoder.dequeueOutputBuffer: "

    :try_start_0
    new-instance v2, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v2}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const-wide/16 v4, 0x2710

    invoke-virtual {v3, v2, v4, v5}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dequeueOutputBuffer INFO_TRY_AGAIN_LATER"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v4, -0x3

    if-ne v3, v4, :cond_1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->i:[Ljava/nio/ByteBuffer;

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "processOutputFrame: INFO_OUTPUT_BUFFERS_CHANGED !"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 v4, -0x2

    if-ne v3, v4, :cond_2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->m:Lcom/qiniu/droid/shortvideo/q/b$d;

    if-eqz v0, :cond_5

    invoke-interface {v0, v1}, Lcom/qiniu/droid/shortvideo/q/b$d;->a(Landroid/media/MediaFormat;)V

    goto :goto_0

    :cond_2
    if-ltz v3, :cond_4

    iget v0, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "codec config frame ignore."

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v3, v2, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(ILandroid/media/MediaCodec$BufferInfo;Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_0
    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private m()V
    .locals 10

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v4

    const/4 v0, -0x1

    if-ne v4, v0, :cond_0

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dequeueInputBuffer INFO_TRY_AGAIN_LATER"

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iget v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->x:I

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->u:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    const/4 v9, 0x4

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    return-void

    :cond_1
    iget v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->y:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->u:Ljava/util/List;

    iget v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->x:I

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    const/4 v3, 0x2

    invoke-virtual {v0, v5, v6, v3}, Landroid/media/MediaExtractor;->seekTo(JI)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->w:Ljava/util/List;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->v:Ljava/util/List;

    iget v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->x:I

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->w:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->h:[Ljava/nio/ByteBuffer;

    aget-object v3, v3, v4

    invoke-virtual {v0, v3, v2}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v6

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->t:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    iget v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->y:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->y:I

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->v:Ljava/util/List;

    iget v4, p0, Lcom/qiniu/droid/shortvideo/q/b;->x:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge v0, v3, :cond_4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    invoke-virtual {v0}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_2

    :cond_4
    iput v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->y:I

    iget v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->x:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->x:I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private n()V
    .locals 1

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->g()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    instance-of v0, p0, Lcom/qiniu/droid/shortvideo/q/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected a(ILandroid/media/MediaCodec$BufferInfo;Ljava/nio/ByteBuffer;)V
    .locals 12

    iget v0, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-wide v6, p2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const-wide/16 v3, -0x1

    if-eqz v0, :cond_2

    iget-boolean v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->r:Z

    if-nez v5, :cond_2

    iget v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->o:I

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->l:Lcom/qiniu/droid/shortvideo/q/b$a;

    if-eqz v5, :cond_1

    const/16 v8, 0x14

    invoke-interface {v5, v8}, Lcom/qiniu/droid/shortvideo/q/b$a;->a(I)V

    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v8

    const-string v9, "decode error : reach eos, but no frame has been decoded !"

    invoke-virtual {v5, v8, v9}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "reach eos, total decoded frame: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/qiniu/droid/shortvideo/q/b;->o:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_2
    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "decoded frame "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/qiniu/droid/shortvideo/q/b;->o:I

    add-int/2addr v10, v2

    iput v10, p0, Lcom/qiniu/droid/shortvideo/q/b;->o:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " key frame:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v10, v2

    if-eqz v10, :cond_3

    const/4 v10, 0x1

    goto :goto_1

    :cond_3
    const/4 v10, 0x0

    :goto_1
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " eos:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v10, v10, 0x4

    if-eqz v10, :cond_4

    const/4 v10, 0x1

    goto :goto_2

    :cond_4
    const/4 v10, 0x0

    :goto_2
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " config:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v10, v10, 0x2

    if-eqz v10, :cond_5

    const/4 v10, 0x1

    goto :goto_3

    :cond_5
    const/4 v10, 0x0

    :goto_3
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " sync:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v10, v2

    if-eqz v10, :cond_6

    const/4 v10, 0x1

    goto :goto_4

    :cond_6
    const/4 v10, 0x0

    :goto_4
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " time:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " size:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v8, p0, Lcom/qiniu/droid/shortvideo/q/b;->p:J

    cmp-long v5, v6, v8

    if-gez v5, :cond_7

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object p3

    const-string v0, "frame is before the range, ignore."

    invoke-virtual {p2, p3, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {p2, p1, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return-void

    :cond_7
    iget-wide v8, p0, Lcom/qiniu/droid/shortvideo/q/b;->q:J

    cmp-long v5, v6, v8

    if-lez v5, :cond_8

    cmp-long v5, v8, v3

    if-nez v5, :cond_9

    :cond_8
    if-nez v0, :cond_9

    const/4 v5, 0x1

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    :goto_5
    if-nez v5, :cond_c

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->r:Z

    if-eqz v0, :cond_a

    const-string v0, "frame is after the range, but loop is on, so don\'t callback."

    goto :goto_6

    :cond_a
    const-string v0, "frame is after the range, make eos."

    :goto_6
    sget-object v5, Lcom/qiniu/droid/shortvideo/u/e;->l:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->r:Z

    if-eqz v0, :cond_b

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/q/b;->n()V

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {p2, p1, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    return-void

    :cond_b
    const/4 v0, 0x1

    :cond_c
    :goto_7
    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->f:Landroid/view/Surface;

    if-eqz v5, :cond_d

    if-nez v0, :cond_d

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v5, p1, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    :cond_d
    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->j:Lcom/qiniu/droid/shortvideo/q/b$c;

    if-eqz v5, :cond_14

    if-nez p3, :cond_e

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->i:[Ljava/nio/ByteBuffer;

    if-eqz v5, :cond_e

    array-length v8, v5

    if-ge p1, v8, :cond_e

    aget-object p3, v5, p1

    :cond_e
    iget-boolean v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->s:Z

    if-eqz v5, :cond_10

    if-nez v0, :cond_f

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->w:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_f

    iget-object v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->w:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_8

    :cond_f
    const/4 v5, 0x0

    :goto_8
    iget-object v8, p0, Lcom/qiniu/droid/shortvideo/q/b;->k:Lcom/qiniu/droid/shortvideo/q/b$e;

    invoke-interface {v8, v5}, Lcom/qiniu/droid/shortvideo/q/b$e;->a(I)V

    :cond_10
    iget-wide v8, p0, Lcom/qiniu/droid/shortvideo/q/b;->A:J

    cmp-long v5, v8, v3

    if-nez v5, :cond_11

    iput-wide v6, p0, Lcom/qiniu/droid/shortvideo/q/b;->A:J

    goto :goto_9

    :cond_11
    cmp-long v5, v6, v8

    if-nez v5, :cond_12

    iget-wide v10, p0, Lcom/qiniu/droid/shortvideo/q/b;->z:J

    sub-long/2addr v10, v8

    iput-wide v10, p0, Lcom/qiniu/droid/shortvideo/q/b;->B:J

    iget v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->C:I

    add-int/2addr v5, v2

    iput v5, p0, Lcom/qiniu/droid/shortvideo/q/b;->C:I

    :cond_12
    :goto_9
    iget-wide v8, p0, Lcom/qiniu/droid/shortvideo/q/b;->B:J

    cmp-long v2, v8, v3

    if-nez v2, :cond_13

    iput-wide v6, p0, Lcom/qiniu/droid/shortvideo/q/b;->z:J

    :cond_13
    iget v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->C:I

    int-to-long v2, v2

    mul-long v8, v8, v2

    iget-wide v2, p0, Lcom/qiniu/droid/shortvideo/q/b;->A:J

    sub-long v2, v6, v2

    add-long/2addr v8, v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->j:Lcom/qiniu/droid/shortvideo/q/b$c;

    iget v5, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    move-object v4, p3

    move v10, v0

    invoke-interface/range {v3 .. v10}, Lcom/qiniu/droid/shortvideo/q/b$c;->a(Ljava/nio/ByteBuffer;IJJZ)V

    if-eqz p3, :cond_14

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :cond_14
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->f:Landroid/view/Surface;

    if-nez p2, :cond_15

    if-nez v0, :cond_15

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {p2, p1, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    :cond_15
    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->e()Z

    :cond_16
    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/q/b$a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->l:Lcom/qiniu/droid/shortvideo/q/b$a;

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/q/b$b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->n:Lcom/qiniu/droid/shortvideo/q/b$b;

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/q/b$c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->j:Lcom/qiniu/droid/shortvideo/q/b$c;

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/q/b$d;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->m:Lcom/qiniu/droid/shortvideo/q/b$d;

    return-void
.end method

.method public a(Lcom/qiniu/droid/shortvideo/q/b$e;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->k:Lcom/qiniu/droid/shortvideo/q/b$e;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->D:Ljava/lang/String;

    return-void
.end method

.method public a(J)Z
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->p:J

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->q:J

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/u/l;->d()Z

    move-result p1

    return p1
.end method

.method public a(JJ)Z
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->p:J

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/q/b;->q:J

    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/u/l;->d()Z

    move-result p1

    return p1
.end method

.method public a(JJZ)Z
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->p:J

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/q/b;->q:J

    iput-boolean p5, p0, Lcom/qiniu/droid/shortvideo/q/b;->s:Z

    if-eqz p5, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/q/b;->j()V

    :cond_0
    invoke-super {p0}, Lcom/qiniu/droid/shortvideo/u/l;->d()Z

    move-result p1

    return p1
.end method

.method protected a(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)Z
    .locals 9

    const-string v0, "not support multiple media codec!"

    const-string v1, "configure decoder failed! "

    const-string/jumbo v2, "startDecoder failed: error message: "

    sget-object v3, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "startDecoder +"

    invoke-virtual {v3, v4, v5}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->e:Landroid/media/MediaFormat;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "startDecoder failed: NULL format"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_0
    const-string v5, "mime"

    invoke-virtual {v3, v5}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->E:Ljava/lang/String;

    const/4 v5, 0x1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x11

    :try_start_0
    invoke-static {v3}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v3

    iput-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    if-eqz v6, :cond_2

    invoke-virtual {v3, p1, p2}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :cond_2
    :try_start_1
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->e:Landroid/media/MediaFormat;

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->f:Landroid/view/Surface;

    const/4 v8, 0x0

    invoke-virtual {p1, p2, v3, v8, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->start()V

    if-nez v6, :cond_3

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->h:[Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->f:Landroid/view/Surface;

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->i:[Ljava/nio/ByteBuffer;

    :cond_3
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "startDecoder success !"

    invoke-virtual {p1, p2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v5

    :catch_0
    move-exception p1

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p2

    const-string v2, "0xfffffc03"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v1, p1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x10

    goto :goto_1

    :cond_4
    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x11

    :goto_1
    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/q/b;->l:Lcom/qiniu/droid/shortvideo/q/b$a;

    if-eqz p2, :cond_5

    invoke-interface {p2, p1}, Lcom/qiniu/droid/shortvideo/q/b$a;->a(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_5
    return v4

    :catch_1
    move-exception p1

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startDecoder failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->l:Lcom/qiniu/droid/shortvideo/q/b$a;

    if-eqz p1, :cond_6

    invoke-interface {p1, v7}, Lcom/qiniu/droid/shortvideo/q/b$a;->a(I)V

    :cond_6
    return v4
.end method

.method public b(Landroid/view/Surface;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->f:Landroid/view/Surface;

    return-void
.end method

.method protected c()Ljava/lang/String;
    .locals 1

    const-string v0, "RawFrameExtractor"

    return-object v0
.end method

.method public d(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/droid/shortvideo/q/b;->r:Z

    return-void
.end method

.method public d()Z
    .locals 4

    const-wide/16 v0, 0x0

    const-wide/16 v2, -0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/q/b;->a(JJ)Z

    move-result v0

    return v0
.end method

.method protected f()Z
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->E:Ljava/lang/String;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method protected g()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->p:J

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/MediaExtractor;->seekTo(JI)V

    return-void
.end method

.method protected h()Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/qiniu/droid/shortvideo/q/b;->a(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)Z

    move-result v0

    return v0
.end method

.method protected i()V
    .locals 6

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "stopDecoder + "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->D:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->g:Landroid/media/MediaCodec;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "stop decoder failed : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    iput-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->d:Landroid/media/MediaExtractor;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "release extractor failed : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/q/b;->n:Lcom/qiniu/droid/shortvideo/q/b$b;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/qiniu/droid/shortvideo/q/b$b;->a()V

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->v:Lcom/qiniu/droid/shortvideo/u/e;

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "stopDecoder - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/q/b;->D:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 2

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->g()V

    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->h()Z

    move-result v0

    :goto_0
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/u/l;->a()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/qiniu/droid/shortvideo/q/b;->s:Z

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/q/b;->m()V

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/q/b;->k()V

    :goto_1
    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/q/b;->l()Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/qiniu/droid/shortvideo/q/b;->i()V

    return-void
.end method
