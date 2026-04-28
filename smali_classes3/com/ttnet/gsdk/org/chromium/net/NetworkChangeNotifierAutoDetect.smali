.class public Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;
.super Landroid/content/BroadcastReceiver;
.source "NetworkChangeNotifierAutoDetect.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;,
        Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NetworkChangeNotifierAutoDetect"

.field private static final UNKNOWN_LINK_SPEED:I = -0x1


# instance fields
.field private mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

.field private mDefaultNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

.field private final mHandler:Landroid/os/Handler;

.field private mIgnoreNextBroadcast:Z

.field private final mIntentFilter:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

.field private final mLooper:Landroid/os/Looper;

.field private mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

.field private mNetworkRequest:Landroid/net/NetworkRequest;

.field private mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

.field private final mObserver:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

.field private mRegisterNetworkCallbackFailed:Z

.field private mRegistered:Z

.field private final mRegistrationPolicy:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

.field private mShouldSignalObserver:Z

.field private mWifiManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;)V
    .locals 2

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mLooper:Landroid/os/Looper;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-ge p1, v0, :cond_0

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    const/4 v1, 0x0

    if-lt p1, v0, :cond_1

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    invoke-direct {p1, p0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;-><init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;)V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    new-instance p1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkRequest:Landroid/net/NetworkRequest;

    goto :goto_0

    :cond_1
    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkRequest:Landroid/net/NetworkRequest;

    :goto_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_2

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

    invoke-direct {p1, p0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;-><init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;)V

    move-object v1, p1

    :cond_2
    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object p1

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

    invoke-direct {p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;-><init>()V

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIntentFilter:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    iput-boolean p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    iput-object p2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    invoke-virtual {p2, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;->init(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    return-void
.end method

.method static synthetic access$000(II)I
    .locals 0

    invoke-static {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->convertToConnectionType(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;
    .locals 0

    invoke-static {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    return p0
.end method

.method static synthetic access$300(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChanged()V

    return-void
.end method

.method static synthetic access$400(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    return-object p0
.end method

.method static synthetic access$500(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    return-object p0
.end method

.method static synthetic access$600(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$900(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    return p0
.end method

.method static synthetic access$902(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    return p1
.end method

.method private assertOnThread()V
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/BuildConfig;->DCHECK_IS_ON:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->onThread()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must be called on NetworkChangeNotifierAutoDetect thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private connectionTypeChanged()V
    .locals 3

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getCurrentNetworkState()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v2

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkIdentifier()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getNetworkIdentifier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getDnsServers()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getDnsServers()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isPrivateDnsActive()Z

    move-result v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->isPrivateDnsActive()Z

    move-result v2

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getPrivateDnsServerName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getPrivateDnsServerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->onConnectionTypeChanged(I)V

    :cond_1
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionType()I

    move-result v2

    if-ne v1, v2, :cond_2

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    invoke-virtual {v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v2

    if-eq v1, v2, :cond_3

    :cond_2
    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;->getConnectionSubtype()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->onConnectionSubtypeChanged(I)V

    :cond_3
    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkState:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    return-void
.end method

.method private static convertToConnectionType(II)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x5

    if-eqz p0, :cond_4

    const/4 v3, 0x1

    if-eq p0, v3, :cond_3

    if-eq p0, v1, :cond_4

    if-eq p0, v2, :cond_4

    const/4 p1, 0x6

    if-eq p0, p1, :cond_2

    const/4 p1, 0x7

    if-eq p0, p1, :cond_1

    const/16 p1, 0x9

    if-eq p0, p1, :cond_0

    return v0

    :cond_0
    return v3

    :cond_1
    return p1

    :cond_2
    return v2

    :cond_3
    const/4 p0, 0x2

    return p0

    :cond_4
    const/16 p0, 0x14

    if-eq p1, p0, :cond_5

    packed-switch p1, :pswitch_data_0

    return v0

    :pswitch_0
    return v2

    :pswitch_1
    return v1

    :pswitch_2
    const/4 p0, 0x3

    return p0

    :cond_5
    const/16 p0, 0x8

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private static getAllNetworksFiltered(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;
    .locals 8

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getAllNetworksUnfiltered()[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v5, v0, v3

    invoke-virtual {v5, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v5}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    if-eqz v6, :cond_3

    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    :cond_1
    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {p0, v5}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->vpnAccessible(Landroid/net/Network;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 p0, 0x1

    new-array p0, p0, [Landroid/net/Network;

    aput-object v5, p0, v2

    return-object p0

    :cond_2
    add-int/lit8 v6, v4, 0x1

    aput-object v5, v0, v4

    move v4, v6

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    invoke-static {v0, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/net/Network;

    return-object p0
.end method

.method public static networkToNetId(Landroid/net/Network;)J
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/compat/ApiHelperForM;->getNetworkHandle(Landroid/net/Network;)J

    move-result-wide v0

    return-wide v0

    :cond_0
    invoke-virtual {p0}, Landroid/net/Network;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private onThread()Z
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mLooper:Landroid/os/Looper;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private runOnThread(Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->onThread()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->assertOnThread()V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;->destroy()V

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->unregister()V

    return-void
.end method

.method public getCurrentNetworkState()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    invoke-virtual {v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getNetworkState(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkState;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultNetId()J
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_0

    return-wide v2

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getDefaultNetwork()Landroid/net/Network;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v2

    :goto_0
    return-wide v2
.end method

.method public getNetworksAndTypes()[J
    .locals 9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    new-array v0, v2, [J

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [J

    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v5, v0, v2

    add-int/lit8 v6, v4, 0x1

    invoke-static {v5}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v7

    aput-wide v7, v1, v4

    add-int/lit8 v4, v6, 0x1

    iget-object v7, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-virtual {v7, v5}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->getConnectionType(Landroid/net/Network;)I

    move-result v5

    int-to-long v7, v5

    aput-wide v7, v1, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method getRegistrationPolicy()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistrationPolicy:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;

    return-object v0
.end method

.method public getVpnNetId()J
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_0

    return-wide v2

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->getVpnNetId()J

    move-result-wide v2

    :goto_0
    return-wide v2
.end method

.method isReceiverRegisteredForTesting()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    return v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    new-instance p1, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;

    invoke-direct {p1, p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$1;-><init>(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->runOnThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public register()V
    .locals 7

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->assertOnThread()V

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChanged()V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->connectionTypeChanged()V

    :cond_1
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v3, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0, v3}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_4

    :try_start_1
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v4, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIntentFilter:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$NetworkConnectivityIntentFilter;

    invoke-virtual {v0, p0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    iput-boolean v2, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mIgnoreNextBroadcast:Z

    :cond_4
    :goto_2
    iput-boolean v3, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;->initializeVpnInPlace()V

    :try_start_2
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    iget-object v4, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkRequest:Landroid/net/NetworkRequest;

    iget-object v5, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    iget-object v6, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v4, v5, v6}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    iput-boolean v3, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegisterNetworkCallbackFailed:Z

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    :goto_3
    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegisterNetworkCallbackFailed:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mShouldSignalObserver:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->getAllNetworksFiltered(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;Landroid/net/Network;)[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    new-array v1, v1, [J

    :goto_4
    array-length v3, v0

    if-ge v2, v3, :cond_5

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->networkToNetId(Landroid/net/Network;)J

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mObserver:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;

    invoke-interface {v0, v1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$Observer;->purgeActiveNetworkList([J)V

    :cond_6
    return-void
.end method

.method public registerNetworkCallbackFailed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegisterNetworkCallbackFailed:Z

    return v0
.end method

.method setConnectivityManagerDelegateForTests(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    return-void
.end method

.method setWifiManagerDelegateForTests(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mWifiManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$WifiManagerDelegate;

    return-void
.end method

.method public unregister()V
    .locals 2

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->assertOnThread()V

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mRegistered:Z

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$MyNetworkCallback;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-virtual {v1, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    :cond_1
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mDefaultNetworkCallback:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$DefaultNetworkCallback;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;->mConnectivityManagerDelegate:Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;

    invoke-virtual {v1, v0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$ConnectivityManagerDelegate;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :goto_0
    return-void
.end method
