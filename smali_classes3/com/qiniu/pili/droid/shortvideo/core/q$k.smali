.class Lcom/qiniu/pili/droid/shortvideo/core/q$k;
.super Ljava/lang/Object;
.source "ShortVideoTranscoderCore.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/q/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/core/q;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/q;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 3

    const/16 v0, 0x10

    const/4 v1, 0x1

    const-string v2, "ShortVideoTranscoderCore"

    if-eq p1, v0, :cond_1

    const/16 v0, 0x14

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {v0, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;IZ)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v1, "decode exception!"

    invoke-virtual {v0, v2, v1}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->a(Lcom/qiniu/pili/droid/shortvideo/core/q;IZ)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/qiniu/droid/shortvideo/u/e;->t:Lcom/qiniu/droid/shortvideo/u/e;

    const-string v0, "not support multiple media codec!"

    invoke-virtual {p1, v2, v0}, Lcom/qiniu/droid/shortvideo/u/e;->e(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1, v1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->f(Lcom/qiniu/pili/droid/shortvideo/core/q;Z)Z

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-virtual {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->b()V

    iget-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/q$k;->a:Lcom/qiniu/pili/droid/shortvideo/core/q;

    invoke-static {p1}, Lcom/qiniu/pili/droid/shortvideo/core/q;->m0(Lcom/qiniu/pili/droid/shortvideo/core/q;)V

    :goto_0
    return-void
.end method
