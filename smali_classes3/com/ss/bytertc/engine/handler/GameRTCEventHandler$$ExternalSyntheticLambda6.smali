.class public final synthetic Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;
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

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$0:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    iput-object p2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iput-object p3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$4:I

    iput p6, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$0:Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;

    iget-object v1, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$1:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;

    iget-object v2, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$4:I

    iget v5, p0, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler$$ExternalSyntheticLambda6;->f$5:I

    invoke-virtual/range {v0 .. v5}, Lcom/ss/bytertc/engine/handler/GameRTCEventHandler;->lambda$onNetworkQuality$9$com-ss-bytertc-engine-handler-GameRTCEventHandler(Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method
