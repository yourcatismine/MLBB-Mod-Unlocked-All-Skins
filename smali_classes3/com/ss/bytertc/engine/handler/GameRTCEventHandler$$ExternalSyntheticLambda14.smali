.class public final synthetic Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

.field public final synthetic f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;->f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;->f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;->f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda14;->f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    invoke-static {v0, v1}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->lambda$onAudioPlaybackDeviceChanged$8(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;)V

    return-void
.end method
