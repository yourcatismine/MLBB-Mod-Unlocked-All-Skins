.class public Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;
.super Ljava/lang/Object;
.source "StreamSycnInfoConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig$SyncInfoStreamType;
    }
.end annotation


# instance fields
.field public repeatCount:I

.field public streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

.field public streamType:Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig$SyncInfoStreamType;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/data/StreamIndex;ILcom/ss/bytertc/engine/data/StreamSycnInfoConfig$SyncInfoStreamType;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    iput p2, p0, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->repeatCount:I

    iput-object p3, p0, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->streamType:Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig$SyncInfoStreamType;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StreamSycnInfoConfig{ streamIndex=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->streamIndex:Lcom/ss/bytertc/engine/data/StreamIndex;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/StreamIndex;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'repeatCount=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ss/bytertc/engine/data/StreamSycnInfoConfig;->repeatCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'streamType=Audio }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
