.class public interface abstract Lcom/bytedance/ttgame/perfsight/IPerfSight;
.super Ljava/lang/Object;
.source "IPerfSight.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008g\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0008\u0010\u0004\u001a\u00020\u0005H&J\n\u0010\u0006\u001a\u0004\u0018\u00010\u0007H&J\u0008\u0010\u0008\u001a\u00020\u0005H&J\u001e\u0010\t\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0018\u00010\n2\u0006\u0010\u000c\u001a\u00020\u0005H&J\n\u0010\r\u001a\u0004\u0018\u00010\u000eH&J\u0010\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u0007H&J\u0008\u0010\u0011\u001a\u00020\u0003H&J\u0010\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0005H&J\u0018\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005H&J\u001a\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u00052\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u000eH&J\u0010\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0005H&J\u0012\u0010\u0016\u001a\u00020\u00032\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u000eH&\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/IPerfSight;",
        "",
        "flush",
        "",
        "getAppId",
        "",
        "getConfig",
        "Lcom/bytedance/ttgame/perfsight/PerfSightConfig;",
        "getDeviceId",
        "getLastAgentData",
        "Landroid/util/ArrayMap;",
        "",
        "name",
        "getPlugins",
        "Lorg/json/JSONObject;",
        "init",
        "config",
        "quit",
        "start",
        "scene",
        "tags",
        "stop",
        "updateHeader",
        "header",
        "perfsight_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract flush()V
.end method

.method public abstract getAppId()Ljava/lang/String;
.end method

.method public abstract getConfig()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;
.end method

.method public abstract getDeviceId()Ljava/lang/String;
.end method

.method public abstract getLastAgentData(Ljava/lang/String;)Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPlugins()Lorg/json/JSONObject;
.end method

.method public abstract init(Lcom/bytedance/ttgame/perfsight/PerfSightConfig;)V
.end method

.method public abstract quit()V
.end method

.method public abstract start(Ljava/lang/String;)V
.end method

.method public abstract start(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract start(Ljava/lang/String;Lorg/json/JSONObject;)V
.end method

.method public abstract stop(Ljava/lang/String;)V
.end method

.method public abstract updateHeader(Lorg/json/JSONObject;)V
.end method
