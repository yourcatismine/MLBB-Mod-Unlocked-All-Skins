.class public final enum Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VoiceReverbType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

.field public static final enum VOICE_REVERB_CONCERT:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

.field public static final enum VOICE_REVERB_ECHO:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

.field public static final enum VOICE_REVERB_ETHEREAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

.field public static final enum VOICE_REVERB_KTV:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

.field public static final enum VOICE_REVERB_ORIGINAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

.field public static final enum VOICE_REVERB_STUDIO:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const-string v1, "VOICE_REVERB_ORIGINAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_ORIGINAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const-string v3, "VOICE_REVERB_ECHO"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_ECHO:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    new-instance v3, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const-string v5, "VOICE_REVERB_CONCERT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_CONCERT:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    new-instance v5, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const-string v7, "VOICE_REVERB_ETHEREAL"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_ETHEREAL:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    new-instance v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const-string v9, "VOICE_REVERB_KTV"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_KTV:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    new-instance v9, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const-string v11, "VOICE_REVERB_STUDIO"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->VOICE_REVERB_STUDIO:Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->values()[Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/RTCEngine$VoiceReverbType;->value:I

    return v0
.end method
