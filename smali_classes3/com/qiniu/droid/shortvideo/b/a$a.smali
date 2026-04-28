.class Lcom/qiniu/droid/shortvideo/b/a$a;
.super Ljava/lang/Object;
.source "AudioManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/b/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/b/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :goto_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/b/a;->a(Lcom/qiniu/droid/shortvideo/b/a;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/b/a;->b(Lcom/qiniu/droid/shortvideo/b/a;)[B

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/b/a;->c(Lcom/qiniu/droid/shortvideo/b/a;)I

    move-result v1

    mul-int/lit16 v1, v1, 0x400

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/b/a;->a(Lcom/qiniu/droid/shortvideo/b/a;[B)[B

    :cond_0
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/b/a;->d(Lcom/qiniu/droid/shortvideo/b/a;)Landroid/media/AudioRecord;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v1}, Lcom/qiniu/droid/shortvideo/b/a;->b(Lcom/qiniu/droid/shortvideo/b/a;)[B

    move-result-object v1

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v2}, Lcom/qiniu/droid/shortvideo/b/a;->b(Lcom/qiniu/droid/shortvideo/b/a;)[B

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/media/AudioRecord;->read([BII)I

    move-result v0

    sget-object v1, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "audio frame read size:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AudioManager"

    invoke-virtual {v1, v3, v2}, Lcom/qiniu/droid/shortvideo/u/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-gez v0, :cond_1

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v1, v0}, Lcom/qiniu/droid/shortvideo/b/a;->a(Lcom/qiniu/droid/shortvideo/b/a;I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/b/a$a;->a:Lcom/qiniu/droid/shortvideo/b/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/b/a;->b(Lcom/qiniu/droid/shortvideo/b/a;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/b/a;->b(Lcom/qiniu/droid/shortvideo/b/a;[B)V

    goto :goto_0

    :cond_2
    return-void
.end method
