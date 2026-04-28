.class public final enum Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;
.super Ljava/lang/Enum;
.source "GlClearWorkaround.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/GlClearWorkaround;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WORKAROUND_STATUS"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

.field public static final enum kStatusDisable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

.field public static final enum kStatusEnable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

.field public static final enum kStatusUnknown:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    const-string v1, "kStatusUnknown"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusUnknown:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    new-instance v1, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    const-string v3, "kStatusEnable"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusEnable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    new-instance v3, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    const-string v5, "kStatusDisable"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->kStatusDisable:Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    const/4 v5, 0x3

    new-array v5, v5, [Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->$VALUES:[Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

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

.method public static valueOf(Ljava/lang/String;)Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;
    .locals 1

    const-class v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    return-object p0
.end method

.method public static values()[Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;
    .locals 1

    sget-object v0, Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->$VALUES:[Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    invoke-virtual {v0}, [Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/webrtc/GlClearWorkaround$WORKAROUND_STATUS;

    return-object v0
.end method
