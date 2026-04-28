.class public final enum Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;
.super Ljava/lang/Enum;
.source "ForwardStreamStateInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ForwardStreamError"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

.field public static final enum FORWARD_STREAM_ERROR_INVALID_ARGUMENT:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

.field public static final enum FORWARD_STREAM_ERROR_INVALID_TOKEN:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

.field public static final enum FORWARD_STREAM_ERROR_NOT_SUPPORT:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

.field public static final enum FORWARD_STREAM_ERROR_OK:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

.field public static final enum FORWARD_STREAM_ERROR_REMOTE_KICKED:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

.field public static final enum FORWARD_STREAM_ERROR_RESPONSE:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const-string v1, "FORWARD_STREAM_ERROR_OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->FORWARD_STREAM_ERROR_OK:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    new-instance v1, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const/16 v3, 0x4b1

    const-string v4, "FORWARD_STREAM_ERROR_INVALID_ARGUMENT"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->FORWARD_STREAM_ERROR_INVALID_ARGUMENT:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    new-instance v3, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const/16 v4, 0x4b2

    const-string v6, "FORWARD_STREAM_ERROR_INVALID_TOKEN"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->FORWARD_STREAM_ERROR_INVALID_TOKEN:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    new-instance v4, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const/16 v6, 0x4b3

    const-string v8, "FORWARD_STREAM_ERROR_RESPONSE"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->FORWARD_STREAM_ERROR_RESPONSE:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    new-instance v6, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const/16 v8, 0x4b4

    const-string v10, "FORWARD_STREAM_ERROR_REMOTE_KICKED"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->FORWARD_STREAM_ERROR_REMOTE_KICKED:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    new-instance v8, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const/16 v10, 0x4b5

    const-string v12, "FORWARD_STREAM_ERROR_NOT_SUPPORT"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->FORWARD_STREAM_ERROR_NOT_SUPPORT:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    const/4 v10, 0x6

    new-array v10, v10, [Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    aput-object v0, v10, v2

    aput-object v1, v10, v5

    aput-object v3, v10, v7

    aput-object v4, v10, v9

    aput-object v6, v10, v11

    aput-object v8, v10, v13

    sput-object v10, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->$VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->values()[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->$VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamError;->value:I

    return v0
.end method
