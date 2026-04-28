.class Lcom/qiniu/droid/shortvideo/s/c$a;
.super Ljava/lang/Object;
.source "MultiVideoMixer.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/process/audio/MultiAudioMixer$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/c;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$a;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$a;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    return-void
.end method

.method public a(I)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->y:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "multi audio mix failed error : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/qiniu/droid/shortvideo/u/e;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/c$a;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->e()Z

    return-void
.end method

.method public a([BJ)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/c$a;->a:Lcom/qiniu/droid/shortvideo/s/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/c;->a(Lcom/qiniu/droid/shortvideo/s/c;)Lcom/qiniu/pili/droid/shortvideo/encode/c;

    move-result-object v0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length p1, p1

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/qiniu/pili/droid/shortvideo/encode/d;->a(Ljava/nio/ByteBuffer;IJ)Z

    return-void
.end method
