.class Lcom/qiniu/droid/shortvideo/j/c$a;
.super Ljava/lang/Object;
.source "ImageRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/c;->a(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/qiniu/droid/shortvideo/j/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/c;II)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->c:Lcom/qiniu/droid/shortvideo/j/c;

    iput p2, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->a:I

    iput p3, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->c:Lcom/qiniu/droid/shortvideo/j/c;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->a:I

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/c;->a(Lcom/qiniu/droid/shortvideo/j/c;I)I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->c:Lcom/qiniu/droid/shortvideo/j/c;

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->b:I

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/c;->b(Lcom/qiniu/droid/shortvideo/j/c;I)I

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$a;->c:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/c;->a(Lcom/qiniu/droid/shortvideo/j/c;)V

    return-void
.end method
