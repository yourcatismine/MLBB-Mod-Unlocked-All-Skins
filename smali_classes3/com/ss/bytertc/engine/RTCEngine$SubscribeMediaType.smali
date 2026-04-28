.class public final enum Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SubscribeMediaType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

.field public static final enum RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_AND_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

.field public static final enum RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

.field public static final enum RTC_SUBSCRIBE_MEDIA_TYPE_NONE:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

.field public static final enum RTC_SUBSCRIBE_MEDIA_TYPE_VIDEO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    const-string v1, "RTC_SUBSCRIBE_MEDIA_TYPE_NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_NONE:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    const-string v3, "RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_ONLY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    new-instance v3, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    const-string v5, "RTC_SUBSCRIBE_MEDIA_TYPE_VIDEO_ONLY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_VIDEO_ONLY:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    new-instance v5, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    const-string v7, "RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_AND_VIDEO"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->RTC_SUBSCRIBE_MEDIA_TYPE_AUDIO_AND_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$SubscribeMediaType;

    return-object v0
.end method
