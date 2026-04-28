.class public final enum Lorg/webrtc/VideoEncoder$BitrateMode;
.super Ljava/lang/Enum;
.source "VideoEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BitrateMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/webrtc/VideoEncoder$BitrateMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/webrtc/VideoEncoder$BitrateMode;

.field public static final enum AUTO:Lorg/webrtc/VideoEncoder$BitrateMode;

.field public static final enum CBR:Lorg/webrtc/VideoEncoder$BitrateMode;

.field public static final enum VBR:Lorg/webrtc/VideoEncoder$BitrateMode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lorg/webrtc/VideoEncoder$BitrateMode;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/webrtc/VideoEncoder$BitrateMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/webrtc/VideoEncoder$BitrateMode;->AUTO:Lorg/webrtc/VideoEncoder$BitrateMode;

    new-instance v1, Lorg/webrtc/VideoEncoder$BitrateMode;

    const-string v3, "VBR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lorg/webrtc/VideoEncoder$BitrateMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/webrtc/VideoEncoder$BitrateMode;->VBR:Lorg/webrtc/VideoEncoder$BitrateMode;

    new-instance v3, Lorg/webrtc/VideoEncoder$BitrateMode;

    const-string v5, "CBR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lorg/webrtc/VideoEncoder$BitrateMode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lorg/webrtc/VideoEncoder$BitrateMode;->CBR:Lorg/webrtc/VideoEncoder$BitrateMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/webrtc/VideoEncoder$BitrateMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lorg/webrtc/VideoEncoder$BitrateMode;->$VALUES:[Lorg/webrtc/VideoEncoder$BitrateMode;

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

    iput p3, p0, Lorg/webrtc/VideoEncoder$BitrateMode;->value:I

    return-void
.end method

.method static fromValue(I)Lorg/webrtc/VideoEncoder$BitrateMode;
    .locals 1

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    sget-object p0, Lorg/webrtc/VideoEncoder$BitrateMode;->AUTO:Lorg/webrtc/VideoEncoder$BitrateMode;

    return-object p0

    :cond_0
    sget-object p0, Lorg/webrtc/VideoEncoder$BitrateMode;->CBR:Lorg/webrtc/VideoEncoder$BitrateMode;

    return-object p0

    :cond_1
    sget-object p0, Lorg/webrtc/VideoEncoder$BitrateMode;->VBR:Lorg/webrtc/VideoEncoder$BitrateMode;

    return-object p0

    :cond_2
    sget-object p0, Lorg/webrtc/VideoEncoder$BitrateMode;->AUTO:Lorg/webrtc/VideoEncoder$BitrateMode;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/webrtc/VideoEncoder$BitrateMode;
    .locals 1

    const-class v0, Lorg/webrtc/VideoEncoder$BitrateMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/webrtc/VideoEncoder$BitrateMode;

    return-object p0
.end method

.method public static values()[Lorg/webrtc/VideoEncoder$BitrateMode;
    .locals 1

    sget-object v0, Lorg/webrtc/VideoEncoder$BitrateMode;->$VALUES:[Lorg/webrtc/VideoEncoder$BitrateMode;

    invoke-virtual {v0}, [Lorg/webrtc/VideoEncoder$BitrateMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/VideoEncoder$BitrateMode;

    return-object v0
.end method
