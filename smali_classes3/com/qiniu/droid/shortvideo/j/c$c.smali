.class Lcom/qiniu/droid/shortvideo/j/c$c;
.super Ljava/lang/Object;
.source "ImageRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/c;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/j/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/c;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/c$c;->a:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$c;->a:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/c;->b(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/g/a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$c;->a:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/c;->b(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/g/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/g/a;->e()V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$c;->a:Lcom/qiniu/droid/shortvideo/j/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/c;->a(Lcom/qiniu/droid/shortvideo/j/c;Lcom/qiniu/droid/shortvideo/g/a;)Lcom/qiniu/droid/shortvideo/g/a;

    :cond_0
    return-void
.end method
