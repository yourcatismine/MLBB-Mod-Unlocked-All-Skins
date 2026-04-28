.class public final enum Lcom/ss/bytertc/engine/type/AudioProblemFeedback;
.super Ljava/lang/Enum;
.source "AudioProblemFeedback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/type/AudioProblemFeedback;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_AUDIO_LAGGING:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_AUDIO_NOT_CLEAR:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_AUDIO_STRENGTH:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_DISCONNECT:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_EAR_BACK_DELAY:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_ECHO:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_NONE:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_NO_AUDIO:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

.field public static final enum PROBLEM_OTHER_MSG:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;


# instance fields
.field public final desc:Ljava/lang/String;

.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const-string v1, "No problem"

    const-string v2, "PROBLEM_NONE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v3, v1}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_NONE:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v1, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const-string v2, "Other Issues"

    const-string v4, "PROBLEM_OTHER_MSG"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v5, v2}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v1, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_OTHER_MSG:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v2, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const-string v4, "Sound is not clear"

    const-string v6, "PROBLEM_AUDIO_NOT_CLEAR"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v7, v4}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v2, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_AUDIO_NOT_CLEAR:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v4, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v6, 0x10

    const-string v8, "Audio lagging"

    const-string v9, "PROBLEM_AUDIO_LAGGING"

    const/4 v10, 0x3

    invoke-direct {v4, v9, v10, v6, v8}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v4, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_AUDIO_LAGGING:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v6, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v8, 0x40

    const-string v9, "Disconnect"

    const-string v11, "PROBLEM_DISCONNECT"

    const/4 v12, 0x4

    invoke-direct {v6, v11, v12, v8, v9}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v6, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_DISCONNECT:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v8, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v9, 0x80

    const-string v11, "No audio"

    const-string v13, "PROBLEM_NO_AUDIO"

    const/4 v14, 0x5

    invoke-direct {v8, v13, v14, v9, v11}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v8, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_NO_AUDIO:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v9, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v11, 0x200

    const-string v13, "Too quiet"

    const-string v15, "PROBLEM_AUDIO_STRENGTH"

    const/4 v14, 0x6

    invoke-direct {v9, v15, v14, v11, v13}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v9, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_AUDIO_STRENGTH:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v11, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v13, 0x400

    const-string v15, "Echo Noise"

    const-string v14, "PROBLEM_ECHO"

    const/4 v12, 0x7

    invoke-direct {v11, v14, v12, v13, v15}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v11, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_ECHO:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    new-instance v13, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v14, 0x800

    const-string v15, "Ear back delay"

    const-string v12, "PROBLEM_EAR_BACK_DELAY"

    const/16 v10, 0x8

    invoke-direct {v13, v12, v10, v14, v15}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v13, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_EAR_BACK_DELAY:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    const/16 v12, 0x9

    new-array v12, v12, [Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    aput-object v0, v12, v3

    aput-object v1, v12, v5

    aput-object v2, v12, v7

    const/4 v0, 0x3

    aput-object v4, v12, v0

    const/4 v0, 0x4

    aput-object v6, v12, v0

    const/4 v0, 0x5

    aput-object v8, v12, v0

    const/4 v0, 0x6

    aput-object v9, v12, v0

    const/4 v0, 0x7

    aput-object v11, v12, v0

    aput-object v13, v12, v10

    sput-object v12, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->$VALUES:[Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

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

    iput p3, p0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->value:I

    iput-object p4, p0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->desc:Ljava/lang/String;

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/type/AudioProblemFeedback;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->values()[Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->PROBLEM_NONE:Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/type/AudioProblemFeedback;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/type/AudioProblemFeedback;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->$VALUES:[Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/type/AudioProblemFeedback;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/type/AudioProblemFeedback;

    return-object v0
.end method
