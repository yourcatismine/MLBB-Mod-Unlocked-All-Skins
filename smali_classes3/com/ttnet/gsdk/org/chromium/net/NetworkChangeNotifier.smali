.class public Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;
.super Ljava/lang/Object;
.source "NetworkChangeNotifier.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "net"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;


# instance fields
.field private mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

.field private final mConnectionTypeObservers:Lcom/ttnet/gsdk/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ttnet/gsdk/org/chromium/base/ObserverList<",
            "Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;",
            ">;"
        }
    .end annotation
.end field

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mCurrentConnectionType:I

.field private final mNativeChangeNotifiers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/base/ObserverList;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/base/ObserverList;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Lcom/ttnet/gsdk/org/chromium/base/ObserverList;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-void
.end method

.method static synthetic access$000(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionType(I)V

    return-void
.end method

.method public static addConnectionTypeObserver(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->addConnectionTypeObserverInternal(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V

    return-void
.end method

.method private addConnectionTypeObserverInternal(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Lcom/ttnet/gsdk/org/chromium/base/ObserverList;

    invoke-virtual {v0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    return-void
.end method

.method private destroyAutoDetector()V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    :cond_0
    return-void
.end method

.method public static fakeConnectionSubtypeChanged(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionSubtypeChange(I)V

    return-void
.end method

.method public static fakeDefaultNetwork(JI)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p2, p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(IJ)V

    return-void
.end method

.method public static fakeNetworkConnected(JI)V
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v1

    invoke-virtual {v1, p0, p1, p2, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfNetworkConnect(JIZ)V

    return-void
.end method

.method public static fakeNetworkDisconnected(J)V
    .locals 2

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v1

    invoke-virtual {v1, p0, p1, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfNetworkDisconnect(JZ)V

    return-void
.end method

.method public static fakeNetworkSoonToBeDisconnected(J)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfNetworkSoonToDisconnect(J)V

    return-void
.end method

.method public static fakePurgeActiveNetworkList([J)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversToPurgeActiveNetworkList([J)V

    return-void
.end method

.method public static forceConnectivityState(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Z)V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->forceConnectivityStateInternal(Z)V

    return-void
.end method

.method private forceConnectivityStateInternal(Z)V
    .locals 4

    iget v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eq v0, p1, :cond_2

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x6

    :goto_1
    invoke-direct {p0, v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionType(I)V

    xor-int/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionSubtypeChange(I)V

    :cond_2
    return-void
.end method

.method private forceUpdateNetworkType()V
    .locals 3

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v0

    iget v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v2

    if-eq v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v0

    iput v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    invoke-virtual {p0, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(I)V

    :cond_0
    return-void
.end method

.method public static forceUpdateNetworkTypeInfo()V
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->forceUpdateNetworkType()V

    return-void
.end method

.method public static getAutoDetectorForTest()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    iget-object v0, v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    return-object v0
.end method

.method public static getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    return-object v0
.end method

.method public static init()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    if-nez v0, :cond_0

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    :cond_0
    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    return-object v0
.end method

.method public static isInitialized()Z
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isOnline()Z
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getCurrentConnectionType()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isProcessBoundToNetwork()Z
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->isProcessBoundToNetworkInternal()Z

    move-result v0

    return v0
.end method

.method private isProcessBoundToNetworkInternal()Z
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v3, 0x1

    if-ge v0, v1, :cond_2

    invoke-static {}, Landroid/net/ConnectivityManager;->getProcessDefaultNetwork()Landroid/net/Network;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2

    :cond_2
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/base/compat/ApiHelperForM;->getBoundNetworkForProcess(Landroid/net/ConnectivityManager;)Landroid/net/Network;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    :cond_3
    return v2
.end method

.method private notifyObserversOfConnectionTypeChange(IJ)V
    .locals 9

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-object v5, p0

    move v6, p1

    move-wide v7, p2

    invoke-interface/range {v2 .. v8}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;->notifyConnectionTypeChanged(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;IJ)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Lcom/ttnet/gsdk/org/chromium/base/ObserverList;

    invoke-virtual {p2}, Lcom/ttnet/gsdk/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;

    invoke-interface {p3, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;->onConnectionTypeChanged(I)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static registerToReceiveNotificationsAlways()V
    .locals 3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyAlwaysRegister;

    invoke-direct {v1}, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyAlwaysRegister;-><init>()V

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    return-void
.end method

.method public static removeConnectionTypeObserver(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .locals 1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->removeConnectionTypeObserverInternal(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V

    return-void
.end method

.method private removeConnectionTypeObserverInternal(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$ConnectionTypeObserver;)V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mConnectionTypeObservers:Lcom/ttnet/gsdk/org/chromium/base/ObserverList;

    invoke-virtual {v0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    return-void
.end method

.method public static resetInstanceForTests(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;)V
    .locals 0

    sput-object p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->sInstance:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    return-void
.end method

.method public static setAutoDetectConnectivityState(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    return-void
.end method

.method public static setAutoDetectConnectivityState(Z)V
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getInstance()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    move-result-object v0

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;

    invoke-direct {v1}, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityStateInternal(ZLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    return-void
.end method

.method private setAutoDetectConnectivityStateInternal(ZLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez p1, :cond_1

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$1;

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$1;-><init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;)V

    invoke-direct {p1, v0, p2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;-><init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    invoke-virtual {p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->updateCurrentConnectionType(I)V

    invoke-virtual {p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionSubtypeChange(I)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->destroyAutoDetector()V

    :cond_1
    :goto_0
    return-void
.end method

.method private updateCurrentConnectionType(I)V
    .locals 0

    iput p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(I)V

    return-void
.end method


# virtual methods
.method public addNativeObserver(J)V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getCurrentConnectionSubtype()I
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getCurrentConnectionType()I
    .locals 1

    iget v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mCurrentConnectionType:I

    return v0
.end method

.method public getCurrentDefaultNetId()J
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getDefaultNetId()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public getCurrentNetworksAndTypes()[J
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [J

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getNetworksAndTypes()[J

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getCurrentVpnNetId()J
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getVpnNetId()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method notifyObserversOfConnectionSubtypeChange(I)V
    .locals 5

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;->notifyMaxBandwidthChanged(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method notifyObserversOfConnectionTypeChange(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->getCurrentDefaultNetId()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->notifyObserversOfConnectionTypeChange(IJ)V

    return-void
.end method

.method notifyObserversOfNetworkConnect(JIZ)V
    .locals 10

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-object v5, p0

    move-wide v6, p1

    move v8, p3

    move v9, p4

    invoke-interface/range {v2 .. v9}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;->notifyOfNetworkConnect(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;JIZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method notifyObserversOfNetworkDisconnect(JZ)V
    .locals 9

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-object v5, p0

    move-wide v6, p1

    move v8, p3

    invoke-interface/range {v2 .. v8}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;->notifyOfNetworkDisconnect(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;JZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method notifyObserversOfNetworkSoonToDisconnect(J)V
    .locals 8

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    move-object v5, p0

    move-wide v6, p1

    invoke-interface/range {v2 .. v7}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;->notifyOfNetworkSoonToDisconnect(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method notifyObserversToPurgeActiveNetworkList([J)V
    .locals 5

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierJni;->get()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-interface {v2, v3, v4, p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier$Natives;->notifyPurgeActiveNetworkList(JLcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;[J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public registerNetworkCallbackFailed()Z
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mAutoDetector:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->registerNetworkCallbackFailed()Z

    move-result v0

    :goto_0
    return v0
.end method

.method public removeNativeObserver(J)V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->mNativeChangeNotifiers:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
