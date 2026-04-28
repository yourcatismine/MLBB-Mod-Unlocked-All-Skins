.class public Lcom/monitor/cloudmessage/b;
.super Lcom/bytedance/apm/f;
.source "CloudMessageWidget.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/f;-><init>()V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/apm/f;->destroy()V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    const-string v0, "b"

    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/f;->init(Landroid/content/Context;)V

    return-void
.end method

.method public isOnlyMainProcess()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public notifyParams(Lcom/bytedance/services/apm/api/l;)V
    .locals 0

    return-void
.end method

.method public start()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/apm/f;->start()V

    return-void
.end method

.method public stop()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/apm/f;->stop()V

    return-void
.end method
