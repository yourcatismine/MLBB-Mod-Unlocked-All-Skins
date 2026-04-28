.class public final enum Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;
.super Ljava/lang/Enum;
.source "ForwardStreamStateInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ForwardStreamState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

.field public static final enum FORWARD_STREAM_STATE_FAILURE:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

.field public static final enum FORWARD_STREAM_STATE_IDLE:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

.field public static final enum FORWARD_STREAM_STATE_SUCCESS:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    const-string v1, "FORWARD_STREAM_STATE_IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->FORWARD_STREAM_STATE_IDLE:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    new-instance v1, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    const-string v3, "FORWARD_STREAM_STATE_SUCCESS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->FORWARD_STREAM_STATE_SUCCESS:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    new-instance v3, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    const-string v5, "FORWARD_STREAM_STATE_FAILURE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->FORWARD_STREAM_STATE_FAILURE:Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->$VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->values()[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->$VALUES:[Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/ForwardStreamStateInfo$ForwardStreamState;->value:I

    return v0
.end method
