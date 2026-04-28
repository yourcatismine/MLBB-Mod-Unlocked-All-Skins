.class public final enum Lcom/ss/bytertc/engine/type/FirstFrameSendState;
.super Ljava/lang/Enum;
.source "FirstFrameSendState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/type/FirstFrameSendState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/type/FirstFrameSendState;

.field public static final enum FIRST_FRAME_SEND_STATE_SENDING:Lcom/ss/bytertc/engine/type/FirstFrameSendState;

.field public static final enum FIRST_FRAME_SEND_STATE_SENT:Lcom/ss/bytertc/engine/type/FirstFrameSendState;

.field public static final enum FIRST_FRAME_SEND_STAT_END:Lcom/ss/bytertc/engine/type/FirstFrameSendState;


# instance fields
.field private state:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    const-string v1, "FIRST_FRAME_SEND_STATE_SENDING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/type/FirstFrameSendState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->FIRST_FRAME_SEND_STATE_SENDING:Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    new-instance v1, Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    const-string v3, "FIRST_FRAME_SEND_STATE_SENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/type/FirstFrameSendState;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->FIRST_FRAME_SEND_STATE_SENT:Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    new-instance v3, Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    const-string v5, "FIRST_FRAME_SEND_STAT_END"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/type/FirstFrameSendState;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->FIRST_FRAME_SEND_STAT_END:Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->$VALUES:[Lcom/ss/bytertc/engine/type/FirstFrameSendState;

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

    iput p3, p0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->state:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/type/FirstFrameSendState;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->values()[Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->value()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->FIRST_FRAME_SEND_STATE_SENDING:Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/type/FirstFrameSendState;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/type/FirstFrameSendState;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->$VALUES:[Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/type/FirstFrameSendState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/type/FirstFrameSendState;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/type/FirstFrameSendState;->state:I

    return v0
.end method
