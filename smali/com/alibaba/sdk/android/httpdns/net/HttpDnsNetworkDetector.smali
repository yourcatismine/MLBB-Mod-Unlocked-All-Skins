.class public Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector$a;
    }
.end annotation


# static fields
.field private static final IPV4_ONLY:I = 0x1

.field private static final IPV6_ONLY:I = 0x2

.field private static final IP_DUAL_STACK:I = 0x3

.field private static final IP_STACK_UNKNOWN:I


# instance fields
.field private cache:Lcom/alibaba/sdk/android/httpdns/NetType;

.field private checkInterface:Z

.field private context:Landroid/content/Context;

.field private disableCache:Z

.field private hostToCheckNetType:Ljava/lang/String;

.field private worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "NetType"

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/c;->a(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->worker:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->checkInterface:Z

    const-string/jumbo v0, "www.taobao.com"

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->hostToCheckNetType:Ljava/lang/String;

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->none:Lcom/alibaba/sdk/android/httpdns/NetType;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->disableCache:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$302(Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;Lcom/alibaba/sdk/android/httpdns/NetType;)Lcom/alibaba/sdk/android/httpdns/NetType;
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1
.end method

.method static synthetic access$400(Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;
    .locals 0

    invoke-direct {p0, p1}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->detectNetType(Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;

    move-result-object p0

    return-object p0
.end method

.method private detectNetType(Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;
    .locals 10

    const-string v0, "ipdetector type is "

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->context:Landroid/content/Context;

    :try_start_0
    const-string v1, "com.aliyun.ams.ipdetector.Inet64Util"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iget-boolean v2, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->checkInterface:Z

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_3

    const-string v0, "getIpStack"

    new-array v2, v7, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v2, v6

    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v7, [Ljava/lang/Object;

    aput-object p1, v1, v6

    invoke-virtual {v0, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_0

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->both:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_0
    if-ne p1, v7, :cond_1

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->v4:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_1
    if-ne p1, v3, :cond_2

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->v6:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_2
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->none:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_3
    const-string v2, "getIpStackCheckLocal"

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v8, v6

    invoke-virtual {v1, v2, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v7, [Ljava/lang/Object;

    aput-object p1, v2, v6

    invoke-virtual {v1, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_4
    if-ne p1, v4, :cond_6

    invoke-direct {p0}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->getNetTypeByHost()Lcom/alibaba/sdk/android/httpdns/NetType;

    move-result-object p1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->v4:Lcom/alibaba/sdk/android/httpdns/NetType;

    if-ne p1, v0, :cond_5

    return-object p1

    :cond_5
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->both:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_6
    if-ne p1, v7, :cond_7

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->v4:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_7
    if-ne p1, v3, :cond_8

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->v6:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_8
    sget-object p1, Lcom/alibaba/sdk/android/httpdns/NetType;->none:Lcom/alibaba/sdk/android/httpdns/NetType;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    nop

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "ipdetector not exist."

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    :cond_9
    invoke-direct {p0}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->getNetTypeByHost()Lcom/alibaba/sdk/android/httpdns/NetType;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance()Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;
    .locals 1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector$a;->a()Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;

    move-result-object v0

    return-object v0
.end method

.method private static getIpStackByHost(Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_2

    aget-object v3, p0, v1

    instance-of v4, v3, Ljava/net/Inet4Address;

    if-eqz v4, :cond_0

    or-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    instance-of v3, v3, Ljava/net/Inet6Address;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_1

    or-int/lit8 v2, v2, 0x2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v2

    :catch_0
    return v0
.end method

.method private getNetTypeByHost()Lcom/alibaba/sdk/android/httpdns/NetType;
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->hostToCheckNetType:Ljava/lang/String;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->getIpStackByHost(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->both:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->v4:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object v0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->v6:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object v0

    :cond_2
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->none:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object v0
.end method


# virtual methods
.method public cleanCache(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->disableCache:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/NetType;->none:Lcom/alibaba/sdk/android/httpdns/NetType;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->context:Landroid/content/Context;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector$1;

    invoke-direct {v0, p0}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector$1;-><init>(Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public disableCache(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->disableCache:Z

    return-void
.end method

.method public getNetType(Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;
    .locals 3

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->disableCache:Z

    const-string v1, "ipdetector type is "

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->detectNetType(Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;

    move-result-object p1

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/NetType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_0
    return-object p1

    :cond_1
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    sget-object v2, Lcom/alibaba/sdk/android/httpdns/NetType;->none:Lcom/alibaba/sdk/android/httpdns/NetType;

    if-eq v0, v2, :cond_2

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1

    :cond_2
    invoke-direct {p0, p1}, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->detectNetType(Landroid/content/Context;)Lcom/alibaba/sdk/android/httpdns/NetType;

    move-result-object p1

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->e()Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/NetType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->d(Ljava/lang/String;)V

    :cond_3
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->cache:Lcom/alibaba/sdk/android/httpdns/NetType;

    return-object p1
.end method

.method public setCheckInterface(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->checkInterface:Z

    return-void
.end method

.method public setHostToCheckNetType(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/net/HttpDnsNetworkDetector;->hostToCheckNetType:Ljava/lang/String;

    return-void
.end method
