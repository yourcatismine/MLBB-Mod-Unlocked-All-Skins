.class public final enum Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;
.super Ljava/lang/Enum;
.source "GameRTCRoomConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/game/GameRTCRoomConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RoomType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

.field public static final enum RTC_ROOM_TEAM:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

.field public static final enum RTC_ROOM_WORLD:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    const-string v1, "RTC_ROOM_TEAM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->RTC_ROOM_TEAM:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    new-instance v1, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    const-string v3, "RTC_ROOM_WORLD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->RTC_ROOM_WORLD:Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->$VALUES:[Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->$VALUES:[Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/game/GameRTCRoomConfig$RoomType;->value:I

    return v0
.end method
