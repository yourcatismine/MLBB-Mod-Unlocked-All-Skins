.class Lcom/qiniu/pili/droid/shortvideo/core/u$b;
.super Ljava/lang/Object;
.source "ZeusManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/u;->c(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/u;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/u;Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->b:Lcom/qiniu/pili/droid/shortvideo/core/u;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->b:Lcom/qiniu/pili/droid/shortvideo/core/u;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/u;)Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;->onAuthorizationResult(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->b:Lcom/qiniu/pili/droid/shortvideo/core/u;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/u;)Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    move-result-object v0

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;->onAuthorizationResult(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;->onAuthorizationResult(I)V

    :goto_0
    return-void
.end method
