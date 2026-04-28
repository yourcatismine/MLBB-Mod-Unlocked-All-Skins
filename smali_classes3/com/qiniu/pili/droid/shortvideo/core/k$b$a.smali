.class Lcom/qiniu/pili/droid/shortvideo/core/k$b$a;
.super Ljava/lang/Object;
.source "ShortVideoComposerCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/k$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/k$b;I)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    iput p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;->b(Lcom/qiniu/pili/droid/shortvideo/core/k$b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    iget v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$a;->a:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    invoke-static {v2}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;->a(Lcom/qiniu/pili/droid/shortvideo/core/k$b;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onProgressUpdate(F)V

    return-void
.end method
