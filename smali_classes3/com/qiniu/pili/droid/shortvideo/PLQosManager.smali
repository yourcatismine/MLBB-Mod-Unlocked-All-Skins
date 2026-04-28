.class public Lcom/qiniu/pili/droid/shortvideo/PLQosManager;
.super Ljava/lang/Object;
.source "PLQosManager.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static disableReport(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(Landroid/content/Context;)Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a()V

    return-void
.end method

.method public static enableReport(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(Landroid/content/Context;)Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b()V

    return-void
.end method
