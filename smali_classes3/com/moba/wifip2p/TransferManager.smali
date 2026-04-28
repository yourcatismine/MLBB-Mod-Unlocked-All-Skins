.class public Lcom/moba/wifip2p/TransferManager;
.super Ljava/lang/Object;
.source "TransferManager.java"


# static fields
.field private static final P2PTransferMergeKey:Ljava/lang/String; = "__P2PTransferMergeKey__"

.field private static final P2PTransferZipKey:Ljava/lang/String; = "__P2PTransferZipKey__"

.field private static final TAG:Ljava/lang/String; = "P2PTransferManager"

.field public static UnzipeExecutorService:Ljava/util/concurrent/ExecutorService;

.field private static gameObjectName:Ljava/lang/String;

.field public static isConnected:Z

.field public static isTransfering:Z

.field public static isUnZiping:Z

.field static mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sInstance:Lcom/moba/wifip2p/TransferManager;

.field private static useNewOpt:Z


# instance fields
.field private P2PUniqueID:Ljava/lang/String;

.field public activity:Landroid/app/Activity;

.field private cacheSize:I

.field private connAddress:Ljava/lang/String;

.field connClient:Landroid/content/ServiceConnection;

.field connServer:Landroid/content/ServiceConnection;

.field public connectPort:I

.field public diffPort:I

.field private enabled:Z

.field private iP2PAidlInterface:Lcom/moba/wifip2p/IP2PAidlInterface;

.field private isConnecting:Z

.field public isReceiver:Z

.field public isWaitingConnecting:Z

.field public isWaitingDisConnecting:Z

.field private mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

.field public mHandler:Landroid/os/Handler;

.field private mIsRequestingPeers:Z

.field private mManager:Landroid/net/wifi/p2p/WifiP2pManager;

.field private mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

.field public mWifiP2pDeviceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field nearbyDevices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private persistentDataPath:Ljava/lang/String;

.field public receivedMessage:Ljava/lang/String;

.field public receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

.field private requestConnectionInfo:Ljava/lang/Runnable;

.field public requestConnectionTimeout:I

.field private requestPeersTimer:Ljava/util/Timer;

.field private retryConnectTime:I

.field private retryCreateTime:I

.field public savePath:Ljava/lang/String;

.field private scanTimeout:I

.field private searchServiceTime:I

.field public senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

.field private senderRetryTime:I

.field private serverSocket:Ljava/net/ServerSocket;

.field private serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

.field private socket:Ljava/net/Socket;

.field private totalBytes:J

.field private txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

.field public useFakeList:Z

.field public useNewGroup:Z

.field private wifiP2pServiceRequest:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;


# direct methods
.method static bridge synthetic -$$Nest$fgetconnAddress(Lcom/moba/wifip2p/TransferManager;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferManager;->connAddress:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;)Lcom/moba/wifip2p/IP2PAidlInterface;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferManager;->iP2PAidlInterface:Lcom/moba/wifip2p/IP2PAidlInterface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChannel(Lcom/moba/wifip2p/TransferManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmManager(Lcom/moba/wifip2p/TransferManager;)Landroid/net/wifi/p2p/WifiP2pManager;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrequestConnectionInfo(Lcom/moba/wifip2p/TransferManager;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferManager;->requestConnectionInfo:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetretryConnectTime(Lcom/moba/wifip2p/TransferManager;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferManager;->retryConnectTime:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetretryCreateTime(Lcom/moba/wifip2p/TransferManager;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferManager;->retryCreateTime:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetserviceInfo(Lcom/moba/wifip2p/TransferManager;)Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;Lcom/moba/wifip2p/IP2PAidlInterface;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager;->iP2PAidlInterface:Lcom/moba/wifip2p/IP2PAidlInterface;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisConnecting(Lcom/moba/wifip2p/TransferManager;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsRequestingPeers(Lcom/moba/wifip2p/TransferManager;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/wifip2p/TransferManager;->mIsRequestingPeers:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputretryConnectTime(Lcom/moba/wifip2p/TransferManager;I)V
    .locals 0

    iput p1, p0, Lcom/moba/wifip2p/TransferManager;->retryConnectTime:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputretryCreateTime(Lcom/moba/wifip2p/TransferManager;I)V
    .locals 0

    iput p1, p0, Lcom/moba/wifip2p/TransferManager;->retryCreateTime:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsearchServiceTime(Lcom/moba/wifip2p/TransferManager;I)V
    .locals 0

    iput p1, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtotalBytes(Lcom/moba/wifip2p/TransferManager;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/wifip2p/TransferManager;->totalBytes:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRegistration(Lcom/moba/wifip2p/TransferManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->startRegistration()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetgameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->gameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetuseNewOpt()Z
    .locals 1

    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->useNewOpt:Z

    return v0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->useNewOpt:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    const/4 v1, 0x0

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->connectPort:I

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->mIsRequestingPeers:Z

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->useFakeList:Z

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->retryCreateTime:I

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->retryConnectTime:I

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->cacheSize:I

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferManager;->totalBytes:J

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->savePath:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->P2PUniqueID:Ljava/lang/String;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->useNewGroup:Z

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    const/16 v0, 0x28

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->scanTimeout:I

    invoke-static {}, Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;->newInstance()Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->wifiP2pServiceRequest:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$8;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$8;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->connServer:Landroid/content/ServiceConnection;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$12;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$12;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->requestConnectionInfo:Ljava/lang/Runnable;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$19;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$19;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->connClient:Landroid/content/ServiceConnection;

    return-void
.end method

.method private CheckMatchVersion(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const-string v0, "UTF-8"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    :cond_1
    return v1

    :cond_2
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "CheckMatchVersion: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "P2PTransferManager"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public static CheckWifiState(Landroid/app/Activity;)Z
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkWifiState, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "P2PTransferManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static GOTOLocationSettings(Landroid/app/Activity;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static GOTOPermissionSettings(Landroid/app/Activity;)V
    .locals 4

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "package"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static GOTOWifiSettings(Landroid/app/Activity;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.WIFI_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private GeneratRandomId(I)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    :try_start_0
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    const/16 v3, 0x1a

    invoke-virtual {v1, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x41

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private GetDeviceName(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    :goto_0
    if-eqz p1, :cond_1

    iget-object v0, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method private GetP2PUniqueID()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->P2PUniqueID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/moba/wifip2p/TransferManager;->GeneratRandomId(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "_P2PTransferUniqueID_"

    invoke-static {v0, v2, v1}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->P2PUniqueID:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->P2PUniqueID:Ljava/lang/String;

    return-object v0
.end method

.method public static IsLocationServiceEnable(Landroid/app/Activity;)Z
    .locals 2

    :try_start_0
    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    const-string v0, "gps"

    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IsLocationServiceEnable, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "P2PTransferManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static OnLogReport(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->gameObjectName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->gameObjectName:Ljava/lang/String;

    const-string v1, "LogReport"

    invoke-static {v0, v1, p0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnLogReport"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "P2PTransferManager"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static ShutdownUnZipFile()V
    .locals 2

    const-string v0, ""

    :try_start_0
    sget-object v1, Lcom/moba/wifip2p/TransferManager;->UnzipeExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/moba/wifip2p/TransferManager;->UnzipeExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_0
    const/4 v1, 0x0

    sput-boolean v1, Lcom/moba/wifip2p/TransferManager;->isUnZiping:Z

    sput-object v0, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    sput-object v0, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static SplitFile(Ljava/lang/String;I)V
    .locals 5

    sget-object p1, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p1

    sput p1, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object p1, Lcom/moba/wifip2p/ZipUtils;->unZippedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    sget-object p1, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_1

    sget-object p0, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    sget-object p1, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v3}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "|"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    sget v0, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v1

    const-string v0, "0;%d;%d"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    sget-object p1, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v0, Lcom/moba/wifip2p/ZipUtils;->unZippedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    sget v2, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_2

    sget-object v0, Lcom/moba/wifip2p/ZipUtils;->unZippedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->onUnZipProgress()V

    goto :goto_0

    :cond_3
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/moba/wifip2p/TransferManager;->UnzipeExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/moba/wifip2p/TransferManager$24;

    invoke-direct {v4, v2, p0, v0}, Lcom/moba/wifip2p/TransferManager$24;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/util/Map$Entry;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->onUnZipProgress()V

    goto :goto_0

    :cond_5
    return-void
.end method

.method public static UnZipFileAsync(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string/jumbo v0, "|0"

    :try_start_0
    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->getInstance()Lcom/moba/wifip2p/TransferManager;

    move-result-object v1

    iget-object v1, v1, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->getInstance()Lcom/moba/wifip2p/TransferManager;

    move-result-object v1

    iget-object v1, v1, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    :cond_0
    sget-boolean v1, Lcom/moba/wifip2p/TransferManager;->isUnZiping:Z

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/moba/wifip2p/TransferManager;->isUnZiping:Z

    const-string v1, "__P2PTransferMergeKey__"

    const-string v2, "0"

    invoke-static {p0, v1, v2}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_2

    sput-object p3, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    sput-object p4, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    new-instance v1, Lcom/moba/wifip2p/HighPriorityThreadFactory;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Lcom/moba/wifip2p/HighPriorityThreadFactory;-><init>(I)V

    invoke-static {p1, v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    sput-object p1, Lcom/moba/wifip2p/TransferManager;->UnzipeExecutorService:Ljava/util/concurrent/ExecutorService;

    add-int/lit8 p1, p0, 0x3

    invoke-static {p2, p1}, Lcom/moba/wifip2p/TransferManager;->SplitFile(Ljava/lang/String;I)V

    :cond_2
    if-nez p0, :cond_3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p1}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p4, p0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "UnZipFileAsync:  e : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "P2PTransferManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static destroy()V
    .locals 1

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->sInstance:Lcom/moba/wifip2p/TransferManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/wifip2p/TransferManager;->sInstance:Lcom/moba/wifip2p/TransferManager;

    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/moba/wifip2p/TransferManager;
    .locals 2

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->sInstance:Lcom/moba/wifip2p/TransferManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/wifip2p/TransferManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/wifip2p/TransferManager;->sInstance:Lcom/moba/wifip2p/TransferManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/wifip2p/TransferManager;

    invoke-direct {v1}, Lcom/moba/wifip2p/TransferManager;-><init>()V

    sput-object v1, Lcom/moba/wifip2p/TransferManager;->sInstance:Lcom/moba/wifip2p/TransferManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/wifip2p/TransferManager;->sInstance:Lcom/moba/wifip2p/TransferManager;

    return-object v0
.end method

.method private is5GSupport()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_0

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->is5GHzBandSupported()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static onUnZipProgress()V
    .locals 12

    sget-object v0, Lcom/moba/wifip2p/ZipUtils;->unZippedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result v0

    sget-boolean v2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    const/4 v3, 0x0

    const/4 v4, 0x2

    const-string v5, "0;%d;%d"

    const-string/jumbo v6, "|"

    const-string v7, ""

    if-nez v2, :cond_0

    sget-object v2, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    sget-object v8, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v10, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v10}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v10, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v3

    sget v11, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v1

    invoke-static {v5, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v8, v9}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget v2, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    if-ne v0, v2, :cond_2

    sget-boolean v2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    if-nez v2, :cond_2

    sget-object v2, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/moba/wifip2p/ZipUtils;->unzipGameobjectName:Ljava/lang/String;

    sget-object v8, Lcom/moba/wifip2p/ZipUtils;->unzipgameFunctionName:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v7}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v3

    sget v0, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v8, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->ShutdownUnZipFile()V

    :cond_2
    return-void
.end method

.method private startRegistration()V
    .locals 4

    :try_start_0
    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    iget v1, p0, Lcom/moba/wifip2p/TransferManager;->scanTimeout:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    :cond_0
    iget v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "deviceName"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "MLBBUniqueID"

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->GetP2PUniqueID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v1, "server_group_ml"

    const-string v2, "_server._tcp"

    invoke-static {v1, v2, v0}, Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;->newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->addLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v3, Lcom/moba/wifip2p/TransferManager$9;

    invoke-direct {v3, p0}, Lcom/moba/wifip2p/TransferManager$9;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v1, v2, v0, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->removeLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private stopPeerDiscovery()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz v1, :cond_0

    new-instance v2, Lcom/moba/wifip2p/TransferManager$20;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$20;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public CancelConnect()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    :cond_0
    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isUnZiping:Z

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopClient()V

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopServer()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    :cond_2
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    :cond_3
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->DisConnect()V

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    if-eqz v1, :cond_4

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    :cond_4
    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CancelConnect: e "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "P2PTransferManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public ConnectP2PGroup(ZZLjava/lang/String;)Z
    .locals 12

    const-string v0, "DIRECT-"

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    iget-boolean v2, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return v3

    :cond_0
    iput v3, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    const/4 v5, 0x0

    if-lt v2, v4, :cond_4

    if-eqz p1, :cond_4

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->connAddress:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->connAddress:Ljava/lang/String;

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    iput-object v5, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    :cond_2
    :goto_0
    iput-object p3, p0, Lcom/moba/wifip2p/TransferManager;->connAddress:Ljava/lang/String;

    new-instance v2, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-direct {v2}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;-><init>()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->connAddress:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setNetworkName(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    const-string v0, "MLBB123456"

    invoke-virtual {v2, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setPassphrase(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    const/4 v0, 0x2

    if-eqz p2, :cond_3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v4, v4, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v4, :cond_3

    invoke-virtual {v2, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupOperatingBand(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    goto :goto_1

    :cond_3
    invoke-virtual {v2, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupOperatingBand(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    :goto_1
    invoke-virtual {v2, v3}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->enablePersistentMode(Z)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-virtual {v2}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->build()Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object v0

    move v9, p2

    const/4 v8, 0x1

    goto :goto_2

    :cond_4
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object p1, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string p2, "empty device"

    invoke-virtual {p0, p1, p2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return v3

    :cond_5
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    iput-object p3, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    iput-object v5, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    move v9, p2

    const/4 v8, 0x0

    :goto_2
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result p2

    if-nez p2, :cond_6

    return v3

    :cond_6
    iget-object p2, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$7;

    move-object v6, v2

    move-object v7, p0

    move v10, p1

    move-object v11, p3

    invoke-direct/range {v6 .. v11}, Lcom/moba/wifip2p/TransferManager$7;-><init>(Lcom/moba/wifip2p/TransferManager;IZZLjava/lang/String;)V

    invoke-virtual {p2, v1, v0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->connect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_3
    return v3
.end method

.method public CreateP2PGroup(ZZ)Z
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    if-eqz p1, :cond_2

    new-instance p1, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DIRECT-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->GetP2PUniqueID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setNetworkName(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    const-string v0, "MLBB123456"

    invoke-virtual {p1, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setPassphrase(Ljava/lang/String;)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    const/4 v0, 0x2

    if-eqz p2, :cond_0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupOperatingBand(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->setGroupOperatingBand(I)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    :goto_0
    invoke-virtual {p1, v2}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->enablePersistentMode(Z)Landroid/net/wifi/p2p/WifiP2pConfig$Builder;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pConfig$Builder;->build()Landroid/net/wifi/p2p/WifiP2pConfig;

    move-result-object p1

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-nez v0, :cond_1

    return v2

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$15;

    invoke-direct {v2, p0, p2}, Lcom/moba/wifip2p/TransferManager$15;-><init>(Lcom/moba/wifip2p/TransferManager;Z)V

    invoke-virtual {v0, v1, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->createGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pConfig;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    goto :goto_1

    :cond_2
    iput-boolean v2, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object p2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$16;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$16;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {p1, p2, v0}, Landroid/net/wifi/p2p/WifiP2pManager;->createGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method public DisConnect()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz v1, :cond_1

    new-instance v2, Lcom/moba/wifip2p/TransferManager$14;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$14;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->clearLocalServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->clearServiceRequests(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v1, v3, v0, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    :cond_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->RemoveGroupIfNeed()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public GetPortAndFree()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    new-instance v0, Ljava/net/ServerSocket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v1

    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const v0, 0xa900

    return v0
.end method

.method public Init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIZZLjava/lang/String;ZZIIIZ)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v13, p6

    move/from16 v14, p13

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/moba/wifip2p/TransferManager;->CancelConnect()V

    iput-object v1, v0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    move/from16 v2, p12

    iput-boolean v2, v0, Lcom/moba/wifip2p/TransferManager;->useFakeList:Z

    iput-boolean v14, v0, Lcom/moba/wifip2p/TransferManager;->useNewGroup:Z

    const/4 v12, 0x0

    if-nez p9, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, v0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    sput-boolean p17, Lcom/moba/wifip2p/TransferManager;->useNewOpt:Z

    move/from16 v2, p16

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->scanTimeout:I

    if-eqz p9, :cond_1

    new-instance v11, Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-direct/range {p0 .. p0}, Lcom/moba/wifip2p/TransferManager;->is5GSupport()Z

    move-result v7

    move-object v2, v11

    move/from16 v3, p13

    move/from16 v4, p8

    move-object/from16 v5, p3

    move-object/from16 v6, p6

    move/from16 v8, p10

    move-object/from16 v9, p2

    move-object/from16 v10, p11

    move-object v15, v11

    move/from16 v11, p14

    move/from16 v12, p15

    invoke-direct/range {v2 .. v12}, Lcom/moba/wifip2p/P2PDeviceInfo;-><init>(ZILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;II)V

    iput-object v15, v0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    goto :goto_1

    :cond_1
    new-instance v15, Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-direct/range {p0 .. p0}, Lcom/moba/wifip2p/TransferManager;->is5GSupport()Z

    move-result v7

    move-object v2, v15

    move/from16 v3, p13

    move/from16 v4, p8

    move-object/from16 v5, p3

    move-object/from16 v6, p6

    move/from16 v8, p10

    move-object/from16 v9, p2

    move-object/from16 v10, p11

    move/from16 v11, p14

    move/from16 v12, p15

    invoke-direct/range {v2 .. v12}, Lcom/moba/wifip2p/P2PDeviceInfo;-><init>(ZILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;II)V

    iput-object v15, v0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    :goto_1
    new-instance v2, Landroid/os/Handler;

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, v0, Lcom/moba/wifip2p/TransferManager;->mHandler:Landroid/os/Handler;

    sput-object p5, Lcom/moba/wifip2p/TransferManager;->gameObjectName:Ljava/lang/String;

    move/from16 v2, p7

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->connectPort:I

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, v0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    const-string/jumbo v2, "wifip2p"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/p2p/WifiP2pManager;

    iput-object v2, v0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v2

    iput-object v2, v0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual/range {p0 .. p0}, Lcom/moba/wifip2p/TransferManager;->ResetP2PState()V

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/moba/wifip2p/TransferManager;->persistentDataPath:Ljava/lang/String;

    move/from16 v2, p4

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->cacheSize:I

    iput-object v13, v0, Lcom/moba/wifip2p/TransferManager;->savePath:Ljava/lang/String;

    const/4 v2, 0x5

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->retryCreateTime:I

    const/16 v2, 0x14

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->retryConnectTime:I

    const/16 v2, 0xa

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    const/16 v2, 0x7530

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "android.net.wifi.p2p.STATE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.net.wifi.p2p.PEERS_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.net.wifi.p2p.THIS_DEVICE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.net.wifi.p2p.DISCOVERY_STATE_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v3, Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    invoke-direct {v3}, Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;-><init>()V

    iput-object v3, v0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    invoke-virtual {v1, v3, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p9, :cond_2

    :try_start_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    iget-object v2, v0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v3, v0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v5, Lcom/moba/wifip2p/TransferManager$1;

    invoke-direct {v5, v0, v14}, Lcom/moba/wifip2p/TransferManager$1;-><init>(Lcom/moba/wifip2p/TransferManager;Z)V

    invoke-virtual {v2, v3, v5}, Landroid/net/wifi/p2p/WifiP2pManager;->removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    const/4 v2, 0x0

    :try_start_2
    invoke-virtual {v0, v14, v2}, Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z

    goto :goto_2

    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    :goto_2
    iget-object v2, v0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/util/Timer;->cancel()V

    iput-object v4, v0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    :cond_3
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, v0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$2;

    invoke-direct {v2, v0}, Lcom/moba/wifip2p/TransferManager$2;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    iget-object v3, v0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    const-wide/16 v4, 0x3e8

    const-wide/16 v6, 0xbb8

    move-object/from16 p2, v3

    move-object/from16 p3, v2

    move-wide/from16 p4, v4

    move-wide/from16 p6, v6

    invoke-virtual/range {p2 .. p7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    invoke-virtual/range {p0 .. p0}, Lcom/moba/wifip2p/TransferManager;->RequestDeviceInfo()V

    const-string v2, "__P2PTransferMergeKey__"

    const-string v3, "0"

    invoke-static {v1, v2, v3}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    const/4 v1, 0x1

    return v1
.end method

.method public InitP2P(Landroid/app/Activity;)V
    .locals 3

    :try_start_0
    const-string/jumbo v0, "wifip2p"

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pManager;

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual {p1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public OnGetDeviceName(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->GetP2PUniqueID()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, p1

    const-string p1, "%s(%s)"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->Default:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p0, v0, p1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object p1, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object p1, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public OnPreCheckDone(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferManager;->totalBytes:J

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0xfde8

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_1
    const-string/jumbo v0, "totalBytes"

    iget-wide v1, p0, Lcom/moba/wifip2p/TransferManager;->totalBytes:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "modulesIDs"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferStart:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p0, p1, p3, p2}, Lcom/moba/wifip2p/TransferManager;->SendMessageToDevice(Ljava/lang/String;ILcom/moba/wifip2p/P2PTransferStatus;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public OnStateChange(ILjava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_1

    const-string/jumbo v0, "|"

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->Connect5GSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    const/4 v0, 0x1

    if-eq p1, p2, :cond_2

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveClientMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    if-eq p1, p2, :cond_2

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveServerMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    if-ne p1, p2, :cond_3

    :cond_2
    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    :cond_3
    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    const/4 v2, 0x0

    if-eq p1, p2, :cond_4

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferError:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    if-ne p1, p2, :cond_5

    :cond_4
    sput-boolean v2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    iget-boolean p2, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz p2, :cond_5

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopServer()V

    :cond_5
    const/16 p2, 0x64

    if-lt p1, p2, :cond_8

    sget-boolean p2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    if-eqz p2, :cond_6

    iget-boolean p2, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz p2, :cond_6

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopServer()V

    :cond_6
    sput-boolean v2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    sput-boolean v2, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    iget-boolean p2, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz p2, :cond_8

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    if-eq p1, p2, :cond_7

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferClientMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    if-eq p1, p2, :cond_7

    sget-object p2, Lcom/moba/wifip2p/P2PTransferStatus;->ResNotMatchError:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p2}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p2

    if-ne p1, p2, :cond_8

    :cond_7
    :try_start_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->ResetP2PEnvironment()V

    const/16 p2, 0x14

    iput p2, p0, Lcom/moba/wifip2p/TransferManager;->retryConnectTime:I

    const/16 p2, 0x7530

    iput p2, p0, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    iput-boolean v2, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    iput-boolean v2, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    iput-boolean v2, p0, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    sput-boolean v2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    sput-boolean v2, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    sput-boolean v2, Lcom/moba/wifip2p/TransferManager;->isUnZiping:Z

    iget-object p2, p0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->clear()V

    iput v2, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_8
    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, v2

    aput-object v1, p2, v0

    const-string p1, "%d|%s"

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OnStateChange"

    invoke-virtual {p0, p2, p1}, Lcom/moba/wifip2p/TransferManager;->sendMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(ILjava/lang/String;)V

    return-void
.end method

.method public OnWaitPreCheckDone(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferStart:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {p0, p1, v0}, Lcom/moba/wifip2p/TransferManager;->ReceiveMessageFromDevice(ILcom/moba/wifip2p/P2PTransferStatus;)V

    return-void
.end method

.method public ReceiveMessageFromDevice(ILcom/moba/wifip2p/P2PTransferStatus;)V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/wifip2p/TransferManager$23;

    invoke-direct {v1, p0, p1, p2}, Lcom/moba/wifip2p/TransferManager$23;-><init>(Lcom/moba/wifip2p/TransferManager;ILcom/moba/wifip2p/P2PTransferStatus;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public RemoveGroupIfNeed()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$17;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$17;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeGroupIfNeed, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "P2PTransferManager"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public RequestConnectionInfo()V
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$4;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$4;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestConnectionInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;)V

    return-void
.end method

.method public RequestDeviceInfo()V
    .locals 3

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$3;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$3;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestDeviceInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public RequestGroupInfo()V
    .locals 3

    :try_start_0
    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$18;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$18;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestGroupInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public RequestNetworkInfo()V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$5;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$5;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestNetworkInfo(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;)V

    :cond_0
    return-void
.end method

.method public RequestPeers()V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->mIsRequestingPeers:Z

    if-eqz v0, :cond_2

    return-void

    :cond_2
    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    if-eqz v0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->mIsRequestingPeers:Z

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$6;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$6;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    return-void
.end method

.method public ResetP2PEnvironment()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopClient()V

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopServer()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    :cond_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->DisConnect()V

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    if-eqz v2, :cond_1

    invoke-virtual {v1, v2}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    :cond_1
    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    :cond_2
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    :cond_3
    const/4 v0, 0x5

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->retryCreateTime:I

    const/16 v0, 0xa

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public ResetP2PState()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->DisConnect()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->initialize(Landroid/content/Context;Landroid/os/Looper;Landroid/net/wifi/p2p/WifiP2pManager$ChannelListener;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public SendMessageToDevice(Ljava/lang/String;ILcom/moba/wifip2p/P2PTransferStatus;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/wifip2p/TransferManager$22;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/moba/wifip2p/TransferManager$22;-><init>(Lcom/moba/wifip2p/TransferManager;ILjava/lang/String;Lcom/moba/wifip2p/P2PTransferStatus;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public StartClient(Ljava/lang/String;)V
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopClient()V

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const-class v3, Lcom/moba/wifip2p/TransferClient;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v1, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "zipPath"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->savePath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "receiverIP"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "senderIP"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "receiverPort"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "threadCount"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->threadCount:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "persistentDataPath"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->persistentDataPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "cacheSize"

    iget v2, p0, Lcom/moba/wifip2p/TransferManager;->cacheSize:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "totalBytes"

    iget-wide v2, p0, Lcom/moba/wifip2p/TransferManager;->totalBytes:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "transferFileSuffix"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v0, "bufferSize"

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->bufferSize:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->connClient:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StartClient, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "P2PTransferManager"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public StartServer(Ljava/lang/String;)V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->StopServer()V

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->stopPeerDiscovery()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const-class v4, Lcom/moba/wifip2p/TransferServer;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v2, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v2, "threadCount"

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v3, v3, Lcom/moba/wifip2p/P2PDeviceInfo;->threadCount:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v2, "savePath"

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v3, v3, Lcom/moba/wifip2p/P2PDeviceInfo;->savePath:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v2, "port"

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v3, v3, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v2, "persistentDataPath"

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->persistentDataPath:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v2, "totalBytes"

    iget-wide v3, p0, Lcom/moba/wifip2p/TransferManager;->totalBytes:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v2, "transferFileSuffix"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "cacheSize"

    iget v2, p0, Lcom/moba/wifip2p/TransferManager;->cacheSize:I

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "receiverIP"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string v1, "bufferSize"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->bufferSize:I

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "useNewOpt"

    sget-boolean v2, Lcom/moba/wifip2p/TransferManager;->useNewOpt:Z

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object p1, p1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    const-string/jumbo v1, "senderIP"

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->connServer:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v1, v2, v0}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    :cond_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->removeLocalService(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->serviceInfo:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StartServer, error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "P2PTransferManager"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public StopClient()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->connClient:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->stopService(Landroid/content/Intent;)Z

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object v1, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StopClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->clearLocalServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->clearServiceRequests(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StopClient, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "P2PTransferManager"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public StopServer()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->connServer:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/app/Activity;->stopService(Landroid/content/Intent;)Z

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iput-object v1, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->serviceIntent:Landroid/content/Intent;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->requestPeersTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mReceiver:Lcom/moba/wifip2p/WiFiDirectBroadcastReceiver;

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->clearLocalServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/p2p/WifiP2pManager;->clearServiceRequests(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "stopServer, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "P2PTransferManager"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public TransferReceiverMessage()V
    .locals 15

    const-string v0, "deviceAddress"

    const-string v1, "deviceName"

    const-string v2, "isOpen5G"

    const-string v3, "devicePort"

    const-string v4, "deviceData"

    const-string/jumbo v5, "resVersion"

    const-string v6, "is5GSupport"

    const-string v7, "isAndroidQ"

    const/16 v8, 0xa

    const/4 v9, 0x0

    :try_start_0
    iget-boolean v10, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v10, :cond_0

    return-void

    :cond_0
    new-instance v10, Ljava/net/Socket;

    invoke-direct {v10}, Ljava/net/Socket;-><init>()V

    iput-object v10, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    new-instance v11, Ljava/net/InetSocketAddress;

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v12, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    iget v13, p0, Lcom/moba/wifip2p/TransferManager;->connectPort:I

    iget v14, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    add-int/2addr v13, v14

    invoke-direct {v11, v12, v13}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v12, 0x1388

    invoke-virtual {v10, v11, v12}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    iget-object v10, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Ljava/net/Socket;->setReuseAddress(Z)V

    iget-object v10, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->GetPortAndFree()I

    move-result v12

    iput v12, v10, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    new-instance v10, Ljava/io/DataOutputStream;

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    invoke-virtual {v12}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12

    invoke-direct {v10, v12}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x1d

    if-lt v13, v14, :cond_1

    goto :goto_0

    :cond_1
    const/4 v11, 0x0

    :goto_0
    invoke-virtual {v12, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->is5GSupport()Z

    move-result v11

    invoke-virtual {v12, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    invoke-virtual {v12, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceData:Ljava/lang/String;

    invoke-virtual {v12, v4, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-virtual {v12, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    invoke-virtual {v12, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    invoke-virtual {v12, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v12, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "connectDeviceName"

    iget-object v13, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v13, v13, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    invoke-virtual {v12, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/DataOutputStream;->flush()V

    new-instance v11, Ljava/io/DataInputStream;

    new-instance v12, Ljava/io/BufferedInputStream;

    iget-object v13, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    invoke-virtual {v13}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v11, v12}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v11}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v12

    iput-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    new-instance v12, Lorg/json/JSONObject;

    iget-object v13, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v13, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v13, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    iget-object v6, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v7

    iput-boolean v7, v6, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    iget-object v6, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceData:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, v4, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    const-string/jumbo v2, "transferId"

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->transferId:I

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->useFakeList:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "diffP2PfileList.txt"

    if-eqz v0, :cond_2

    :try_start_1
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v3, v3, Lcom/moba/wifip2p/P2PDeviceInfo;->savePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v0, v1

    :goto_1
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->CheckMatchVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ResNotMatchError:Lcom/moba/wifip2p/P2PTransferStatus;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void

    :cond_3
    const/16 v1, 0x4000

    new-array v1, v1, [B

    :goto_2
    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_4

    invoke-virtual {v10, v1, v9, v2}, Ljava/io/DataOutputStream;->write([BII)V

    goto :goto_2

    :cond_4
    invoke-virtual {v10}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    invoke-virtual {v10}, Ljava/io/DataOutputStream;->close()V

    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x5

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->retryCreateTime:I

    const/16 v0, 0xf

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->retryConnectTime:I

    iput v8, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    const/16 v0, 0x7530

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v2, Lcom/moba/wifip2p/TransferManager$13;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$13;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->cancelConnect(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveServerMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_3
    iput v9, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iput v8, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    iget v1, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iget v2, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    rem-int/lit8 v3, v2, 0x2

    add-int/2addr v1, v3

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    add-int/lit8 v1, v2, -0x1

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    if-lez v2, :cond_6

    iget-boolean v1, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->TransferReceiverMessage()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TransferClientMessageFailed"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->OnLogReport(Ljava/lang/String;)V

    return-void

    :cond_6
    iput v9, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iput v8, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferClientMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_4
    return-void
.end method

.method public TransferSenderMessage()V
    .locals 15

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/ServerSocket;

    iget v2, p0, Lcom/moba/wifip2p/TransferManager;->connectPort:I

    iget v3, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/net/ServerSocket;-><init>(I)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    const v2, 0x30d40

    invoke-virtual {v1, v2}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v1

    new-instance v2, Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-direct {v2}, Lcom/moba/wifip2p/P2PDeviceInfo;-><init>()V

    iput-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v1}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "deviceAddress"

    const-string v5, "deviceName"

    const-string v6, "isOpen5G"

    const-string/jumbo v7, "resVersion"

    const-string v8, "devicePort"

    const-string v9, "deviceData"

    const-string v10, "isAndroidQ"

    const-string v11, "is5GSupport"

    if-nez v3, :cond_1

    :try_start_1
    new-instance v3, Lorg/json/JSONObject;

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-direct {v3, v12}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceData:Ljava/lang/String;

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    iput v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    iput-boolean v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v12, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_0

    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v12, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    const-string v13, "192"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_1

    :cond_0
    iget-object v12, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v12, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    :cond_1
    new-instance v3, Ljava/io/DataOutputStream;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12

    invoke-direct {v3, v12}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    iget-object v13, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->GetPortAndFree()I

    move-result v14

    iput v14, v13, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferManager;->is5GSupport()Z

    move-result v13

    invoke-virtual {v12, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v11, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v11, v11, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    invoke-virtual {v12, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v10, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v10, v10, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceData:Ljava/lang/String;

    invoke-virtual {v12, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v9, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v9, v9, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    invoke-virtual {v12, v7, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v7, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v7, v7, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    invoke-virtual {v12, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v6, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v6, v6, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-virtual {v12, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v6, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v6, v6, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceName:Ljava/lang/String;

    invoke-virtual {v12, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v5, "transferId"

    iget-object v6, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget v6, v6, Lcom/moba/wifip2p/P2PDeviceInfo;->transferId:I

    invoke-virtual {v12, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v5, v5, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v12, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v4, v4, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v5, v5, Lcom/moba/wifip2p/P2PDeviceInfo;->resVersion:Ljava/lang/String;

    invoke-direct {p0, v4, v5}, Lcom/moba/wifip2p/TransferManager;->CheckMatchVersion(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->TransferSenderMessage()V

    return-void

    :cond_2
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/moba/wifip2p/TransferManager;->savePath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v5, v5, Lcom/moba/wifip2p/P2PDeviceInfo;->savePath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "diffP2PfileListTemp.txt"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_3
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z

    new-instance v4, Ljava/io/DataOutputStream;

    new-instance v6, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v4, v6}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v5, 0x4000

    new-array v5, v5, [B

    :goto_0
    invoke-virtual {v2, v5}, Ljava/io/DataInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_4

    invoke-virtual {v4, v5, v0, v6}, Ljava/io/DataOutputStream;->write([BII)V

    goto :goto_0

    :cond_4
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->useNewGroup:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->isOpen5G:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v1

    if-nez v1, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    new-instance v3, Lcom/moba/wifip2p/TransferManager$21;

    invoke-direct {v3, p0}, Lcom/moba/wifip2p/TransferManager$21;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/p2p/WifiP2pManager;->removeGroup(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    goto :goto_1

    :cond_6
    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveClientMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_1
    const/16 v1, 0xa

    iput v1, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TransferServerMessage, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "P2PTransferManager"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_2
    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    nop

    :goto_2
    iget v2, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iget v3, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    rem-int/lit8 v4, v3, 0x2

    add-int/2addr v2, v4

    iput v2, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    add-int/lit8 v2, v3, -0x1

    iput v2, p0, Lcom/moba/wifip2p/TransferManager;->senderRetryTime:I

    if-lez v3, :cond_7

    iget-boolean v2, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-eqz v2, :cond_7

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->TransferSenderMessage()V

    return-void

    :cond_7
    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->diffPort:I

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-eqz v0, :cond_8

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->createGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TransferServerMessage e"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :cond_8
    :goto_3
    return-void
.end method

.method public UpdateDevicesList()V
    .locals 6

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeersSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "deviceAddress"

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "deviceName"

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeersSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UpdateDevicesList, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "P2PTransferManager"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UpdateDevicesList e:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public UpdateDevicesList(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    .locals 5

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->getDeviceList()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->getDeviceList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    iget-object v3, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager;->mWifiP2pDeviceMap:Ljava/util/Map;

    iget-object v3, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget-object v4, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "deviceAddress"

    iget-object v4, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "deviceName"

    iget-object v1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeersSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UpdateDevicesList, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "P2PTransferManager"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UpdateDevicesList e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public checkPermission()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const-string v2, "android.permission.NEARBY_WIFI_DEVICES"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, "NEARBY_WIFI_DEVICES"

    invoke-virtual {p0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return v0

    :cond_0
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, "ACCESS_FINE_LOCATION"

    invoke-virtual {p0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v1

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return v0
.end method

.method public discoverService()V
    .locals 5

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    if-nez v0, :cond_3

    sget-boolean v0, Lcom/moba/wifip2p/TransferManager;->isUnZiping:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager;->isConnecting:Z

    if-nez v0, :cond_3

    :try_start_0
    iget v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    iget v1, p0, Lcom/moba/wifip2p/TransferManager;->scanTimeout:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->UpdateDevicesList()V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/moba/wifip2p/TransferManager;->searchServiceTime:I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->stopPeerDiscovery(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->clearServiceRequests(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->clearLocalServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

    if-nez v0, :cond_2

    new-instance v0, Lcom/moba/wifip2p/TransferManager$10;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$10;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferManager;->txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

    :cond_2
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/moba/wifip2p/TransferManager$11;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$11;-><init>(Lcom/moba/wifip2p/TransferManager;)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager;->txtListener:Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;

    invoke-virtual {v1, v3, v0, v4}, Landroid/net/wifi/p2p/WifiP2pManager;->setDnsSdResponseListeners(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdServiceResponseListener;Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager;->wifiP2pServiceRequest:Landroid/net/wifi/p2p/nsd/WifiP2pDnsSdServiceRequest;

    invoke-virtual {v0, v1, v3, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->addServiceRequest(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/nsd/WifiP2pServiceRequest;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager;->mManager:Landroid/net/wifi/p2p/WifiP2pManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager;->mChannel:Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->discoverServices(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_3
    return-void
.end method

.method public sendMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->gameObjectName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->gameObjectName:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
