.class public final enum Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;
.super Ljava/lang/Enum;
.source "VideoStreamDescription.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/VideoStreamDescription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoCodecType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

.field public static final enum CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

.field public static final enum CODEC_TYPE_BYTEVC1:Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

.field public static final enum CODEC_TYPE_H264:Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    const-string v1, "CODEC_TYPE_AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    new-instance v1, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    const-string v3, "CODEC_TYPE_H264"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->CODEC_TYPE_H264:Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    new-instance v3, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    const-string v5, "CODEC_TYPE_BYTEVC1"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->CODEC_TYPE_BYTEVC1:Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->$VALUES:[Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->value:I

    return-void
.end method

.method public static convertFromInt(I)Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->values()[Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->$VALUES:[Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->value:I

    return v0
.end method
