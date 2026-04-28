.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RoomWarnCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

.field public static final enum ROOM_WARN_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

.field public static final enum ROOM_WARN_INVALID_EXPECT_MS_ADDR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

.field public static final enum ROOM_WARN_PUBLISH_STREAM_FAILED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

.field public static final enum ROOM_WARN_SUBSCRIBE_STREAM_FAILED_404:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

.field public static final enum ROOM_WARN_SUBSCRIBE_STREAM_FAILED_5XX:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    const/4 v1, -0x1

    const-string v2, "ROOM_WARN_INVALID"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    const/16 v2, -0x7d2

    const-string v4, "ROOM_WARN_PUBLISH_STREAM_FAILED"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_PUBLISH_STREAM_FAILED:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    const/16 v4, -0x7d3

    const-string v6, "ROOM_WARN_SUBSCRIBE_STREAM_FAILED_404"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_SUBSCRIBE_STREAM_FAILED_404:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    new-instance v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    const/16 v6, -0x7d4

    const-string v8, "ROOM_WARN_SUBSCRIBE_STREAM_FAILED_5XX"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_SUBSCRIBE_STREAM_FAILED_5XX:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    new-instance v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    const/16 v8, -0x7d7

    const-string v10, "ROOM_WARN_INVALID_EXPECT_MS_ADDR"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->ROOM_WARN_INVALID_EXPECT_MS_ADDR:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    const/4 v8, 0x5

    new-array v8, v8, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    sput-object v8, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$RoomWarnCode;->value:I

    return v0
.end method
