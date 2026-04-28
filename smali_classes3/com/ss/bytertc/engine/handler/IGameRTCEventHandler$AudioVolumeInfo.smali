.class public Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;
.super Ljava/lang/Object;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioVolumeInfo"
.end annotation


# instance fields
.field public userId:Ljava/lang/String;

.field public volume:I


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;->userId:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;->userId:Ljava/lang/String;

    iget p1, p1, Lcom/ss/bytertc/engine/InternalGameAudioVolumeInfo;->volume:I

    iput p1, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;->volume:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;->userId:Ljava/lang/String;

    iput p2, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioVolumeInfo;->volume:I

    return-void
.end method
