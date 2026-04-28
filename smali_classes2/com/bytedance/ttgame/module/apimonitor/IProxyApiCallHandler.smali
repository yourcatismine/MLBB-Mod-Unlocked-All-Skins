.class interface abstract Lcom/bytedance/ttgame/module/apimonitor/IProxyApiCallHandler;
.super Ljava/lang/Object;
.source "IProxyApiCallHandler.java"

# interfaces
.implements Lcom/bytedance/ttgame/module/apimonitor/Handler;


# virtual methods
.method public abstract onProxyApiEnter(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onProxyApiExit(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method
