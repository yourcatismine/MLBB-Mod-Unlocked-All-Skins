.class public final enum Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConnectionState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

.field public static final enum CONNECTION_START:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

.field public static final enum CONNECTION_STATE_CONNECTED:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

.field public static final enum CONNECTION_STATE_CONNECTING:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

.field public static final enum CONNECTION_STATE_DISCONNECTED:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

.field public static final enum CONNECTION_STATE_RECONNECTED:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

.field public static final enum CONNECTION_STATE_RECONNECTING:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const-string v1, "CONNECTION_START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->CONNECTION_START:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const-string v3, "CONNECTION_STATE_DISCONNECTED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->CONNECTION_STATE_DISCONNECTED:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    new-instance v3, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const-string v5, "CONNECTION_STATE_CONNECTING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->CONNECTION_STATE_CONNECTING:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    new-instance v5, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const-string v7, "CONNECTION_STATE_CONNECTED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->CONNECTION_STATE_CONNECTED:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    new-instance v7, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const-string v9, "CONNECTION_STATE_RECONNECTING"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->CONNECTION_STATE_RECONNECTING:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    new-instance v9, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const-string v11, "CONNECTION_STATE_RECONNECTED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->CONNECTION_STATE_RECONNECTED:Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$ConnectionState;

    return-object v0
.end method
