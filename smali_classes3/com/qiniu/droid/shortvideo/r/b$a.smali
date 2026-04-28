.class Lcom/qiniu/droid/shortvideo/r/b$a;
.super Ljava/lang/Object;
.source "FilterVideoPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/r/b;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/r/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/r/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$a;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$a;->a:Lcom/qiniu/droid/shortvideo/r/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lcom/qiniu/droid/shortvideo/r/b;->a(II)V

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$a;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$a;->a:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/r/b;->b(Lcom/qiniu/droid/shortvideo/r/b;)Landroid/media/MediaPlayer;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_0
    return-void
.end method
