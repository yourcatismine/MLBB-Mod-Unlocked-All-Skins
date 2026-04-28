.class public final enum Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;
.super Ljava/lang/Enum;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NetworkDetectionStartReturn"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

.field public static final enum NetworkDetectionStartReturnNotSupport:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

.field public static final enum NetworkDetectionStartReturnParamErr:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

.field public static final enum NetworkDetectionStartReturnStarted:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

.field public static final enum NetworkDetectionStartReturnStreaming:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

.field public static final enum NetworkDetectionStartReturnSuccess:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;


# instance fields
.field value:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    const-string v1, "NetworkDetectionStartReturnSuccess"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->NetworkDetectionStartReturnSuccess:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    const-string v3, "NetworkDetectionStartReturnParamErr"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->NetworkDetectionStartReturnParamErr:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    new-instance v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    const-string v5, "NetworkDetectionStartReturnStreaming"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->NetworkDetectionStartReturnStreaming:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    new-instance v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    const-string v7, "NetworkDetectionStartReturnStarted"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->NetworkDetectionStartReturnStarted:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    new-instance v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    const-string v9, "NetworkDetectionStartReturnNotSupport"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->NetworkDetectionStartReturnNotSupport:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$NetworkDetectionStartReturn;->value:I

    return v0
.end method
