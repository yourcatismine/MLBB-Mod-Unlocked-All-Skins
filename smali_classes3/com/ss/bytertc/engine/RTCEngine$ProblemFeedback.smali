.class public final enum Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ProblemFeedback"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_AUDIO_LAGGING:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_AUDIO_NOT_CLEAR:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_AUDIO_STRENGTH:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_DISCONNECT:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_EAR_BACK_DELAY:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_ECHO:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_NONE:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_NO_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_NO_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_OTHER_MSG:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_SYNC:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_VIDEO_DELAY:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

.field public static final enum PROBLEM_VIDEO_NOT_CLEAR:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;


# instance fields
.field public final desc:Ljava/lang/String;

.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 17

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const-string v1, "No problem"

    const-string v2, "PROBLEM_NONE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v3, v1}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_NONE:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const-string v2, "Other Issues"

    const-string v4, "PROBLEM_OTHER_MSG"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v5, v2}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_OTHER_MSG:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v2, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const-string v4, "Sound is not clear"

    const-string v6, "PROBLEM_AUDIO_NOT_CLEAR"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v7, v4}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v2, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_AUDIO_NOT_CLEAR:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v4, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const-string v6, "Video is not clear"

    const-string v8, "PROBLEM_VIDEO_NOT_CLEAR"

    const/4 v9, 0x3

    const/4 v10, 0x4

    invoke-direct {v4, v8, v9, v10, v6}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v4, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_VIDEO_NOT_CLEAR:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v6, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const-string v8, "Audio and video is not synchronized"

    const-string v11, "PROBLEM_SYNC"

    const/16 v12, 0x8

    invoke-direct {v6, v11, v10, v12, v8}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v6, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_SYNC:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v8, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v11, 0x10

    const-string v13, "Audio lagging"

    const-string v14, "PROBLEM_AUDIO_LAGGING"

    const/4 v15, 0x5

    invoke-direct {v8, v14, v15, v11, v13}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v8, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_AUDIO_LAGGING:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v11, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v13, 0x20

    const-string v14, "Video Delay"

    const-string v15, "PROBLEM_VIDEO_DELAY"

    const/4 v10, 0x6

    invoke-direct {v11, v15, v10, v13, v14}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v11, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_VIDEO_DELAY:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v13, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v14, 0x40

    const-string v15, "Disconnect"

    const-string v10, "PROBLEM_DISCONNECT"

    const/4 v9, 0x7

    invoke-direct {v13, v10, v9, v14, v15}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v13, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_DISCONNECT:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v10, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v14, 0x80

    const-string v15, "No audio"

    const-string v9, "PROBLEM_NO_AUDIO"

    invoke-direct {v10, v9, v12, v14, v15}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v10, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_NO_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v9, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v14, 0x100

    const-string v15, "No video"

    const-string v12, "PROBLEM_NO_VIDEO"

    const/16 v7, 0x9

    invoke-direct {v9, v12, v7, v14, v15}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v9, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_NO_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v12, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v14, 0x200

    const-string v15, "Too quiet"

    const-string v7, "PROBLEM_AUDIO_STRENGTH"

    const/16 v5, 0xa

    invoke-direct {v12, v7, v5, v14, v15}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v12, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_AUDIO_STRENGTH:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v7, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v14, 0x400

    const-string v15, "Echo Noise"

    const-string v5, "PROBLEM_ECHO"

    const/16 v3, 0xb

    invoke-direct {v7, v5, v3, v14, v15}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v7, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_ECHO:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    new-instance v5, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v14, 0x800

    const-string v15, "Ear back delay"

    const-string v3, "PROBLEM_EAR_BACK_DELAY"

    move-object/from16 v16, v7

    const/16 v7, 0xc

    invoke-direct {v5, v3, v7, v14, v15}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v5, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->PROBLEM_EAR_BACK_DELAY:Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/16 v3, 0xd

    new-array v3, v3, [Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    const/4 v14, 0x0

    aput-object v0, v3, v14

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const/4 v0, 0x3

    aput-object v4, v3, v0

    const/4 v0, 0x4

    aput-object v6, v3, v0

    const/4 v0, 0x5

    aput-object v8, v3, v0

    const/4 v0, 0x6

    aput-object v11, v3, v0

    const/4 v0, 0x7

    aput-object v13, v3, v0

    const/16 v0, 0x8

    aput-object v10, v3, v0

    const/16 v0, 0x9

    aput-object v9, v3, v0

    const/16 v0, 0xa

    aput-object v12, v3, v0

    const/16 v0, 0xb

    aput-object v16, v3, v0

    aput-object v5, v3, v7

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->value:I

    iput-object p4, p0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->desc:Ljava/lang/String;

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->values()[Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$ProblemFeedback;

    return-object v0
.end method
