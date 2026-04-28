.class interface abstract Lcom/bytedance/ttgame/module/apimonitor/IApiCallHandler;
.super Ljava/lang/Object;
.source "IApiCallHandler.java"

# interfaces
.implements Lcom/bytedance/ttgame/module/apimonitor/Handler;


# virtual methods
.method public abstract onApiEnter(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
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

.method public abstract onApiExit(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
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
