.class Lcom/qiniu/pili/droid/shortvideo/core/u$a;
.super Ljava/lang/Object;
.source "ZeusManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/u;->b(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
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

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/u;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/u;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/u$a;->a:Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/core/u;Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    return-void
.end method
