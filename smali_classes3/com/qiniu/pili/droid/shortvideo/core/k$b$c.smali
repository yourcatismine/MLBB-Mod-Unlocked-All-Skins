.class Lcom/qiniu/pili/droid/shortvideo/core/k$b$c;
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
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/k$b;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/k$b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;->b(Lcom/qiniu/pili/droid/shortvideo/core/k$b;)Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/k$b$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/k$b;

    invoke-static {v1}, Lcom/qiniu/pili/droid/shortvideo/core/k$b;->c(Lcom/qiniu/pili/droid/shortvideo/core/k$b;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLVideoSaveListener;->onSaveVideoSuccess(Ljava/lang/String;)V

    return-void
.end method
