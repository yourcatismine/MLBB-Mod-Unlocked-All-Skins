.class public interface abstract Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;
.super Ljava/lang/Object;
.source "IMpaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;,
        Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;
    }
.end annotation


# virtual methods
.method public abstract command(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract init()V
.end method

.method public abstract registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V
.end method

.method public abstract setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation
.end method

.method public abstract start(Ljava/lang/String;)V
.end method

.method public abstract stop(Ljava/lang/String;)V
.end method
