.class final Lcom/bytedance/crash/MonitorCrashHandler$1;
.super Ljava/lang/Object;
.source "MonitorCrashHandler.java"

# interfaces
.implements Lcom/bytedance/crash/ICommonParams;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/MonitorCrashHandler;->a(Landroid/content/Context;Lcom/bytedance/crash/MonitorCrash;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/MonitorCrashHandler;

.field final synthetic b:Lcom/bytedance/crash/MonitorCrash;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/MonitorCrashHandler;Lcom/bytedance/crash/MonitorCrash;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/MonitorCrashHandler$1;->a:Lcom/bytedance/crash/MonitorCrashHandler;

    iput-object p2, p0, Lcom/bytedance/crash/MonitorCrashHandler$1;->b:Lcom/bytedance/crash/MonitorCrash;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommonParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler$1;->a:Lcom/bytedance/crash/MonitorCrashHandler;

    invoke-static {v0}, Lcom/bytedance/crash/MonitorCrashHandler;->a(Lcom/bytedance/crash/MonitorCrashHandler;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/q;->toMap(Lorg/json/JSONObject;)Ljava/util/HashMap;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler$1;->b:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getPatchInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPluginInfo()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getUserId()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/MonitorCrashHandler$1;->b:Lcom/bytedance/crash/MonitorCrash;

    iget-object v0, v0, Lcom/bytedance/crash/MonitorCrash;->mConfig:Lcom/bytedance/crash/MonitorCrash$Config;

    iget-wide v0, v0, Lcom/bytedance/crash/MonitorCrash$Config;->mUID:J

    return-wide v0
.end method
