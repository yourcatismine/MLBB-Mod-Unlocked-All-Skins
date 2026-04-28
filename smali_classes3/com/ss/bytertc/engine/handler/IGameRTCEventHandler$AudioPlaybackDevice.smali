.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AudioPlaybackDevice"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

.field public static final enum EARPIECE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

.field public static final enum HEADSET:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

.field public static final enum HEADSET_BLUETOOTH:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

.field public static final enum HEADSET_USB:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

.field public static final enum INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

.field public static final enum SPEAKERPHONE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const/4 v1, -0x1

    const-string v2, "INVALID"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const-string v2, "HEADSET"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->HEADSET:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const-string v5, "EARPIECE"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v6}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->EARPIECE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    new-instance v5, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const-string v7, "SPEAKERPHONE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->SPEAKERPHONE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    new-instance v7, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const-string v9, "HEADSET_BLUETOOTH"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->HEADSET_BLUETOOTH:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    new-instance v9, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const-string v11, "HEADSET_USB"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->HEADSET_USB:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    const/4 v11, 0x6

    new-array v11, v11, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    aput-object v0, v11, v3

    aput-object v1, v11, v4

    aput-object v2, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->value:I

    return-void
.end method

.method public static fromInt(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0

    :cond_0
    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->HEADSET_USB:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->HEADSET_BLUETOOTH:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0

    :cond_2
    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->SPEAKERPHONE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0

    :cond_3
    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->EARPIECE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0

    :cond_4
    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->HEADSET:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioPlaybackDevice;->value:I

    return v0
.end method
