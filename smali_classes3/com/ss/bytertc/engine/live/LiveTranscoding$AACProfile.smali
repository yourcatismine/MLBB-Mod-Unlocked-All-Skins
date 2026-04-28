.class public final enum Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;
.super Ljava/lang/Enum;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AACProfile"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

.field public static final enum AAC_PROFILE_HEV1:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

.field public static final enum AAC_PROFILE_HEV2:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

.field public static final enum AAC_PROFILE_LC:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

.field public static final enum AAC_PROFILE_MAIN:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;


# instance fields
.field private AacProfile:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    const-string v1, "LC"

    const-string v2, "AAC_PROFILE_LC"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AAC_PROFILE_LC:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    new-instance v1, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    const-string v2, "MAIN"

    const-string v4, "AAC_PROFILE_MAIN"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AAC_PROFILE_MAIN:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    new-instance v2, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    const-string v4, "HEv1"

    const-string v6, "AAC_PROFILE_HEV1"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AAC_PROFILE_HEV1:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    new-instance v4, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    const-string v6, "HEv2"

    const-string v8, "AAC_PROFILE_HEV2"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AAC_PROFILE_HEV2:Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    aput-object v0, v6, v3

    aput-object v1, v6, v5

    aput-object v2, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->$VALUES:[Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AacProfile:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->$VALUES:[Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$AACProfile;->AacProfile:Ljava/lang/String;

    return-object v0
.end method
