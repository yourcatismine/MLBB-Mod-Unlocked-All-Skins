.class public final enum Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;
.super Ljava/lang/Enum;
.source "IRTCASREngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RTCASRErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorAPPIDNull:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorAlreadyStarted:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorClusterNull:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorNetworkInterrupted:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorOperationDenied:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorTokenEmpty:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCASRErrorUserIdNull:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

.field public static final enum RTCErrorSignatureKeyEmpty:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v1, -0x1

    const-string v2, "RTCASRErrorNetworkInterrupted"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorNetworkInterrupted:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v2, -0x2

    const-string v4, "RTCASRErrorAlreadyStarted"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorAlreadyStarted:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v4, -0x3

    const-string v6, "RTCASRErrorTokenEmpty"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorTokenEmpty:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v4, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v6, -0x4

    const-string v8, "RTCErrorSignatureKeyEmpty"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCErrorSignatureKeyEmpty:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v6, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v8, -0x5

    const-string v10, "RTCASRErrorUserIdNull"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorUserIdNull:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v8, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v10, -0x6

    const-string v12, "RTCASRErrorAPPIDNull"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorAPPIDNull:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v10, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v12, -0x7

    const-string v14, "RTCASRErrorClusterNull"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorClusterNull:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    new-instance v12, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/4 v14, -0x8

    const-string v15, "RTCASRErrorOperationDenied"

    const/4 v13, 0x7

    invoke-direct {v12, v15, v13, v14}, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->RTCASRErrorOperationDenied:Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    const/16 v14, 0x8

    new-array v14, v14, [Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    aput-object v0, v14, v3

    aput-object v1, v14, v5

    aput-object v2, v14, v7

    aput-object v4, v14, v9

    aput-object v6, v14, v11

    const/4 v0, 0x5

    aput-object v8, v14, v0

    const/4 v0, 0x6

    aput-object v10, v14, v0

    aput-object v12, v14, v13

    sput-object v14, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IRTCASREngineEventHandler$RTCASRErrorCode;->value:I

    return v0
.end method
