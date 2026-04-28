.class public Lcom/ss/bytertc/engine/data/RecordingProgress;
.super Ljava/lang/Object;
.source "RecordingProgress.java"


# instance fields
.field public duration:J

.field public fileSize:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/ss/bytertc/engine/data/RecordingProgress;->duration:J

    iput-wide p3, p0, Lcom/ss/bytertc/engine/data/RecordingProgress;->fileSize:J

    return-void
.end method

.method public static create(JJ)Lcom/ss/bytertc/engine/data/RecordingProgress;
    .locals 1

    new-instance v0, Lcom/ss/bytertc/engine/data/RecordingProgress;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ss/bytertc/engine/data/RecordingProgress;-><init>(JJ)V

    return-object v0
.end method
