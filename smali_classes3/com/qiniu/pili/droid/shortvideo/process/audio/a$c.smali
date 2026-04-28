.class Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;
.super Ljava/lang/Object;
.source "MultiAudioComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->h()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "got music decoder format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiAudioComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Landroid/media/MediaFormat;)Landroid/media/MediaFormat;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const-string/jumbo v1, "sample-rate"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const-string v1, "channel-count"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    invoke-static {v0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;I)I

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Z)Z

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$c;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->d(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Ljava/lang/Object;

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
