.class public Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler$MediaDeviceState;
.super Ljava/lang/Object;
.source "IRTCEngineEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IRTCEngineEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaDeviceState"
.end annotation


# static fields
.field public static final MEDIA_DEVICE_STATE_ADDED:I = 0xa

.field public static final MEDIA_DEVICE_STATE_REMOVED:I = 0xb

.field public static final MEDIA_DEVICE_STATE_RUNTIMEERROR:I = 0x3

.field public static final MEDIA_DEVICE_STATE_STARTED:I = 0x1

.field public static final MEDIA_DEVICE_STATE_STOPPED:I = 0x2


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
