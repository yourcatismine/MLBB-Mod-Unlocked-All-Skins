.class Lcom/qiniu/droid/shortvideo/d/c$b;
.super Ljava/lang/Thread;
.source "ImageComposerSaver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/d/c;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/d/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/d/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    new-instance v0, Lcom/qiniu/droid/shortvideo/j/b;

    invoke-direct {v0}, Lcom/qiniu/droid/shortvideo/j/b;-><init>()V

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/d/c;->e(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/j/e;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/j/e;->c()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/b;->a(Ljava/lang/Object;Z)Z

    :goto_0
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/d/c;->c(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/d/c$d;

    move-result-object v1

    sget-object v2, Lcom/qiniu/droid/shortvideo/d/c$d;->b:Lcom/qiniu/droid/shortvideo/d/c$d;

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/d/c;->e(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/j/e;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/d/c;->f(Lcom/qiniu/droid/shortvideo/d/c;)D

    move-result-wide v2

    double-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/j/e;->a(J)I

    move-result v1

    if-lez v1, :cond_1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/d/c;->b(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/d/c;->b(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/d/c;->f(Lcom/qiniu/droid/shortvideo/d/c;)D

    move-result-wide v3

    double-to-float v3, v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/d/c;->e(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/j/e;

    move-result-object v4

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/j/e;->a()J

    move-result-wide v4

    long-to-float v4, v4

    div-float/2addr v3, v4

    invoke-interface {v2, v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    :cond_0
    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/d/c;->g(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/d/c;->g(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v3

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/j/b;->a(III)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/d/c;->g(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v2

    invoke-virtual {v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingWidth()I

    move-result v2

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/d/c;->g(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;

    move-result-object v3

    invoke-virtual {v3}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;->getVideoEncodingHeight()I

    move-result v3

    mul-int v2, v2, v3

    div-int/lit8 v2, v2, 0x2

    mul-int/lit8 v2, v2, 0x3

    iget-object v3, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v3}, Lcom/qiniu/droid/shortvideo/d/c;->h(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    move-result-object v3

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/d/c;->f(Lcom/qiniu/droid/shortvideo/d/c;)D

    move-result-wide v4

    double-to-long v4, v4

    const-wide/32 v6, 0xf4240

    mul-long v4, v4, v6

    invoke-virtual {v3, v1, v2, v4, v5}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->a(Ljava/nio/ByteBuffer;IJ)Z

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/d/c;->f(Lcom/qiniu/droid/shortvideo/d/c;)D

    move-result-wide v2

    iget-object v4, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v4}, Lcom/qiniu/droid/shortvideo/d/c;->e(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/droid/shortvideo/j/e;

    move-result-object v4

    invoke-virtual {v4}, Lcom/qiniu/droid/shortvideo/j/e;->b()I

    move-result v4

    int-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v6, v4

    add-double/2addr v2, v6

    invoke-static {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/d/c;D)D

    goto/16 :goto_0

    :cond_1
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/d/c;->h(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/encode/SWVideoEncoder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/encode/f;->e()Z

    :cond_2
    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$b;->a:Lcom/qiniu/droid/shortvideo/d/c;

    sget-object v2, Lcom/qiniu/droid/shortvideo/d/c$d;->c:Lcom/qiniu/droid/shortvideo/d/c$d;

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/d/c;Lcom/qiniu/droid/shortvideo/d/c$d;)Lcom/qiniu/droid/shortvideo/d/c$d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/b;->a()V

    return-void
.end method
