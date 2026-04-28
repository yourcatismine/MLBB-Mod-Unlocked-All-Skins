.class Lcom/ss/bytertc/engine/GameRTCEngineImpl$1;
.super Ljava/lang/Object;
.source "GameRTCEngineImpl.java"

# interfaces
.implements Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/GameRTCEngineImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$1;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->getGameRTCEventHandler()Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;->onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "GameRTCEngineImpl"

    invoke-static {v0, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
