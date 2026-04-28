.class Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;
.super Ljava/lang/Object;
.source "MultiAudioComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "g"
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;


# direct methods
.method private constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/process/audio/a$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;-><init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/media/MediaFormat;)V
    .locals 5

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->u:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "got src audio decoder format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MultiAudioComposer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->z(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result v0

    const-string v1, "channel-count"

    const-string/jumbo v2, "sample-rate"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v3

    iget-object v4, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v4}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v4

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    invoke-static {v0, v3, v4, v2, p1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;IIII)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$g;->a:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)I

    move-result v3

    invoke-static {v0, v2, p1, v1, v3}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;IIII)V

    :goto_0
    return-void
.end method
