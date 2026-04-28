.class Lcom/qiniu/pili/droid/shortvideo/core/j$d;
.super Ljava/lang/Object;
.source "ShortAudioRecorderCore.java"

# interfaces
.implements Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/j;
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

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/nio/ByteBuffer;I)V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/j;->a(Lcom/qiniu/pili/droid/shortvideo/core/j;)Lcom/qiniu/pili/droid/shortvideo/encode/a;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->i(Lcom/qiniu/pili/droid/shortvideo/core/j;)J

    move-result-wide v1

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/a;->a(Ljava/nio/ByteBuffer;IJ)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->i(Lcom/qiniu/pili/droid/shortvideo/core/j;)J

    move-result-wide v0

    iget-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/j$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/j;

    invoke-static {p2}, Lcom/qiniu/pili/droid/shortvideo/core/j;->j(Lcom/qiniu/pili/droid/shortvideo/core/j;)J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-static {p1, v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/j;->b(Lcom/qiniu/pili/droid/shortvideo/core/j;J)J

    return-void
.end method
