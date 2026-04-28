.class Lcom/qiniu/droid/shortvideo/d/c$a;
.super Ljava/lang/Object;
.source "ImageComposerSaver.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/encode/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/d/c;->a(Ljava/lang/String;Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/qiniu/droid/shortvideo/d/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/d/c;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/d/c;->d(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    invoke-direct {v1}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;-><init>()V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/d/c;Lcom/qiniu/pili/droid/shortvideo/muxer/b;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/d/c;->d(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->a(Ljava/lang/String;Landroid/media/MediaFormat;Landroid/media/MediaFormat;)Z

    :cond_0
    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .locals 0

    return-void
.end method

.method public a(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/d/c;->d(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/muxer/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/qiniu/pili/droid/shortvideo/muxer/b;->b(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    return-void
.end method

.method public a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {v0, p1}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/d/c;Z)V

    return-void
.end method

.method public b(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/d/c;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/d/c;->b(Lcom/qiniu/droid/shortvideo/d/c;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object p1

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoFailed(I)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/d/c$a;->b:Lcom/qiniu/droid/shortvideo/d/c;

    sget-object v0, Lcom/qiniu/droid/shortvideo/d/c$d;->a:Lcom/qiniu/droid/shortvideo/d/c$d;

    invoke-static {p1, v0}, Lcom/qiniu/droid/shortvideo/d/c;->a(Lcom/qiniu/droid/shortvideo/d/c;Lcom/qiniu/droid/shortvideo/d/c$d;)Lcom/qiniu/droid/shortvideo/d/c$d;

    :goto_0
    return-void
.end method
