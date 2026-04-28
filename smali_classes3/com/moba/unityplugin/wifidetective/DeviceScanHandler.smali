.class public Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;
.super Landroid/os/Handler;
.source "DeviceScanHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;
    }
.end annotation


# static fields
.field private static mGameObjectName:Ljava/lang/String; = null

.field private static mScanCallbackName:Ljava/lang/String; = null

.field private static strSendMsg:Ljava/lang/String; = null

.field private static final tag:Ljava/lang/String; = "DeviceScanHandler"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mGroupIndex:I

.field public mIpMacInLan:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/wifidetective/IP_MAC;",
            ">;"
        }
    .end annotation
.end field

.field private mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

.field private mScanList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mIpMacInLan:Ljava/util/List;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    return-void
.end method

.method static synthetic access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)I
    .locals 0

    iget p0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mGroupIndex:I

    return p0
.end method

.method static synthetic access$1(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    return-object p0
.end method

.method static synthetic access$3()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->tag:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;I)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mGroupIndex:I

    return-void
.end method

.method private groupProcessing()V
    .locals 6

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mIpMacInLan:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mGroupIndex:I

    const/4 v1, 0x3

    new-array v2, v1, [Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    iput-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    new-instance v2, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;-><init>(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;)V

    :goto_0
    if-lt v0, v1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    iget-object v4, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    aput-object v3, v4, v0

    if-nez v0, :cond_1

    const-wide/16 v4, 0x1f4

    invoke-virtual {p0, v2, v4, v5}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_1
    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    const-wide/16 v4, 0x3e8

    invoke-virtual {p0, v2, v4, v5}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_2
    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->sendQueryPacket()V

    const-wide/16 v4, 0xbb8

    invoke-virtual {p0, v2, v4, v5}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->tag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "groupProcessing:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private sendQueryPacket()V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/moba/unityplugin/wifidetective/NetBios;

    invoke-direct {v1}, Lcom/moba/unityplugin/wifidetective/NetBios;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v0, 0x0

    :goto_0
    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    goto :goto_2

    :cond_0
    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/wifidetective/NetBios;->setIp(Ljava/lang/String;)V

    const/16 v2, 0x89

    invoke-virtual {v1, v2}, Lcom/moba/unityplugin/wifidetective/NetBios;->setPort(I)V

    invoke-virtual {v1}, Lcom/moba/unityplugin/wifidetective/NetBios;->send()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v1

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->tag:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_2
    invoke-virtual {v1}, Lcom/moba/unityplugin/wifidetective/NetBios;->close()V

    return-void
.end method

.method private stop()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    array-length v2, v1

    if-lt v0, v2, :cond_0

    goto :goto_3

    :cond_0
    aget-object v1, v1, v0

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    iget-object v1, v1, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mThread:Ljava/lang/Thread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_3

    :try_start_1
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->tag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "stop:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    aget-object v1, v1, v0

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mThread:Ljava/lang/Thread;

    :cond_3
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanGroupArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->stop()V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/moba/unityplugin/wifidetective/IP_MAC;

    if-eqz p1, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mIp:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mMac:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mManufacture:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->strSendMsg:Ljava/lang/String;

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mGameObjectName:Ljava/lang/String;

    sget-object v1, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanCallbackName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->tag:Ljava/lang/String;

    const-string v0, "receive message: start scan"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->sendQueryPacket()V

    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->groupProcessing()V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->tag:Ljava/lang/String;

    const-string v0, "receive message: stop scan"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->stop()V

    :cond_5
    :goto_0
    return-void
.end method

.method public init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mContext:Landroid/content/Context;

    sput-object p2, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mGameObjectName:Ljava/lang/String;

    sput-object p3, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanCallbackName:Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->getLocalIp()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->getGateWayIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_1

    :cond_0
    iget-object p3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->clear()V

    const-string p3, "."

    invoke-virtual {p1, p3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p3

    const/4 v0, 0x1

    add-int/2addr p3, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    :goto_0
    const/16 v1, 0xff

    if-lt v0, v1, :cond_1

    iget-object p3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mScanList:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method
