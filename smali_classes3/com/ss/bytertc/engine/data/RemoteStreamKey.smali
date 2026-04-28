.class public Lcom/ss/bytertc/engine/data/RemoteStreamKey;
.super Ljava/lang/Object;
.source "RemoteStreamKey.java"


# instance fields
.field private roomId:Ljava/lang/String;

.field private streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

.field private userId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ss/bytertc/engine/data/StreamIndex;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->roomId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->userId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    return-void
.end method


# virtual methods
.method public getRoomId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->roomId:Ljava/lang/String;

    return-object v0
.end method

.method public getStreamIndex()Lcom/ss/bytertc/engine/data/StreamIndex;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RemoteStreamKey{roomId=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->roomId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', userId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->userId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', streamIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/RemoteStreamKey;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
