.class public interface abstract Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;
.super Ljava/lang/Object;
.source "IMnaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;
    }
.end annotation


# virtual methods
.method public abstract isEnabled()Z
.end method

.method public abstract start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JI",
            "Ljava/lang/String;",
            "Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;",
            ")V"
        }
    .end annotation
.end method

.method public abstract stop(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
.end method
