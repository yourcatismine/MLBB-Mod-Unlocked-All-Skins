.class public final synthetic Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

.field public final synthetic f$3:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$2:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    iput-object p4, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$3:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$2:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    iget-object v3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda10;->f$3:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;

    invoke-static {v0, v1, v2, v3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->lambda$onAudioDeviceWarning$14(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceWarning;)V

    return-void
.end method
