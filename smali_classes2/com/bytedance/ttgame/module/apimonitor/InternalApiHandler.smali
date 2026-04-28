.class final Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;
.super Ljava/lang/Object;
.source "InternalApiHandler.java"

# interfaces
.implements Lcom/bytedance/ttgame/module/apimonitor/IProxyApiCallHandler;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/ttgame/module/apimonitor/Handler$-CC;->$default$findMethod(Lcom/bytedance/ttgame/module/apimonitor/Handler;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1
.end method

.method public onProxyApiEnter(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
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

    const-class p1, Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;

    invoke-virtual {p2, p1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;

    if-nez p1, :cond_0

    invoke-virtual {p0, p2, p4, p5}, Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;->findMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p3

    if-eqz p3, :cond_0

    const-class p1, Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;

    invoke-virtual {p3, p1}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;

    :cond_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance p3, Lcom/bytedance/ttgame/library/api_common/exceptions/DontCallThisException;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;->value()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n Service: "

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", method: "

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lcom/bytedance/ttgame/library/api_common/exceptions/DontCallThisException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public synthetic onProxyApiExit(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/bytedance/ttgame/module/apimonitor/IProxyApiCallHandler$-CC;->$default$onProxyApiExit(Lcom/bytedance/ttgame/module/apimonitor/IProxyApiCallHandler;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic parseEntity(Ljava/lang/String;)Lcom/bytedance/ttgame/module/apimonitor/CallingEntity;
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/ttgame/module/apimonitor/Handler$-CC;->$default$parseEntity(Lcom/bytedance/ttgame/module/apimonitor/Handler;Ljava/lang/String;)Lcom/bytedance/ttgame/module/apimonitor/CallingEntity;

    move-result-object p1

    return-object p1
.end method
