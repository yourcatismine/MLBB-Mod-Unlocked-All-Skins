.class public final enum Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;
.super Ljava/lang/Enum;
.source "ByteRTCStreamMixingType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

.field public static final enum STREAM_MIXING_BY_CLIENT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

.field public static final enum STREAM_MIXING_BY_SERVER:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    const-string v1, "STREAM_MIXING_BY_SERVER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->STREAM_MIXING_BY_SERVER:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    new-instance v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    const-string v3, "STREAM_MIXING_BY_CLIENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->STREAM_MIXING_BY_CLIENT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->$VALUES:[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->values()[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->$VALUES:[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingType:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, "STREAM_MIXING_BY_CLIENT"

    goto :goto_0

    :cond_1
    const-string v0, "STREAM_MIXING_BY_SERVER"

    :goto_0
    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingType;->value:I

    return v0
.end method
