.class final Lcom/bytedance/crash/Npth$2;
.super Ljava/lang/Object;
.source "Npth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/Npth;->init(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/Npth$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getParamsMap()Ljava/util/Map;

    move-result-object v0

    const-string v1, "update_version_code"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/z;->parseInt(Ljava/lang/Object;I)I

    move-result v1

    const-string v2, "aid"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/16 v3, 0x115c

    invoke-static {v2, v3}, Lcom/bytedance/crash/util/z;->parseInt(Ljava/lang/Object;I)I

    move-result v2

    const-string v3, "app_version"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/crash/Npth$2;->a:Landroid/content/Context;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    int-to-long v5, v1

    invoke-static {v4, v2, v5, v6, v3}, Lcom/bytedance/crash/MonitorCrash;->init(Landroid/content/Context;Ljava/lang/String;JLjava/lang/String;)Lcom/bytedance/crash/MonitorCrash;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/crash/MonitorCrash;->config()Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/d;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/MonitorCrash$Config;->setDeviceId(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v1

    const-string v2, "channel"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/MonitorCrash$Config;->setChannel(Ljava/lang/String;)Lcom/bytedance/crash/MonitorCrash$Config;

    :cond_0
    return-void
.end method
