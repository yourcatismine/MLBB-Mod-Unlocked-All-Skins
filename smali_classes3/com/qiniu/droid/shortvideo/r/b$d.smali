.class Lcom/qiniu/droid/shortvideo/r/b$d;
.super Ljava/lang/Object;
.source "FilterVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/r/b;->a(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/qiniu/droid/shortvideo/r/b;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/r/b;II)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->c:Lcom/qiniu/droid/shortvideo/r/b;

    iput p2, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->a:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->n:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "content resize width: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " height: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FilterVideoPlayer"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->c:Lcom/qiniu/droid/shortvideo/r/b;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/r/b;->e(Lcom/qiniu/droid/shortvideo/r/b;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->c:Lcom/qiniu/droid/shortvideo/r/b;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->a:I

    iget v2, p0, Lcom/qiniu/droid/shortvideo/r/b$d;->b:I

    invoke-static {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/r/b;->a(Lcom/qiniu/droid/shortvideo/r/b;II)V

    return-void
.end method
