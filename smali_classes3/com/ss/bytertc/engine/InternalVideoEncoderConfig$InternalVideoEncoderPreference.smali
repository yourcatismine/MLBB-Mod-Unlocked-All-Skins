.class public final enum Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;
.super Ljava/lang/Enum;
.source "InternalVideoEncoderConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "InternalVideoEncoderPreference"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

.field public static final enum VIDEO_ENCODER_PREFERENCE_BALANCE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

.field public static final enum VIDEO_ENCODER_PREFERENCE_DISABLED:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

.field public static final enum VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

.field public static final enum VIDEO_ENCODER_PREFERENCE_MAINTAIN_QUALITY:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    const-string v1, "VIDEO_ENCODER_PREFERENCE_DISABLED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_DISABLED:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    new-instance v1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    const-string v3, "VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    new-instance v3, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    const-string v5, "VIDEO_ENCODER_PREFERENCE_MAINTAIN_QUALITY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_QUALITY:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    new-instance v5, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    const-string v7, "VIDEO_ENCODER_PREFERENCE_BALANCE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_BALANCE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->$VALUES:[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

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

    iput p3, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->$VALUES:[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    return-object v0
.end method


# virtual methods
.method public getIntValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->value:I

    return v0
.end method
