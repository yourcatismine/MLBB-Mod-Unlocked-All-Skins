.class Lcom/qiniu/pili/droid/shortvideo/core/r$a;
.super Ljava/lang/Object;
.source "ShortVideoTrimmerCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/r;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

.field private b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

.field private c:J

.field private d:J

.field final synthetic e:Lcom/qiniu/pili/droid/shortvideo/core/r;


# direct methods
.method public constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/r;Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

    iput-object p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    iput-wide p4, p0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->c:J

    iput-wide p6, p0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->d:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->i()I

    move-result v1

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->c()I

    move-result v2

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x1

    if-ltz v1, :cond_0

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    iget-wide v6, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->c:J

    div-long/2addr v6, v3

    invoke-virtual {v2, v1, v6, v7, v5}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a(IJI)I

    goto :goto_0

    :cond_0
    if-ltz v2, :cond_1

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    iget-wide v6, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->c:J

    div-long/2addr v6, v3

    invoke-virtual {v1, v2, v6, v7, v5}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a(IJI)I

    :cond_1
    :goto_0
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->l()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    cmp-long v8, v1, v3

    if-eqz v8, :cond_7

    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/r;->a(Lcom/qiniu/pili/droid/shortvideo/core/r;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->o:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "ShortVideoTrimmerCore"

    const-string/jumbo v3, "trim video canceled"

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a()I

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->c()Z

    new-instance v1, Ljava/io/File;

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/r;->b(Lcom/qiniu/pili/droid/shortvideo/core/r;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    invoke-interface {v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoCanceled()V

    :cond_2
    return-void

    :cond_3
    iget-object v3, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v3, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->f(J)I

    move-result v3

    iget-object v4, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v4, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->b(J)[B

    move-result-object v4

    iget-object v8, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v8, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->c(J)I

    move-result v8

    iget-object v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v9, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->g(J)I

    move-result v9

    if-ne v9, v5, :cond_4

    const/4 v12, 0x1

    goto :goto_1

    :cond_4
    const/4 v12, 0x0

    :goto_1
    iget-object v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v9, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->e(J)J

    move-result-wide v13

    iget-object v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v9, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a(J)J

    move-result-wide v15

    iget-object v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v9, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->d(J)J

    move-result-wide v1

    long-to-int v2, v1

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1, v3, v13, v14}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a(IJ)J

    move-result-wide v20

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->k()I

    move-result v1

    iget-object v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v9}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->j()I

    move-result v9

    iget-object v10, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v10}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->c()I

    move-result v10

    if-ne v3, v10, :cond_5

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->e()I

    move-result v1

    iget-object v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v9}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->d()I

    move-result v9

    :cond_5
    move/from16 v18, v1

    move/from16 v19, v9

    iget-wide v9, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->d:J

    cmp-long v1, v20, v9

    if-ltz v1, :cond_6

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->i()I

    move-result v1

    if-ne v3, v1, :cond_6

    goto :goto_2

    :cond_6
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v8, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v11

    move v9, v3

    move/from16 v17, v2

    invoke-virtual/range {v8 .. v19}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->a(ILjava/nio/ByteBuffer;IZJJIII)V

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->i()I

    move-result v1

    if-ne v3, v1, :cond_1

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    iget-wide v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->c:J

    sub-long v7, v20, v2

    long-to-float v4, v7

    mul-float v4, v4, v6

    iget-wide v6, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->d:J

    sub-long/2addr v6, v2

    long-to-float v2, v6

    div-float/2addr v4, v2

    invoke-interface {v1, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    goto/16 :goto_0

    :cond_7
    :goto_2
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    invoke-interface {v1, v6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    :cond_8
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->b:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Demuxer;->a()I

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->a:Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/FFMP4Muxer;->c()Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    iget-object v2, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/r;->b(Lcom/qiniu/pili/droid/shortvideo/core/r;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/qiniu/pili/droid/shortvideo/core/r$a;->e:Lcom/qiniu/pili/droid/shortvideo/core/r;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/r;->c(Lcom/qiniu/pili/droid/shortvideo/core/r;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v1

    invoke-interface {v1, v7}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(I)V

    :cond_a
    :goto_3
    return-void
.end method
