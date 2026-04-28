.class interface abstract Lcom/bytedance/ttgame/module/apimonitor/Handler;
.super Ljava/lang/Object;
.source "Handler.java"


# virtual methods
.method public abstract findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Lcom/bytedance/ttgame/framework/module/spi/IModuleApi;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation
.end method

.method public abstract parseEntity(Ljava/lang/String;)Lcom/bytedance/ttgame/module/apimonitor/CallingEntity;
.end method
