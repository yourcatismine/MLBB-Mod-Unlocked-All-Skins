.class final enum Lorg/webrtc/RXVideoCodecStandard;
.super Ljava/lang/Enum;
.source "RXVideoCodecDesc.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/webrtc/RXVideoCodecStandard;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/webrtc/RXVideoCodecStandard;

.field public static final enum ByteVC1:Lorg/webrtc/RXVideoCodecStandard;

.field public static final enum H264:Lorg/webrtc/RXVideoCodecStandard;

.field public static final enum Unknown:Lorg/webrtc/RXVideoCodecStandard;

.field public static final enum VP8:Lorg/webrtc/RXVideoCodecStandard;

.field public static final enum VP9:Lorg/webrtc/RXVideoCodecStandard;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lorg/webrtc/RXVideoCodecStandard;

    const-string v1, "H264"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/webrtc/RXVideoCodecStandard;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/webrtc/RXVideoCodecStandard;->H264:Lorg/webrtc/RXVideoCodecStandard;

    new-instance v1, Lorg/webrtc/RXVideoCodecStandard;

    const-string v3, "ByteVC1"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lorg/webrtc/RXVideoCodecStandard;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/webrtc/RXVideoCodecStandard;->ByteVC1:Lorg/webrtc/RXVideoCodecStandard;

    new-instance v3, Lorg/webrtc/RXVideoCodecStandard;

    const-string v5, "Unknown"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lorg/webrtc/RXVideoCodecStandard;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lorg/webrtc/RXVideoCodecStandard;->Unknown:Lorg/webrtc/RXVideoCodecStandard;

    new-instance v5, Lorg/webrtc/RXVideoCodecStandard;

    const/16 v7, 0x8

    const-string v8, "VP8"

    const/4 v9, 0x3

    invoke-direct {v5, v8, v9, v7}, Lorg/webrtc/RXVideoCodecStandard;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lorg/webrtc/RXVideoCodecStandard;->VP8:Lorg/webrtc/RXVideoCodecStandard;

    new-instance v7, Lorg/webrtc/RXVideoCodecStandard;

    const/16 v8, 0x9

    const-string v10, "VP9"

    const/4 v11, 0x4

    invoke-direct {v7, v10, v11, v8}, Lorg/webrtc/RXVideoCodecStandard;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lorg/webrtc/RXVideoCodecStandard;->VP9:Lorg/webrtc/RXVideoCodecStandard;

    const/4 v8, 0x5

    new-array v8, v8, [Lorg/webrtc/RXVideoCodecStandard;

    aput-object v0, v8, v2

    aput-object v1, v8, v4

    aput-object v3, v8, v6

    aput-object v5, v8, v9

    aput-object v7, v8, v11

    sput-object v8, Lorg/webrtc/RXVideoCodecStandard;->$VALUES:[Lorg/webrtc/RXVideoCodecStandard;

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

    iput p3, p0, Lorg/webrtc/RXVideoCodecStandard;->value:I

    return-void
.end method

.method static fromValue(I)Lorg/webrtc/RXVideoCodecStandard;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    sget-object p0, Lorg/webrtc/RXVideoCodecStandard;->H264:Lorg/webrtc/RXVideoCodecStandard;

    return-object p0

    :cond_0
    sget-object p0, Lorg/webrtc/RXVideoCodecStandard;->ByteVC1:Lorg/webrtc/RXVideoCodecStandard;

    return-object p0

    :cond_1
    sget-object p0, Lorg/webrtc/RXVideoCodecStandard;->H264:Lorg/webrtc/RXVideoCodecStandard;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/webrtc/RXVideoCodecStandard;
    .locals 1

    const-class v0, Lorg/webrtc/RXVideoCodecStandard;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/webrtc/RXVideoCodecStandard;

    return-object p0
.end method

.method public static values()[Lorg/webrtc/RXVideoCodecStandard;
    .locals 1

    sget-object v0, Lorg/webrtc/RXVideoCodecStandard;->$VALUES:[Lorg/webrtc/RXVideoCodecStandard;

    invoke-virtual {v0}, [Lorg/webrtc/RXVideoCodecStandard;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/RXVideoCodecStandard;

    return-object v0
.end method


# virtual methods
.method mimeType()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lorg/webrtc/RXVideoCodecStandard;->value:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-string/jumbo v0, "video/avc"

    return-object v0

    :cond_0
    const-string/jumbo v0, "video/hevc"

    return-object v0
.end method

.method public toInt()I
    .locals 1

    iget v0, p0, Lorg/webrtc/RXVideoCodecStandard;->value:I

    return v0
.end method
