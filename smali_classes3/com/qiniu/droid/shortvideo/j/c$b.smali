.class Lcom/qiniu/droid/shortvideo/j/c$b;
.super Ljava/lang/Object;
.source "ImageRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/c;->a(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:J

.field final synthetic c:Lcom/qiniu/droid/shortvideo/j/c;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/c;IJ)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->c:Lcom/qiniu/droid/shortvideo/j/c;

    iput p2, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->a:I

    iput-wide p3, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->c:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/c;->b(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/g/a;

    move-result-object v0

    iget v1, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->a:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/g/a;->a(IZ)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->c:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/c;->c(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/j/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c()Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    iget-wide v1, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->b:J

    const-wide/32 v3, 0xf4240

    mul-long v1, v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/n/e;->a(J)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/c$b;->c:Lcom/qiniu/droid/shortvideo/j/c;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/j/c;->c(Lcom/qiniu/droid/shortvideo/j/c;)Lcom/qiniu/droid/shortvideo/j/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/j/a;->c()Lcom/qiniu/droid/shortvideo/n/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/n/e;->c()Z

    return-void
.end method
