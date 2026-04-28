.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UserLeaveReasonType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

.field public static final enum DROPPED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

.field public static final enum INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

.field public static final enum QUIT:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    const/4 v1, -0x1

    const-string v2, "INVALID"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    const-string v2, "QUIT"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->QUIT:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    const-string v5, "DROPPED"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->DROPPED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    aput-object v0, v5, v3

    aput-object v1, v5, v4

    aput-object v2, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$UserLeaveReasonType;->value:I

    return v0
.end method
