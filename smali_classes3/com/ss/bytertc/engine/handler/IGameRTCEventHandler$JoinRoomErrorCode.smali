.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JoinRoomErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

.field public static final enum JOIN_ROOM_ERROR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

.field public static final enum JOIN_ROOM_FAILED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

.field public static final enum JOIN_ROOM_INVALID_TOKEN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

.field public static final enum JOIN_ROOM_SUCCESS:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    const-string v1, "JOIN_ROOM_SUCCESS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_SUCCESS:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    const/16 v3, -0x3e8

    const-string v4, "JOIN_ROOM_INVALID_TOKEN"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_INVALID_TOKEN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    new-instance v3, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    const/16 v4, -0x3e9

    const-string v6, "JOIN_ROOM_ERROR"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_ERROR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    new-instance v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    const/16 v6, -0x7d1

    const-string v8, "JOIN_ROOM_FAILED"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->JOIN_ROOM_FAILED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    aput-object v0, v6, v2

    aput-object v1, v6, v5

    aput-object v3, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$JoinRoomErrorCode;->value:I

    return v0
.end method
