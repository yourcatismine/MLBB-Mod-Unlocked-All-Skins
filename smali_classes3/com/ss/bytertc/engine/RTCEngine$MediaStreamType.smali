.class public final enum Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;
.super Ljava/lang/Enum;
.source "RTCEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/RTCEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MediaStreamType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

.field public static final enum RTC_MEDIA_STREAM_TYPE_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

.field public static final enum RTC_MEDIA_STREAM_TYPE_BOTH:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

.field public static final enum RTC_MEDIA_STREAM_TYPE_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    const-string v1, "RTC_MEDIA_STREAM_TYPE_AUDIO"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->RTC_MEDIA_STREAM_TYPE_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    new-instance v1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    const-string v4, "RTC_MEDIA_STREAM_TYPE_VIDEO"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->RTC_MEDIA_STREAM_TYPE_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    new-instance v4, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    const-string v6, "RTC_MEDIA_STREAM_TYPE_BOTH"

    const/4 v7, 0x3

    invoke-direct {v4, v6, v5, v7}, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->RTC_MEDIA_STREAM_TYPE_BOTH:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    new-array v6, v7, [Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    aput-object v0, v6, v2

    aput-object v1, v6, v3

    aput-object v4, v6, v5

    sput-object v6, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->value:I

    return-void
.end method

.method public static valueOf(I)Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    sget-object p0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->RTC_MEDIA_STREAM_TYPE_BOTH:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    return-object p0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->RTC_MEDIA_STREAM_TYPE_VIDEO:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    return-object p0

    :cond_2
    sget-object p0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->RTC_MEDIA_STREAM_TYPE_AUDIO:Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->$VALUES:[Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/RTCEngine$MediaStreamType;

    return-object v0
.end method
