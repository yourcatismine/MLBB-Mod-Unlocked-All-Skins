.class Lcom/qiniu/pili/droid/shortvideo/core/m$c;
.super Ljava/lang/Object;
.source "ShortVideoEditorCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/m;->onDrawFrame(IIIJ[F)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/m;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/m;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/m;->f(Lcom/qiniu/pili/droid/shortvideo/core/m;)Lcom/qiniu/droid/shortvideo/r/c;

    move-result-object v0

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/shortvideo/core/m;->f()I

    move-result v1

    int-to-long v1, v1

    iget-object v3, p0, Lcom/qiniu/pili/droid/shortvideo/core/m$c;->a:Lcom/qiniu/pili/droid/shortvideo/core/m;

    invoke-static {v3}, Lcom/qiniu/pili/droid/shortvideo/core/m;->e(Lcom/qiniu/pili/droid/shortvideo/core/m;)Z

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/qiniu/droid/shortvideo/r/c;->a(JZ)V

    return-void
.end method
