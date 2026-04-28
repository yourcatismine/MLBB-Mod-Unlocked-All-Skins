.class public final enum Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;
.super Ljava/lang/Enum;
.source "WebRtcAudioEarBack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EarBackType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

.field public static final enum hwEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

.field public static final enum openslesType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

.field public static final enum vivoEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

.field public static final enum xiaomiEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    const-string v1, "hwEarBackType"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->hwEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    new-instance v1, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    const-string/jumbo v3, "vivoEarBackType"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->vivoEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    new-instance v3, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    const-string/jumbo v5, "xiaomiEarBackType"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->xiaomiEarBackType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    new-instance v5, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    const-string v7, "openslesType"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->openslesType:Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->$VALUES:[Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;
    .locals 1

    const-class v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;
    .locals 1

    sget-object v0, Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->$VALUES:[Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    invoke-virtual {v0}, [Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/bae/webrtc/WebRtcAudioEarBack$EarBackType;

    return-object v0
.end method
