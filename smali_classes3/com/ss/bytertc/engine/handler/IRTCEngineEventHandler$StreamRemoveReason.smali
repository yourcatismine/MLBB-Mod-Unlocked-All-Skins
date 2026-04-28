.class public final enum Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;
.super Ljava/lang/Enum;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StreamRemoveReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

.field public static final enum STREAM_REMOVE_REASON_CLIENT_DISCONNECTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

.field public static final enum STREAM_REMOVE_REASON_KEEP_LIVE_FAILED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

.field public static final enum STREAM_REMOVE_REASON_OTHER:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

.field public static final enum STREAM_REMOVE_REASON_PUBLISH_FAILED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

.field public static final enum STREAM_REMOVE_REASON_REPUBLISH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

.field public static final enum STREAM_REMOVE_REASON_UNPUBLISH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const-string v1, "STREAM_REMOVE_REASON_UNPUBLISH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->STREAM_REMOVE_REASON_UNPUBLISH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const-string v3, "STREAM_REMOVE_REASON_PUBLISH_FAILED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->STREAM_REMOVE_REASON_PUBLISH_FAILED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    new-instance v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const-string v5, "STREAM_REMOVE_REASON_KEEP_LIVE_FAILED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->STREAM_REMOVE_REASON_KEEP_LIVE_FAILED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    new-instance v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const-string v7, "STREAM_REMOVE_REASON_CLIENT_DISCONNECTED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->STREAM_REMOVE_REASON_CLIENT_DISCONNECTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    new-instance v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const-string v9, "STREAM_REMOVE_REASON_REPUBLISH"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->STREAM_REMOVE_REASON_REPUBLISH:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    new-instance v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const-string v11, "STREAM_REMOVE_REASON_OTHER"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->STREAM_REMOVE_REASON_OTHER:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$StreamRemoveReason;->value:I

    return v0
.end method
