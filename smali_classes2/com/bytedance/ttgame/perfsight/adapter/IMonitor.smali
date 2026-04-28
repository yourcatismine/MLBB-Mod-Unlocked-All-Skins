.class public interface abstract Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;
.super Ljava/lang/Object;
.source "IMonitor.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008g\u0018\u00002\u00020\u0001J\n\u0010\u0002\u001a\u0004\u0018\u00010\u0003H&J\u001c\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003H&\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
        "",
        "getParamsBeforeUpload",
        "Lorg/json/JSONObject;",
        "upload",
        "",
        "header",
        "data",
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
.method public abstract getParamsBeforeUpload()Lorg/json/JSONObject;
.end method

.method public abstract upload(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z
.end method
