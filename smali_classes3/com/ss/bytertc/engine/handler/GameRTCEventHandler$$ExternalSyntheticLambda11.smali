.class public final synthetic Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$2:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;

    iput p4, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$0:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$2:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;

    iget v3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda11;->f$3:I

    invoke-static {v0, v1, v2, v3}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->lambda$onAudioVolumeIndication$2(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfoArray;I)V

    return-void
.end method
