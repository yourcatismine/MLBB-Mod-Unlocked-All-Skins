.class public final synthetic Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

.field public final synthetic f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:Z

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;IZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$0:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iput-object p3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$4:I

    iput-boolean p6, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$5:Z

    iput p7, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$0:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$4:I

    iget-boolean v5, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$5:Z

    iget v6, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda4;->f$6:I

    invoke-virtual/range {v0 .. v6}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->lambda$onJoinRoomResult$0$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;IZI)V

    return-void
.end method
