.class public Lcom/qiniu/pili/droid/shortvideo/PLShortVideoEnv;
.super Ljava/lang/Object;
.source "PLShortVideoEnv.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAuthentication(Landroid/content/Context;Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V
    .locals 1

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Lcom/qiniu/pili/droid/shortvideo/PLAuthenticationResultCallback;)V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->h()Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/u;->c()Lcom/qiniu/pili/droid/shortvideo/core/u;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qiniu/pili/droid/shortvideo/core/u;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static setLogLevel(I)V
    .locals 0

    invoke-static {p0}, Lcom/qiniu/droid/shortvideo/u/e;->a(I)V

    return-void
.end method
