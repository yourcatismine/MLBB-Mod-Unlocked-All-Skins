.class public final enum Lorg/webrtc/VideoFrame$ColorSpace;
.super Ljava/lang/Enum;
.source "VideoFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/VideoFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ColorSpace"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/webrtc/VideoFrame$ColorSpace;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/webrtc/VideoFrame$ColorSpace;

.field public static final enum kUnknown:Lorg/webrtc/VideoFrame$ColorSpace;

.field public static final enum kYCbCrBT601FullRange:Lorg/webrtc/VideoFrame$ColorSpace;

.field public static final enum kYCbCrBT601LimitedRange:Lorg/webrtc/VideoFrame$ColorSpace;

.field public static final enum kYCbCrBT709FullRange:Lorg/webrtc/VideoFrame$ColorSpace;

.field public static final enum kYCbCrBT709LimitedRange:Lorg/webrtc/VideoFrame$ColorSpace;


# instance fields
.field private colorSpace:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lorg/webrtc/VideoFrame$ColorSpace;

    const-string v1, "kUnknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/webrtc/VideoFrame$ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/webrtc/VideoFrame$ColorSpace;->kUnknown:Lorg/webrtc/VideoFrame$ColorSpace;

    new-instance v1, Lorg/webrtc/VideoFrame$ColorSpace;

    const-string v3, "kYCbCrBT601LimitedRange"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lorg/webrtc/VideoFrame$ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/webrtc/VideoFrame$ColorSpace;->kYCbCrBT601LimitedRange:Lorg/webrtc/VideoFrame$ColorSpace;

    new-instance v3, Lorg/webrtc/VideoFrame$ColorSpace;

    const-string v5, "kYCbCrBT601FullRange"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lorg/webrtc/VideoFrame$ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lorg/webrtc/VideoFrame$ColorSpace;->kYCbCrBT601FullRange:Lorg/webrtc/VideoFrame$ColorSpace;

    new-instance v5, Lorg/webrtc/VideoFrame$ColorSpace;

    const-string v7, "kYCbCrBT709LimitedRange"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lorg/webrtc/VideoFrame$ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lorg/webrtc/VideoFrame$ColorSpace;->kYCbCrBT709LimitedRange:Lorg/webrtc/VideoFrame$ColorSpace;

    new-instance v7, Lorg/webrtc/VideoFrame$ColorSpace;

    const-string v9, "kYCbCrBT709FullRange"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lorg/webrtc/VideoFrame$ColorSpace;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lorg/webrtc/VideoFrame$ColorSpace;->kYCbCrBT709FullRange:Lorg/webrtc/VideoFrame$ColorSpace;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/webrtc/VideoFrame$ColorSpace;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lorg/webrtc/VideoFrame$ColorSpace;->$VALUES:[Lorg/webrtc/VideoFrame$ColorSpace;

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

    iput p3, p0, Lorg/webrtc/VideoFrame$ColorSpace;->colorSpace:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/webrtc/VideoFrame$ColorSpace;
    .locals 1

    const-class v0, Lorg/webrtc/VideoFrame$ColorSpace;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/webrtc/VideoFrame$ColorSpace;

    return-object p0
.end method

.method public static values()[Lorg/webrtc/VideoFrame$ColorSpace;
    .locals 1

    sget-object v0, Lorg/webrtc/VideoFrame$ColorSpace;->$VALUES:[Lorg/webrtc/VideoFrame$ColorSpace;

    invoke-virtual {v0}, [Lorg/webrtc/VideoFrame$ColorSpace;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/VideoFrame$ColorSpace;

    return-object v0
.end method


# virtual methods
.method public getColorSpace()I
    .locals 1

    iget v0, p0, Lorg/webrtc/VideoFrame$ColorSpace;->colorSpace:I

    return v0
.end method
