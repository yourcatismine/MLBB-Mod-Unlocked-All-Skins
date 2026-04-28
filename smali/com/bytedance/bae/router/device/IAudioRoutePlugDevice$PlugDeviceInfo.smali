.class public Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;
.super Ljava/lang/Object;
.source "IAudioRoutePlugDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "PlugDeviceInfo"
.end annotation


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/router/device/IAudioRoutePlugDevice$PlugDeviceInfo;->name:Ljava/lang/String;

    return-object v0
.end method
