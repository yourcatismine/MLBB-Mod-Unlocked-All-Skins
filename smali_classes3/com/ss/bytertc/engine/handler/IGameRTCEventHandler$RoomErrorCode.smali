.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RoomErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

.field public static final enum ROOM_ERROR_DUPLICATE_LOGIN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

.field public static final enum ROOM_ERROR_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

.field public static final enum ROOM_ERROR_NO_PUBLISH_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

.field public static final enum ROOM_ERROR_NO_SUBSCRIBE_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    const/4 v1, -0x1

    const-string v2, "ROOM_ERROR_INVALID"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    const/16 v2, -0x3ea

    const-string v4, "ROOM_ERROR_NO_PUBLISH_PERMISSION"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_NO_PUBLISH_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    const/16 v4, -0x3eb

    const-string v6, "ROOM_ERROR_NO_SUBSCRIBE_PERMISSION"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_NO_SUBSCRIBE_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    new-instance v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    const/16 v6, -0x3ec

    const-string v8, "ROOM_ERROR_DUPLICATE_LOGIN"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->ROOM_ERROR_DUPLICATE_LOGIN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    const/4 v6, 0x4

    new-array v6, v6, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    aput-object v0, v6, v3

    aput-object v1, v6, v5

    aput-object v2, v6, v7

    aput-object v4, v6, v9

    sput-object v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomErrorCode;->value:I

    return v0
.end method
