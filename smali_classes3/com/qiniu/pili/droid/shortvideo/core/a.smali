.class public Lcom/qiniu/pili/droid/shortvideo/core/a;
.super Ljava/lang/Object;
.source "AudioSpeedAdjustor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qiniu/pili/droid/shortvideo/core/a$a;
    }
.end annotation


# instance fields
.field private a:Ljava/nio/ByteBuffer;

.field private b:J

.field private c:I

.field private d:D

.field private e:Lcom/qiniu/pili/droid/shortvideo/core/a$a;

.field public f:J

.field private g:J

.field private h:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->c:I

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    return-void
.end method


# virtual methods
.method public a()D
    .locals 2

    iget-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    return-wide v0
.end method

.method public a(D)V
    .locals 0

    iput-wide p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    return-void
.end method

.method public a(Lcom/qiniu/pili/droid/shortvideo/core/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->e:Lcom/qiniu/pili/droid/shortvideo/core/a$a;

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;IJ)V
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->h:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/a;->c(Ljava/nio/ByteBuffer;IJ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/a;->b(Ljava/nio/ByteBuffer;IJ)V

    :goto_0
    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->h:Z

    return-void
.end method

.method public b()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/a;->c:I

    return-void
.end method

.method public b(Ljava/nio/ByteBuffer;IJ)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v3, p3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v9, v5, v7

    if-ltz v9, :cond_0

    iget v7, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->c:I

    add-int/lit8 v8, v7, 0x1

    iput v8, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->c:I

    int-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v7, v5

    const-wide/16 v9, 0x0

    cmpl-double v11, v7, v9

    if-nez v11, :cond_4

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->e:Lcom/qiniu/pili/droid/shortvideo/core/a$a;

    if-eqz v7, :cond_4

    long-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v5

    double-to-long v3, v3

    invoke-interface {v7, v1, v2, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/a$a;->a(Ljava/nio/ByteBuffer;IJ)V

    goto/16 :goto_2

    :cond_0
    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    :cond_1
    iget-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    const-wide/16 v9, 0x0

    cmp-long v2, v5, v9

    if-lez v2, :cond_3

    cmp-long v2, v3, v5

    if-lez v2, :cond_3

    iget-wide v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    div-double/2addr v7, v9

    double-to-int v2, v7

    sub-long v5, v3, v5

    int-to-long v7, v2

    div-long/2addr v5, v7

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v7, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->limit()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v2, :cond_3

    iget-object v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->e:Lcom/qiniu/pili/droid/shortvideo/core/a$a;

    if-eqz v10, :cond_2

    iget-object v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v12

    iget-wide v13, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    move/from16 p2, v2

    int-to-long v1, v9

    mul-long v1, v1, v5

    add-long/2addr v13, v1

    long-to-double v1, v13

    iget-wide v13, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v13

    double-to-long v1, v1

    invoke-interface {v10, v11, v12, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/a$a;->a(Ljava/nio/ByteBuffer;IJ)V

    goto :goto_1

    :cond_2
    move/from16 p2, v2

    :goto_1
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p2

    goto :goto_0

    :cond_3
    iput-wide v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    :cond_4
    :goto_2
    return-void
.end method

.method public c(Ljava/nio/ByteBuffer;IJ)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-wide/from16 v3, p3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    const-wide/16 v7, 0x0

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpl-double v11, v5, v9

    if-ltz v11, :cond_1

    iget-wide v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->g:J

    sub-long v9, v3, v9

    iget v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->c:I

    add-int/lit8 v12, v11, 0x1

    iput v12, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->c:I

    int-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v11, v5

    const-wide/16 v13, 0x0

    cmpl-double v15, v11, v13

    if-nez v15, :cond_6

    iget-object v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->e:Lcom/qiniu/pili/droid/shortvideo/core/a$a;

    if-eqz v11, :cond_6

    iget-wide v12, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->f:J

    cmp-long v14, v12, v7

    if-nez v14, :cond_0

    long-to-double v7, v9

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v5

    double-to-long v5, v7

    goto :goto_0

    :cond_0
    add-long v5, v12, v9

    :goto_0
    invoke-interface {v11, v1, v2, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/core/a$a;->a(Ljava/nio/ByteBuffer;IJ)V

    iput-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->f:J

    goto :goto_3

    :cond_1
    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    if-nez v2, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    :cond_2
    iget-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    cmp-long v2, v5, v7

    if-lez v2, :cond_5

    cmp-long v2, v3, v5

    if-lez v2, :cond_5

    iget-wide v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->d:D

    div-double/2addr v9, v5

    double-to-int v2, v9

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v5, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    const/4 v6, 0x0

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v2, :cond_5

    iget-object v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->e:Lcom/qiniu/pili/droid/shortvideo/core/a$a;

    if-eqz v10, :cond_4

    iget-wide v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    sub-long v13, v3, v11

    move-wide/from16 v16, v11

    iget-wide v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->f:J

    cmp-long v15, v11, v7

    if-nez v15, :cond_3

    move-wide/from16 v11, v16

    goto :goto_2

    :cond_3
    add-long/2addr v11, v13

    :goto_2
    iget-object v13, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v14

    invoke-interface {v10, v13, v14, v11, v12}, Lcom/qiniu/pili/droid/shortvideo/core/a$a;->a(Ljava/nio/ByteBuffer;IJ)V

    iput-wide v11, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->f:J

    :cond_4
    iget-object v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v10, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v10, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_5
    iput-wide v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->b:J

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    :cond_6
    :goto_3
    iput-wide v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/a;->g:J

    return-void
.end method
