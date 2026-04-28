.class public final enum Lcom/ss/bytertc/engine/type/ConnectionState;
.super Ljava/lang/Enum;
.source "ConnectionState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/type/ConnectionState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/type/ConnectionState;

.field public static final enum CONNECTION_STATE_CONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

.field public static final enum CONNECTION_STATE_CONNECTING:Lcom/ss/bytertc/engine/type/ConnectionState;

.field public static final enum CONNECTION_STATE_DISCONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

.field public static final enum CONNECTION_STATE_LOST:Lcom/ss/bytertc/engine/type/ConnectionState;

.field public static final enum CONNECTION_STATE_RECONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

.field public static final enum CONNECTION_STATE_RECONNECTING:Lcom/ss/bytertc/engine/type/ConnectionState;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lcom/ss/bytertc/engine/type/ConnectionState;

    const-string v1, "CONNECTION_STATE_DISCONNECTED"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/ss/bytertc/engine/type/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_DISCONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

    new-instance v1, Lcom/ss/bytertc/engine/type/ConnectionState;

    const-string v4, "CONNECTION_STATE_CONNECTING"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lcom/ss/bytertc/engine/type/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_CONNECTING:Lcom/ss/bytertc/engine/type/ConnectionState;

    new-instance v4, Lcom/ss/bytertc/engine/type/ConnectionState;

    const-string v6, "CONNECTION_STATE_CONNECTED"

    const/4 v7, 0x3

    invoke-direct {v4, v6, v5, v7}, Lcom/ss/bytertc/engine/type/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_CONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

    new-instance v6, Lcom/ss/bytertc/engine/type/ConnectionState;

    const-string v8, "CONNECTION_STATE_RECONNECTING"

    const/4 v9, 0x4

    invoke-direct {v6, v8, v7, v9}, Lcom/ss/bytertc/engine/type/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_RECONNECTING:Lcom/ss/bytertc/engine/type/ConnectionState;

    new-instance v8, Lcom/ss/bytertc/engine/type/ConnectionState;

    const-string v10, "CONNECTION_STATE_RECONNECTED"

    const/4 v11, 0x5

    invoke-direct {v8, v10, v9, v11}, Lcom/ss/bytertc/engine/type/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_RECONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

    new-instance v10, Lcom/ss/bytertc/engine/type/ConnectionState;

    const-string v12, "CONNECTION_STATE_LOST"

    const/4 v13, 0x6

    invoke-direct {v10, v12, v11, v13}, Lcom/ss/bytertc/engine/type/ConnectionState;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_LOST:Lcom/ss/bytertc/engine/type/ConnectionState;

    new-array v12, v13, [Lcom/ss/bytertc/engine/type/ConnectionState;

    aput-object v0, v12, v2

    aput-object v1, v12, v3

    aput-object v4, v12, v5

    aput-object v6, v12, v7

    aput-object v8, v12, v9

    aput-object v10, v12, v11

    sput-object v12, Lcom/ss/bytertc/engine/type/ConnectionState;->$VALUES:[Lcom/ss/bytertc/engine/type/ConnectionState;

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

    iput p3, p0, Lcom/ss/bytertc/engine/type/ConnectionState;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/type/ConnectionState;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/type/ConnectionState;->values()[Lcom/ss/bytertc/engine/type/ConnectionState;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/type/ConnectionState;->getValue()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/type/ConnectionState;->CONNECTION_STATE_DISCONNECTED:Lcom/ss/bytertc/engine/type/ConnectionState;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/type/ConnectionState;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/type/ConnectionState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/type/ConnectionState;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/type/ConnectionState;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/type/ConnectionState;->$VALUES:[Lcom/ss/bytertc/engine/type/ConnectionState;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/type/ConnectionState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/type/ConnectionState;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/type/ConnectionState;->value:I

    return v0
.end method
