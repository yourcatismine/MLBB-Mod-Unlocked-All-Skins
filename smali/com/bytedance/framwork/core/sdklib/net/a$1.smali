.class Lcom/bytedance/framwork/core/sdklib/net/a$1;
.super Lcom/bytedance/framwork/core/sdklog/a$a;
.source "DefaultLogSendImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/sdklib/net/a;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/framwork/core/sdklib/net/a;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklog/a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public getChannels()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->a:Ljava/lang/String;

    const-string v1, "sdk_monitor"

    invoke-static {v0, v1}, Lcom/bytedance/framwork/core/sdklib/config/c;->getReportUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getLogType()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "sdk_monitor"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMaxRetryCount()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getReportFailRepeatCount(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getRedirectUrl()Ljava/lang/String;
    .locals 3

    const-string v0, "https://"

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iget-object v1, v1, Lcom/bytedance/framwork/core/sdklib/net/a;->l:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdklib/net/a$1;->getChannels()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iget-object v0, v0, Lcom/bytedance/framwork/core/sdklib/net/a;->l:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRetryInterval()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$1;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getReportFailBaseTime(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method
