.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceError;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaDeviceError"
.end annotation


# static fields
.field public static final MEDIA_DEVICE_ERROR_DEVICEBUSY:I = 0x2

.field public static final MEDIA_DEVICE_ERROR_DEVICEDISCONNECTED:I = 0x5

.field public static final MEDIA_DEVICE_ERROR_DEVICEFAILURE:I = 0x3

.field public static final MEDIA_DEVICE_ERROR_DEVICENOCALLBACK:I = 0x6

.field public static final MEDIA_DEVICE_ERROR_DEVICENOTFOUND:I = 0x4

.field public static final MEDIA_DEVICE_ERROR_NOPERMISSION:I = 0x1

.field public static final MEDIA_DEVICE_ERROR_OK:I = 0x0

.field public static final MEDIA_DEVICE_ERROR_UNSUPPORTFORMAT:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
