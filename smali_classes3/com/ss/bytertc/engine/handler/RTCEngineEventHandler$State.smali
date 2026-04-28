.class final enum Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;
.super Ljava/lang/Enum;
.source "RTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

.field public static final enum IDLE:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

.field public static final enum IN_ROOM:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;->IDLE:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    new-instance v1, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    const-string v3, "IN_ROOM"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;->IN_ROOM:Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;->$VALUES:[Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;->$VALUES:[Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/RTCEngineEventHandler$State;

    return-object v0
.end method
