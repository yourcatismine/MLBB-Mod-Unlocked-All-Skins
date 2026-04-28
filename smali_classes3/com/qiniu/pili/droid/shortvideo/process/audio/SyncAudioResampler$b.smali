.class Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;
.super Ljava/lang/Object;
.source "SyncAudioResampler.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Ljava/lang/String;JJIII)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;IJJZ)V
    .locals 6

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Z

    move-result p5

    if-nez p5, :cond_1

    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Z

    move-result p5

    if-nez p5, :cond_1

    if-eqz p7, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    long-to-double p3, p3

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->d(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)D

    move-result-wide p5

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p3, p5

    double-to-long v3, p3

    move-object v1, p1

    move v2, p2

    move v5, p7

    invoke-static/range {v0 .. v5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Ljava/nio/ByteBuffer;IJZ)Z

    goto :goto_0

    :cond_0
    iget-object p5, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$b;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-static {p5}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->e(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Lcom/qiniu/pili/droid/shortvideo/core/a;

    move-result-object p5

    invoke-virtual {p5, p1, p2, p3, p4}, Lcom/qiniu/pili/droid/shortvideo/core/a;->a(Ljava/nio/ByteBuffer;IJ)V

    :cond_1
    :goto_0
    return-void
.end method
