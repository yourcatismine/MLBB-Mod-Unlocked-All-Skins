.class public final enum Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;
.super Ljava/lang/Enum;
.source "InternalVideoEncoderConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "InternalVideoEncoderScaleMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

.field public static final enum VIDEO_STREAM_SCALE_FIT_WITH_CROPPING:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

.field public static final enum VIDEO_STREAM_SCALE_FIT_WITH_FILLING:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

.field public static final enum VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

.field public static final enum VIDEO_STREAM_SCALE_MODE_STRETCH:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    const-string v1, "VIDEO_STREAM_SCALE_MODE_AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    new-instance v1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    const-string v3, "VIDEO_STREAM_SCALE_MODE_STRETCH"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_STRETCH:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    new-instance v3, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    const-string v5, "VIDEO_STREAM_SCALE_FIT_WITH_CROPPING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_FIT_WITH_CROPPING:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    new-instance v5, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    const-string v7, "VIDEO_STREAM_SCALE_FIT_WITH_FILLING"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_FIT_WITH_FILLING:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->$VALUES:[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->$VALUES:[Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    return-object v0
.end method


# virtual methods
.method getIntValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->value:I

    return v0
.end method
