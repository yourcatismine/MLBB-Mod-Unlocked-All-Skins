.class public Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;
.super Ljava/lang/Object;
.source "Ipv6ConnectionManager.java"


# static fields
.field private static final IPV4_PROBE_ADDRESS:Ljava/lang/String; = "8.8.8.8"

.field private static final IPV6_PROBE_ADDRESS:Ljava/lang/String; = "2001:4860:4860::8888"

.field private static final TAG:Ljava/lang/String; = "veHttpDns"

.field private static final mIsIpv4GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final mIsIpv6GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv6GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv4GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static detectNetworkReachable()V
    .locals 2

    sget-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv6GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-string v1, "2001:4860:4860::8888"

    invoke-static {v1}, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->isGloballyReachable(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    sget-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv4GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-string v1, "8.8.8.8"

    invoke-static {v1}, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->isGloballyReachable(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public static getIpv6GloballyReachable()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv6GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method public static ipv6Only()Z
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv4GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->mIsIpv6GloballyReachable:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isGloballyReachable(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/DatagramSocket;

    invoke-direct {v2}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v1, Ljava/net/InetSocketAddress;

    const/16 v3, 0x35

    invoke-direct {v1, p0, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v1}, Ljava/net/DatagramSocket;->connect(Ljava/net/SocketAddress;)V

    invoke-virtual {v2}, Ljava/net/DatagramSocket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p0

    instance-of v1, p0, Ljava/net/Inet6Address;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    const-string v3, "2001:0000"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v2}, Ljava/net/DatagramSocket;->close()V

    goto :goto_3

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_1

    :catch_0
    nop

    move-object v1, v2

    goto :goto_2

    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    :cond_2
    throw p0

    :catch_1
    nop

    :goto_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    :cond_3
    :goto_3
    return v0
.end method
