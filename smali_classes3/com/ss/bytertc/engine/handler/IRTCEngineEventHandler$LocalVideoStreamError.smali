.class public final enum Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;
.super Ljava/lang/Enum;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LocalVideoStreamError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_CAPTURE_FAILURE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_DEVICE_BUSY:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_DEVICE_DISCONNECTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_DEVICE_NOT_FOUND:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_DEVICE_NO_PERMISSION:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_ENCODE_FAILURE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_FAILURE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

.field public static final enum LOCAL_VIDEO_STREAM_ERROR_OK:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v1, "LOCAL_VIDEO_STREAM_ERROR_OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_OK:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v3, "LOCAL_VIDEO_STREAM_ERROR_FAILURE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_FAILURE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v5, "LOCAL_VIDEO_STREAM_ERROR_DEVICE_NO_PERMISSION"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_DEVICE_NO_PERMISSION:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v7, "LOCAL_VIDEO_STREAM_ERROR_DEVICE_BUSY"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_DEVICE_BUSY:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v9, "LOCAL_VIDEO_STREAM_ERROR_DEVICE_NOT_FOUND"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_DEVICE_NOT_FOUND:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v11, "LOCAL_VIDEO_STREAM_ERROR_CAPTURE_FAILURE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_CAPTURE_FAILURE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v11, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v13, "LOCAL_VIDEO_STREAM_ERROR_ENCODE_FAILURE"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_ENCODE_FAILURE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    new-instance v13, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const-string v15, "LOCAL_VIDEO_STREAM_ERROR_DEVICE_DISCONNECTED"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->LOCAL_VIDEO_STREAM_ERROR_DEVICE_DISCONNECTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    const/16 v15, 0x8

    new-array v15, v15, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    aput-object v0, v15, v2

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    const/4 v0, 0x6

    aput-object v11, v15, v0

    aput-object v13, v15, v14

    sput-object v15, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$LocalVideoStreamError;->value:I

    return v0
.end method
