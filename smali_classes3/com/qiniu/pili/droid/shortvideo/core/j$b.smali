.class Lcom/qiniu/pili/droid/shortvideo/core/j$b;
.super Ljava/lang/Object;
.source "ShortAudioRecorderCore.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/j;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/j;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->f(Lcom/qiniu/pili/droid/shortvideo/core/j;)Landroid/media/MediaPlayer;

    move-result-object p1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Lcom/qiniu/pili/droid/shortvideo/core/j;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->f(Lcom/qiniu/pili/droid/shortvideo/core/j;)Landroid/media/MediaPlayer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method
