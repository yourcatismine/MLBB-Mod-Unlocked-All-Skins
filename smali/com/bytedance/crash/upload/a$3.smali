.class final Lcom/bytedance/crash/upload/a$3;
.super Ljava/lang/Object;
.source "ApmConfigFetcher.java"

# interfaces
.implements Lcom/bytedance/services/slardar/config/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/upload/a;->getApmConfigManager()Lcom/bytedance/services/slardar/config/IConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReady()V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bytedance/crash/upload/a;->b(Z)Z

    return-void
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 0

    return-void
.end method
