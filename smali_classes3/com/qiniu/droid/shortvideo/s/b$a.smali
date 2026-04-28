.class Lcom/qiniu/droid/shortvideo/s/b$a;
.super Ljava/lang/Object;
.source "MultiVideoComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/b;->b(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$a;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 8

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "got audio decoder format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiVideoComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$a;->a:Lcom/qiniu/droid/shortvideo/s/b;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    invoke-direct {v1}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;-><init>()V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/b$a;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;)Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;

    move-result-object v1

    const-string/jumbo v2, "sample-rate"

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    const-string v3, "channel-count"

    invoke-virtual {p1, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$a;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->o(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v5

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/s/b$a;->a:Lcom/qiniu/droid/shortvideo/s/b;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/s/b;->v(Lcom/qiniu/droid/shortvideo/s/b;)I

    move-result v6

    const/16 v4, 0x10

    const/16 v7, 0x10

    invoke-virtual/range {v1 .. v7}, Lcom/qiniu/pili/droid/shortvideo/transcoder/audio/AudioTransformer;->init(IIIIII)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/s/b;->a(Lcom/qiniu/droid/shortvideo/s/b;J)J

    return-void
.end method
