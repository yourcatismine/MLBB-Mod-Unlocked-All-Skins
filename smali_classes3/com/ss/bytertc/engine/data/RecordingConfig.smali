.class public Lcom/ss/bytertc/engine/data/RecordingConfig;
.super Ljava/lang/Object;
.source "RecordingConfig.java"


# instance fields
.field public dirPath:Ljava/lang/String;

.field public recordingFileType:Lcom/ss/bytertc/engine/type/RecordingFileType;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/type/RecordingFileType;->RECORDING_FILE_TYPE_MP4:Lcom/ss/bytertc/engine/type/RecordingFileType;

    iput-object v0, p0, Lcom/ss/bytertc/engine/data/RecordingConfig;->recordingFileType:Lcom/ss/bytertc/engine/type/RecordingFileType;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ss/bytertc/engine/type/RecordingFileType;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/type/RecordingFileType;->RECORDING_FILE_TYPE_MP4:Lcom/ss/bytertc/engine/type/RecordingFileType;

    iput-object p1, p0, Lcom/ss/bytertc/engine/data/RecordingConfig;->dirPath:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/bytertc/engine/data/RecordingConfig;->recordingFileType:Lcom/ss/bytertc/engine/type/RecordingFileType;

    return-void
.end method
