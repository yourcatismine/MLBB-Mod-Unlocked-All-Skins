.class public final enum Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;
.super Ljava/lang/Enum;
.source "AudioMixingDualMonoMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

.field public static final enum AUDIO_MIXING_DUAL_MONO_MODE_AUTO:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

.field public static final enum AUDIO_MIXING_DUAL_MONO_MODE_L:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

.field public static final enum AUDIO_MIXING_DUAL_MONO_MODE_MIX:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

.field public static final enum AUDIO_MIXING_DUAL_MONO_MODE_R:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    const-string v1, "AUDIO_MIXING_DUAL_MONO_MODE_AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->AUDIO_MIXING_DUAL_MONO_MODE_AUTO:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    new-instance v1, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    const-string v3, "AUDIO_MIXING_DUAL_MONO_MODE_L"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->AUDIO_MIXING_DUAL_MONO_MODE_L:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    new-instance v3, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    const-string v5, "AUDIO_MIXING_DUAL_MONO_MODE_R"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->AUDIO_MIXING_DUAL_MONO_MODE_R:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    new-instance v5, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    const-string v7, "AUDIO_MIXING_DUAL_MONO_MODE_MIX"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->AUDIO_MIXING_DUAL_MONO_MODE_MIX:Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->values()[Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode$1;->$SwitchMap$com$ss$bytertc$engine$data$AudioMixingDualMonoMode:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, "AUDIO_MIXING_DUAL_MONO_MODE_MIX"

    goto :goto_0

    :cond_1
    const-string v0, "AUDIO_MIXING_DUAL_MONO_MODE_R"

    goto :goto_0

    :cond_2
    const-string v0, "AUDIO_MIXING_DUAL_MONO_MODE_L"

    goto :goto_0

    :cond_3
    const-string v0, "AUDIO_MIXING_DUAL_MONO_MODE_AUTO"

    :goto_0
    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/AudioMixingDualMonoMode;->value:I

    return v0
.end method
