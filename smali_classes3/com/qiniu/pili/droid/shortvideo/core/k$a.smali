.class Lcom/qiniu/pili/droid/shortvideo/core/k$a;
.super Ljava/lang/Object;
.source "ShortVideoComposerCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/lang/String;JJIIIIZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:J

.field final synthetic c:J

.field final synthetic d:I

.field final synthetic e:I

.field final synthetic f:J

.field final synthetic g:Z

.field final synthetic h:Ljava/lang/String;

.field final synthetic i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

.field final synthetic j:Lcom/qiniu/pili/droid/shortvideo/core/k;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/k;IJJIIJZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->j:Lcom/qiniu/pili/droid/shortvideo/core/k;

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->a:I

    iput-wide p3, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->b:J

    iput-wide p5, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->c:J

    iput p7, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->d:I

    iput p8, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->e:I

    iput-wide p9, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->f:J

    iput-boolean p11, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->g:Z

    iput-object p12, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->h:Ljava/lang/String;

    iput-object p13, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->a:I

    const-string v3, "ShortVideoComposerCore"

    if-ge v0, v2, :cond_2

    iget-wide v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->b:J

    int-to-long v6, v0

    iget-wide v8, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->c:J

    mul-long v6, v6, v8

    add-long/2addr v4, v6

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->j:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/k;)Lcom/qiniu/droid/shortvideo/u/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/droid/shortvideo/u/f;->e()J

    move-result-wide v6

    cmp-long v2, v4, v6

    if-gez v2, :cond_1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->j:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/k;)Lcom/qiniu/droid/shortvideo/u/f;

    move-result-object v8

    iget v12, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->d:I

    iget v13, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->e:I

    const/4 v11, 0x0

    move-wide v9, v4

    invoke-virtual/range {v8 .. v13}, Lcom/qiniu/droid/shortvideo/u/f;->a(JZII)Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;

    move-result-object v2

    if-eqz v2, :cond_0

    sget-object v6, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "adding picture timestamp:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", width:"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->d:I

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", height:"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->e:I

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoFrame;->toBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    sget-object v2, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "cannot find picture at timestamp:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "targetTimestampMs "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " has exceeded video end, exit."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v2, "composing bitmaps to gif..."

    invoke-virtual {v0, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->j:Lcom/qiniu/pili/droid/shortvideo/core/k;

    iget-wide v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->f:J

    long-to-int v2, v2

    iget-boolean v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->g:Z

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->h:Ljava/lang/String;

    iget-object v5, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->i:Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    invoke-virtual/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Ljava/util/List;IZLjava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$a;->j:Lcom/qiniu/pili/droid/shortvideo/core/k;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k;->a(Lcom/qiniu/pili/droid/shortvideo/core/k;)Lcom/qiniu/droid/shortvideo/u/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/u/f;->p()V

    return-void
.end method
