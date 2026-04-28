.class Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;
.super Ljava/lang/Object;
.source "SyncAudioResampler.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Ljava/lang/String;JJIII)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/u/f;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Lcom/qiniu/droid/shortvideo/u/f;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->a:Lcom/qiniu/droid/shortvideo/u/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    const-string/jumbo v1, "sample-rate"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "sample-rate"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->a:Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {v1}, Lcom/qiniu/droid/shortvideo/u/f;->d()I

    move-result v1

    :goto_0
    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;I)I

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    const-string v1, "channel-count"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "channel-count"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->a:Lcom/qiniu/droid/shortvideo/u/f;

    invoke-virtual {p1}, Lcom/qiniu/droid/shortvideo/u/f;->a()I

    move-result p1

    :goto_1
    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;I)I

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->f(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler$c;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;->f(Lcom/qiniu/pili/droid/shortvideo/process/audio/SyncAudioResampler;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
