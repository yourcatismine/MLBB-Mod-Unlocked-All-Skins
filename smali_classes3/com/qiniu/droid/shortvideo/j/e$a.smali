.class Lcom/qiniu/droid/shortvideo/j/e$a;
.super Ljava/lang/Object;
.source "ImageTrack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/e;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/e;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/e;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/e$a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/e;->a(Lcom/qiniu/droid/shortvideo/j/e;)Lcom/qiniu/droid/shortvideo/i/e;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/e;->a(Lcom/qiniu/droid/shortvideo/j/e;)Lcom/qiniu/droid/shortvideo/i/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/e$a;->a:Lcom/qiniu/droid/shortvideo/j/e;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/e;->a(Lcom/qiniu/droid/shortvideo/j/e;Lcom/qiniu/droid/shortvideo/i/e;)Lcom/qiniu/droid/shortvideo/i/e;

    :cond_0
    return-void
.end method
