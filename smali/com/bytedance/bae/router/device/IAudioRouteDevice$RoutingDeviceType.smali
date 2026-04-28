.class public interface abstract annotation Lcom/bytedance/bae/router/device/IAudioRouteDevice$RoutingDeviceType;
.super Ljava/lang/Object;
.source "IAudioRouteDevice.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/device/IAudioRouteDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "RoutingDeviceType"
.end annotation


# static fields
.field public static final BLUETOOTH_HEADSET:I = 0x8

.field public static final BUILT_IN_EARPIECE:I = 0x1

.field public static final BUILT_IN_SPEAKER:I = 0x2

.field public static final HEADSET:I = 0x4

.field public static final USB_HEADSET:I = 0x10
