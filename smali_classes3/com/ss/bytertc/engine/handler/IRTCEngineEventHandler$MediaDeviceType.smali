.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceType;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaDeviceType"
.end annotation


# static fields
.field public static final MEDIA_DEVICE_TYPE_AUDIO_CAPTURE_DEVICE:I = 0x1

.field public static final MEDIA_DEVICE_TYPE_AUDIO_RENDER_DEVICE:I = 0x0

.field public static final MEDIA_DEVICE_TYPE_AUDIO_UNKNOWN:I = -0x1

.field public static final MEDIA_DEVICE_TYPE_SCREEN_AUDIO_CAPTURE_DEVICE:I = 0x5

.field public static final MEDIA_DEVICE_TYPE_SCREEN_VIDEO_CAPTURE_DEVICE:I = 0x4

.field public static final MEDIA_DEVICE_TYPE_VIDEO_CAPTURE_DEVICE:I = 0x3

.field public static final MEDIA_DEVICE_TYPE_VIDEO_RENDER_DEVICE:I = 0x2


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
