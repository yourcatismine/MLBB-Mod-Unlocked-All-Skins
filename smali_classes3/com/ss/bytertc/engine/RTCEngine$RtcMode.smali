.class public final enum Lcom/ss/bytertc/engine/RTCEngine$RtcMode;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RtcMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$RtcMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

.field public static final enum RTC_MODE_GENERAL:Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

.field public static final enum RTC_MODE_LOCAL_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$RtcMode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    const-string v1, "RTC_MODE_GENERAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->RTC_MODE_GENERAL:Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    const-string v3, "RTC_MODE_LOCAL_AUDIO"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->RTC_MODE_LOCAL_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$RtcMode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$RtcMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$RtcMode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/RTCEngine$RtcMode;->value:I

    return v0
.end method
