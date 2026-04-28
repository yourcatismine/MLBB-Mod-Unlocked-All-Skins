.class public abstract Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "IAudioRoutePlugDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "PlugDeviceBroadcastReceiver"
.end annotation


# instance fields
.field protected audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;


# direct methods
.method protected constructor <init>(Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;)V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    return-void
.end method


# virtual methods
.method protected release()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceBroadcastReceiver;->audioRoutePlugDevice:Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;

    return-void
.end method
