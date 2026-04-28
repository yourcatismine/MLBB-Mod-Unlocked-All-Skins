.class public final enum Lcom/ss/bytertc/engine/type/RecordingFileType;
.super Ljava/lang/Enum;
.source "RecordingFileType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/type/RecordingFileType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/type/RecordingFileType;

.field public static final enum RECORDING_FILE_TYPE_AAC:Lcom/ss/bytertc/engine/type/RecordingFileType;

.field public static final enum RECORDING_FILE_TYPE_MP4:Lcom/ss/bytertc/engine/type/RecordingFileType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/type/RecordingFileType;

    const-string v1, "RECORDING_FILE_TYPE_AAC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/type/RecordingFileType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/type/RecordingFileType;->RECORDING_FILE_TYPE_AAC:Lcom/ss/bytertc/engine/type/RecordingFileType;

    new-instance v1, Lcom/ss/bytertc/engine/type/RecordingFileType;

    const-string v3, "RECORDING_FILE_TYPE_MP4"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/type/RecordingFileType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/type/RecordingFileType;->RECORDING_FILE_TYPE_MP4:Lcom/ss/bytertc/engine/type/RecordingFileType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/type/RecordingFileType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/type/RecordingFileType;->$VALUES:[Lcom/ss/bytertc/engine/type/RecordingFileType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ss/bytertc/engine/type/RecordingFileType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/type/RecordingFileType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/type/RecordingFileType;->values()[Lcom/ss/bytertc/engine/type/RecordingFileType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/type/RecordingFileType;->value()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/type/RecordingFileType;->RECORDING_FILE_TYPE_AAC:Lcom/ss/bytertc/engine/type/RecordingFileType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/type/RecordingFileType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/type/RecordingFileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/type/RecordingFileType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/type/RecordingFileType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/type/RecordingFileType;->$VALUES:[Lcom/ss/bytertc/engine/type/RecordingFileType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/type/RecordingFileType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/type/RecordingFileType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/type/RecordingFileType;->value:I

    return v0
.end method
