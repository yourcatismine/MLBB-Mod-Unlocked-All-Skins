.class final Lorg/webrtc/ScreenCaptureAndroidManager$HOLDER;
.super Ljava/lang/Object;
.source "ScreenCaptureAndroidManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/ScreenCaptureAndroidManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HOLDER"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/webrtc/ScreenCaptureAndroidManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/webrtc/ScreenCaptureAndroidManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/webrtc/ScreenCaptureAndroidManager;-><init>(Lorg/webrtc/ScreenCaptureAndroidManager$1;)V

    sput-object v0, Lorg/webrtc/ScreenCaptureAndroidManager$HOLDER;->INSTANCE:Lorg/webrtc/ScreenCaptureAndroidManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lorg/webrtc/ScreenCaptureAndroidManager;
    .locals 1

    sget-object v0, Lorg/webrtc/ScreenCaptureAndroidManager$HOLDER;->INSTANCE:Lorg/webrtc/ScreenCaptureAndroidManager;

    return-object v0
.end method
