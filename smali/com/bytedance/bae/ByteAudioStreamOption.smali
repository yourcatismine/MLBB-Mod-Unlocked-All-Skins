.class public Lcom/bytedance/bae/ByteAudioStreamOption;
.super Ljava/lang/Object;
.source "ByteAudioStreamOption.java"


# static fields
.field public static final AuxAudioTrack:I = 0x4e29

.field public static final AuxDuration:I = 0x4e26

.field public static final AuxLoopCount:I = 0x4e28

.field public static final AuxMix2Input:I = 0x4e21

.field public static final AuxMix2InputGain:I = 0x4e23

.field public static final AuxMix2Output:I = 0x4e22

.field public static final AuxMix2OutputGain:I = 0x4e24

.field public static final AuxMute:I = 0x4e27

.field public static final AuxPosition:I = 0x4e25

.field public static final AuxStreamType:I = 0x4e20

.field public static final EngineOptCurrentAudioRoute:I = 0x2

.field public static final EngineOptEarBackSupport:I = 0xe

.field public static final InputEnableLoudnorm:I = 0x2716

.field public static final InputEnableSamrtMix:I = 0x2715

.field public static final InputMixWithAux:I = 0x2711

.field public static final InputMixWithPlayout:I = 0x2712


# instance fields
.field private key:I

.field private value:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Lcom/bytedance/bae/ByteAudioStreamOption;
    .locals 1

    new-instance v0, Lcom/bytedance/bae/ByteAudioStreamOption;

    invoke-direct {v0}, Lcom/bytedance/bae/ByteAudioStreamOption;-><init>()V

    return-object v0
.end method


# virtual methods
.method public boolValue(I)Z
    .locals 0

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->value:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public floatValue(I)Ljava/lang/Float;
    .locals 0

    const/high16 p1, 0x7fc00000    # Float.NaN

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->key:I

    return v0
.end method

.method public intValue(I)I
    .locals 0

    iget-object p1, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->value:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public longValue(I)Ljava/lang/Long;
    .locals 2

    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public nativeSetValue(II)V
    .locals 1

    const/16 v0, 0x4e20

    if-eq p1, v0, :cond_3

    const/16 v0, 0x4e23

    if-eq p1, v0, :cond_3

    const/16 v0, 0x4e24

    if-eq p1, v0, :cond_3

    const/16 v0, 0x4e25

    if-eq p1, v0, :cond_3

    const/16 v0, 0x4e26

    if-eq p1, v0, :cond_3

    const/16 v0, 0x4e28

    if-eq p1, v0, :cond_3

    const/16 v0, 0x4e29

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/16 v0, 0x2711

    if-eq p1, v0, :cond_1

    const/16 v0, 0x2712

    if-eq p1, v0, :cond_1

    const/16 v0, 0x4e21

    if-eq p1, v0, :cond_1

    const/16 v0, 0x4e22

    if-eq p1, v0, :cond_1

    const/16 v0, 0x4e27

    if-eq p1, v0, :cond_1

    const/16 v0, 0xe

    if-ne p1, v0, :cond_4

    :cond_1
    if-eqz p2, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/bae/ByteAudioStreamOption;->setValue(ILjava/lang/Boolean;)V

    goto :goto_2

    :cond_3
    :goto_1
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/bae/ByteAudioStreamOption;->setValue(ILjava/lang/Integer;)V

    :cond_4
    :goto_2
    return-void
.end method

.method public setValue(ILjava/lang/Boolean;)V
    .locals 0

    iput-object p2, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->value:Ljava/lang/Object;

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->key:I

    return-void
.end method

.method public setValue(ILjava/lang/Float;)V
    .locals 0

    return-void
.end method

.method public setValue(ILjava/lang/Integer;)V
    .locals 0

    iput-object p2, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->value:Ljava/lang/Object;

    iput p1, p0, Lcom/bytedance/bae/ByteAudioStreamOption;->key:I

    return-void
.end method

.method public setValue(ILjava/lang/Long;)V
    .locals 0

    return-void
.end method
