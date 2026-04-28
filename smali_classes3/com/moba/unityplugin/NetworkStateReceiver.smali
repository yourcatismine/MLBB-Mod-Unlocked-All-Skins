.class public Lcom/moba/unityplugin/NetworkStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NetworkStateReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NetworkStateReceiver"

.field private static mIsMobileConnected:Z

.field private static mIsVPNConnected:Z

.field private static mIsWIFIConnected:Z

.field private static mNetWorkStateChangedCallbackList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static AddListener(Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private OnStateChanged()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;->OnNotify()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static RemoveListener(Lcom/moba/unityplugin/NetworkStateReceiver$IStateChangedCallback;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mNetWorkStateChangedCallbackList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public static isMobileConnected()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsMobileConnected:Z

    return v0
.end method

.method public static isVPNConnected()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsVPNConnected:Z

    return v0
.end method

.method public static isWIFIConnected()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsWIFIConnected:Z

    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    const/4 p2, 0x0

    sput-boolean p2, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsWIFIConnected:Z

    sput-boolean p2, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsMobileConnected:Z

    sput-boolean p2, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsVPNConnected:Z

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x15

    const-string v2, "onReceive, VPN: is connected"

    const-string v3, "onReceive, Mobile: is connected"

    const-string v4, "onReceive, WIFI: is connected"

    const/16 v5, 0x11

    const-string v6, "connectivity"

    const-string v7, "NetworkStateReceiver"

    const/4 v8, 0x1

    if-ge v0, v1, :cond_2

    :try_start_1
    invoke-virtual {p1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-virtual {p1, v8}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    sput-boolean v8, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsWIFIConnected:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v7, v4}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1, p2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p2

    if-eqz p2, :cond_1

    sput-boolean v8, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsMobileConnected:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {v7, v3}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1, v5}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_6

    sput-boolean v8, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsVPNConnected:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {v7, v2}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    invoke-virtual {p1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    :goto_0
    array-length v1, v0

    if-ge p2, v1, :cond_6

    aget-object v1, v0, p2

    invoke-virtual {p1, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    if-ne v1, v8, :cond_3

    sput-boolean v8, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsWIFIConnected:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {v7, v4}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-nez v1, :cond_4

    aget-object v1, v0, p2

    invoke-virtual {p1, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    if-eqz v1, :cond_5

    const/16 v6, 0xc

    invoke-virtual {v1, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_5

    sput-boolean v8, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsMobileConnected:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {v7, v3}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    if-ne v1, v5, :cond_5

    sput-boolean v8, Lcom/moba/unityplugin/NetworkStateReceiver;->mIsVPNConnected:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {v7, v2}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_6
    :goto_2
    invoke-direct {p0}, Lcom/moba/unityplugin/NetworkStateReceiver;->OnStateChanged()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method
