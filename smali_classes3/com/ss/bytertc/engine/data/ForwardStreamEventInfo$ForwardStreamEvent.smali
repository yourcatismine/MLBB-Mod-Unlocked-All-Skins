.class public final enum Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;
.super Ljava/lang/Enum;
.source "ForwardStreamEventInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ForwardStreamEvent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

.field public static final enum FORWARD_STREAM_EVENT_CONNECTED:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

.field public static final enum FORWARD_STREAM_EVENT_DISCONNECTED:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

.field public static final enum FORWARD_STREAM_EVENT_DST_ROOM_UPDATED:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

.field public static final enum FORWARD_STREAM_EVENT_INTERRUPT:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

.field public static final enum FORWARD_STREAM_EVENT_UN_EXPECT_API_CALL:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    const-string v1, "FORWARD_STREAM_EVENT_DISCONNECTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->FORWARD_STREAM_EVENT_DISCONNECTED:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    new-instance v1, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    const-string v3, "FORWARD_STREAM_EVENT_CONNECTED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->FORWARD_STREAM_EVENT_CONNECTED:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    new-instance v3, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    const-string v5, "FORWARD_STREAM_EVENT_INTERRUPT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->FORWARD_STREAM_EVENT_INTERRUPT:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    new-instance v5, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    const-string v7, "FORWARD_STREAM_EVENT_DST_ROOM_UPDATED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->FORWARD_STREAM_EVENT_DST_ROOM_UPDATED:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    new-instance v7, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    const-string v9, "FORWARD_STREAM_EVENT_UN_EXPECT_API_CALL"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->FORWARD_STREAM_EVENT_UN_EXPECT_API_CALL:Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->$VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->values()[Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->$VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/ForwardStreamEventInfo$ForwardStreamEvent;->value:I

    return v0
.end method
