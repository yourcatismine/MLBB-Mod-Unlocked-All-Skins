.class public final enum Lcom/ss/bytertc/engine/data/AudioFrameType;
.super Ljava/lang/Enum;
.source "AudioFrameType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/AudioFrameType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/AudioFrameType;

.field public static final enum FRAME_TYPE_PCM16:Lcom/ss/bytertc/engine/data/AudioFrameType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioFrameType;

    const-string v1, "FRAME_TYPE_PCM16"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/AudioFrameType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/AudioFrameType;->FRAME_TYPE_PCM16:Lcom/ss/bytertc/engine/data/AudioFrameType;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/ss/bytertc/engine/data/AudioFrameType;

    aput-object v0, v1, v2

    sput-object v1, Lcom/ss/bytertc/engine/data/AudioFrameType;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioFrameType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioFrameType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/AudioFrameType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/AudioFrameType;->values()[Lcom/ss/bytertc/engine/data/AudioFrameType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/AudioFrameType;->value()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/AudioFrameType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/AudioFrameType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/AudioFrameType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/AudioFrameType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioFrameType;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioFrameType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/AudioFrameType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/AudioFrameType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioFrameType;->FRAME_TYPE_PCM16:Lcom/ss/bytertc/engine/data/AudioFrameType;

    if-ne p0, v0, :cond_0

    const-string v0, "kFrameTypePCM16"

    goto :goto_0

    :cond_0
    const-string v0, "kFrameTypeUnknown"

    :goto_0
    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/AudioFrameType;->value:I

    return v0
.end method
