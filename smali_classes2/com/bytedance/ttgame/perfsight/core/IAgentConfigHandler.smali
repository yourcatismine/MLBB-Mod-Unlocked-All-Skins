.class public interface abstract Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;
.super Ljava/lang/Object;
.source "IAgentConfigHandler.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008g\u0018\u00002\u00020\u0001J$\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003H&\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;",
        "",
        "modify",
        "Lorg/json/JSONObject;",
        "sceneName",
        "",
        "agentName",
        "agentConfigIn",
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
.method public abstract modify(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
.end method
