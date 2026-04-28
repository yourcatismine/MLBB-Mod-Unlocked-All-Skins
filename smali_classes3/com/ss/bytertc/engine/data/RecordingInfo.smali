.class public Lcom/ss/bytertc/engine/data/RecordingInfo;
.super Ljava/lang/Object;
.source "RecordingInfo.java"


# instance fields
.field public filePath:Ljava/lang/String;

.field public height:I

.field public videoCodecType:Lcom/ss/bytertc/engine/data/VideoCodecType;

.field public width:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/ss/bytertc/engine/data/VideoCodecType;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RecordingInfo;->filePath:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/data/RecordingInfo;->videoCodecType:Lcom/ss/bytertc/engine/data/VideoCodecType;

    iput p3, p0, Lcom/ss/bytertc/engine/data/RecordingInfo;->width:I

    iput p4, p0, Lcom/ss/bytertc/engine/data/RecordingInfo;->height:I

    return-void
.end method

.method public static create(Ljava/lang/String;Lcom/ss/bytertc/engine/data/VideoCodecType;II)Lcom/ss/bytertc/engine/data/RecordingInfo;
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/data/RecordingInfo;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/data/RecordingInfo;-><init>(Ljava/lang/String;Lcom/ss/bytertc/engine/data/VideoCodecType;II)V

    return-object v0
.end method
