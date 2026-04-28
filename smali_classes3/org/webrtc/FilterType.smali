.class public final enum Lorg/webrtc/FilterType;
.super Ljava/lang/Enum;
.source "FilterType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/webrtc/FilterType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/webrtc/FilterType;

.field public static final enum Bicubic:Lorg/webrtc/FilterType;

.field public static final enum Bilinear:Lorg/webrtc/FilterType;

.field public static final enum Origin:Lorg/webrtc/FilterType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lorg/webrtc/FilterType;

    const/16 v1, 0x9

    const-string v2, "Origin"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/webrtc/FilterType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/webrtc/FilterType;->Origin:Lorg/webrtc/FilterType;

    new-instance v1, Lorg/webrtc/FilterType;

    const/16 v2, 0xa

    const-string v4, "Bilinear"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lorg/webrtc/FilterType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lorg/webrtc/FilterType;->Bilinear:Lorg/webrtc/FilterType;

    new-instance v2, Lorg/webrtc/FilterType;

    const/16 v4, 0xb

    const-string v6, "Bicubic"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lorg/webrtc/FilterType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lorg/webrtc/FilterType;->Bicubic:Lorg/webrtc/FilterType;

    const/4 v4, 0x3

    new-array v4, v4, [Lorg/webrtc/FilterType;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    sput-object v4, Lorg/webrtc/FilterType;->$VALUES:[Lorg/webrtc/FilterType;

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

    iput p3, p0, Lorg/webrtc/FilterType;->value:I

    return-void
.end method

.method public static fromValue(I)Lorg/webrtc/FilterType;
    .locals 1

    const/16 v0, 0xa

    if-eq p0, v0, :cond_1

    const/16 v0, 0xb

    if-eq p0, v0, :cond_0

    sget-object p0, Lorg/webrtc/FilterType;->Origin:Lorg/webrtc/FilterType;

    return-object p0

    :cond_0
    sget-object p0, Lorg/webrtc/FilterType;->Bicubic:Lorg/webrtc/FilterType;

    return-object p0

    :cond_1
    sget-object p0, Lorg/webrtc/FilterType;->Bilinear:Lorg/webrtc/FilterType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/webrtc/FilterType;
    .locals 1

    const-class v0, Lorg/webrtc/FilterType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/webrtc/FilterType;

    return-object p0
.end method

.method public static values()[Lorg/webrtc/FilterType;
    .locals 1

    sget-object v0, Lorg/webrtc/FilterType;->$VALUES:[Lorg/webrtc/FilterType;

    invoke-virtual {v0}, [Lorg/webrtc/FilterType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/FilterType;

    return-object v0
.end method


# virtual methods
.method public toInt()I
    .locals 1

    iget v0, p0, Lorg/webrtc/FilterType;->value:I

    return v0
.end method
