.class public final enum Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;
.super Ljava/lang/Enum;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RecordingErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

.field public static final enum RECORDING_ERROR_CODE_NOT_SUPPORT:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

.field public static final enum RECORDING_ERROR_CODE_NO_OTHER:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

.field public static final enum RECORDING_ERROR_CODE_NO_PERMISSION:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

.field public static final enum RECORDING_ERROR_CODE_OK:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    const-string v1, "RECORDING_ERROR_CODE_OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->RECORDING_ERROR_CODE_OK:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    const/4 v3, -0x1

    const-string v4, "RECORDING_ERROR_CODE_NO_PERMISSION"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->RECORDING_ERROR_CODE_NO_PERMISSION:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    new-instance v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    const/4 v4, -0x2

    const-string v6, "RECORDING_ERROR_CODE_NOT_SUPPORT"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->RECORDING_ERROR_CODE_NOT_SUPPORT:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    new-instance v4, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    const/4 v6, -0x3

    const-string v8, "RECORDING_ERROR_CODE_NO_OTHER"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->RECORDING_ERROR_CODE_NO_OTHER:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    aput-object v0, v6, v2

    aput-object v1, v6, v5

    aput-object v3, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RecordingErrorCode;->value:I

    return v0
.end method
