.class Lcom/bytedance/framwork/core/sdklib/net/a$2;
.super Ljava/lang/Object;
.source "DefaultLogSendImpl.java"

# interfaces
.implements Lcom/bytedance/framwork/core/sdklog/a$c;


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

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMoreChannelSwitch()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iget-boolean v0, v0, Lcom/bytedance/framwork/core/sdklib/net/a;->e:Z

    return v0
.end method

.method public getRemoveSwitch()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getLogRemoveSwitch(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getStatusCode()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iget v0, v0, Lcom/bytedance/framwork/core/sdklib/net/a;->c:I

    return v0
.end method

.method public getStopInterval()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Lcom/bytedance/framwork/core/sdklib/net/a;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getStopMoreChannelInterval()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$2;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->getStopMoreChannelInterval(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method
