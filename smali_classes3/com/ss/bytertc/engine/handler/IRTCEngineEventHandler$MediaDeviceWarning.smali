.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceWarning;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaDeviceWarning"
.end annotation


# static fields
.field public static final MEDIA_DEVICE_WARNING_ANDROID_SYS_SILENCE:I = 0x3

.field public static final MEDIA_DEVICE_WARNING_ANDROID_SYS_SILENCE_DISAPPEAR:I = 0x4

.field public static final MEDIA_DEVICE_WARNING_CAPTURE_DETECT_HOWLING:I = 0x10

.field public static final MEDIA_DEVICE_WARNING_CAPTURE_DETECT_SILENCE:I = 0xe

.field public static final MEDIA_DEVICE_WARNING_CAPTURE_DETECT_SILENCE_DISAPPEAR:I = 0xf

.field public static final MEDIA_DEVICE_WARNING_CAPTURE_SILENCE:I = 0x2

.field public static final MEDIA_DEVICE_WARNING_DETECT_CLIPPING:I = 0xa

.field public static final MEDIA_DEVICE_WARNING_DETECT_INSERT_SILENCE:I = 0xd

.field public static final MEDIA_DEVICE_WARNING_DETECT_LEAK_ECHO:I = 0xb

.field public static final MEDIA_DEVICE_WARNING_DETECT_LOW_SNR:I = 0xc

.field public static final MEDIA_DEVICE_WARNING_OK:I = 0x0

.field public static final MEDIA_DEVICE_WARNING_OPERATION_DENIED:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
