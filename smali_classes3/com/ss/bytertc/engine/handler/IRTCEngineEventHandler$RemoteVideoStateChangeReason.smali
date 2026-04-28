.class public final enum Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;
.super Ljava/lang/Enum;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RemoteVideoStateChangeReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_INTERNAL:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_LOCAL_MUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_LOCAL_UNMUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_NETWORK_CONGESTION:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_NETWORK_RECOVERY:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_MUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_OFFLINE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

.field public static final enum REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_UNMUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v1, "REMOTE_VIDEO_STATE_CHANGE_REASON_INTERNAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_INTERNAL:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v3, "REMOTE_VIDEO_STATE_CHANGE_REASON_NETWORK_CONGESTION"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_NETWORK_CONGESTION:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v5, "REMOTE_VIDEO_STATE_CHANGE_REASON_NETWORK_RECOVERY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_NETWORK_RECOVERY:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v7, "REMOTE_VIDEO_STATE_CHANGE_REASON_LOCAL_MUTED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_LOCAL_MUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v9, "REMOTE_VIDEO_STATE_CHANGE_REASON_LOCAL_UNMUTED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_LOCAL_UNMUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v11, "REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_MUTED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_MUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v11, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v13, "REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_UNMUTED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_UNMUTED:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    new-instance v13, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const-string v15, "REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_OFFLINE"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->REMOTE_VIDEO_STATE_CHANGE_REASON_REMOTE_OFFLINE:Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    const/16 v15, 0x8

    new-array v15, v15, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    aput-object v0, v15, v2

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    const/4 v0, 0x6

    aput-object v11, v15, v0

    aput-object v13, v15, v14

    sput-object v15, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->$VALUES:[Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$RemoteVideoStateChangeReason;->value:I

    return v0
.end method
