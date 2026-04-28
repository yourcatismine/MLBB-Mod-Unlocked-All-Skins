.class public Lcom/moba/unityplugin/wifidetective/DeviceScanTask;
.super Ljava/lang/Object;
.source "DeviceScanTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;
    }
.end annotation


# static fields
.field private static final tag:Ljava/lang/String; = "DeviceScanTask"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDeviceInfo:Lcom/moba/unityplugin/wifidetective/DeviceInfo;

.field private mDeviceScanGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

.field private mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

.field private mIpMac:Lcom/moba/unityplugin/wifidetective/IP_MAC;

.field public mRunnable:Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;

.field public mThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mDeviceScanGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    new-instance p1, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;-><init>(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;)V

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mRunnable:Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;

    new-instance p1, Lcom/moba/unityplugin/wifidetective/DeviceInfo;

    invoke-direct {p1}, Lcom/moba/unityplugin/wifidetective/DeviceInfo;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mDeviceInfo:Lcom/moba/unityplugin/wifidetective/DeviceInfo;

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mIpMac:Lcom/moba/unityplugin/wifidetective/IP_MAC;

    return-object p0
.end method

.method static synthetic access$1(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->parseHostInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    return-object p0
.end method

.method static synthetic access$3()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->tag:Ljava/lang/String;

    return-object v0
.end method

.method private parseHostInfo(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/Manufacture;->getInstance()Lcom/moba/unityplugin/wifidetective/Manufacture;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1, v1}, Lcom/moba/unityplugin/wifidetective/Manufacture;->getManufacture(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public setParams(Lcom/moba/unityplugin/wifidetective/IP_MAC;Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mIpMac:Lcom/moba/unityplugin/wifidetective/IP_MAC;

    iput-object p2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    iput-object p3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mContext:Landroid/content/Context;

    return-void
.end method
