.class public final enum Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;
.super Ljava/lang/Enum;
.source "LiveTranscoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoCodecType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

.field public static final enum VIDEO_CODEC_TYPE_BYTEVC1:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

.field public static final enum VIDEO_CODEC_TYPE_H264:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;


# instance fields
.field private videoCodecType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    const-string v1, "H264"

    const-string v2, "VIDEO_CODEC_TYPE_H264"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->VIDEO_CODEC_TYPE_H264:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    new-instance v1, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    const-string v2, "ByteVC1"

    const-string v4, "VIDEO_CODEC_TYPE_BYTEVC1"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->VIDEO_CODEC_TYPE_BYTEVC1:Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->$VALUES:[Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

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

    iput-object p3, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->videoCodecType:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->$VALUES:[Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/live/LiveTranscoding$VideoConfig$VideoCodecType;->videoCodecType:Ljava/lang/String;

    return-object v0
.end method
