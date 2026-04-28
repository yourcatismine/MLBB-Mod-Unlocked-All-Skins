.class public Lcom/vivo/VAPT/VaptImpl;
.super Ljava/lang/Object;
.source "VaptImpl.java"


# static fields
.field public static final FLAG_CALLBACK_GAME:I = 0x2

.field public static FLAG_CALLBACK_INTERPOLATION_FRAME:I = 0x20

.field public static FLAG_CALLBACK_NET_RATE:I = 0x1

.field public static FLAG_CALLBACK_SUPER_RESOLUTION:I = 0x10

.field public static FLAG_CALLBACK_TEMP_LEVEL:I = 0x4

.field public static FLAG_CALLBACK_UNALLOCATED_KEY1:I = 0x40

.field public static FLAG_CALLBACK_UNALLOCATED_KEY2:I = 0x80

.field public static final FLAG_CALLBACK_VAPT:I = 0x8

.field static LOCALSERVER_BUFFER_SIZE:I = 0x0

.field public static NET_OPT_FLAG:I = 0x100

.field static SOCKET_ADDRESS:Ljava/lang/String; = null

.field private static TAG:Ljava/lang/String; = "VaptImpl"

.field static arrayList:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static isSupported:Z = false

.field private static isdebug:Z = false

.field static localSocket:Landroid/net/LocalSocket; = null

.field private static mGAMEFuncitonName:Ljava/lang/String; = null

.field private static mGameObjectName:Ljava/lang/String; = null

.field private static mVAPTFunctionName:Ljava/lang/String; = null

.field private static permissionCode:Ljava/lang/String; = "4c1c7018ffbf61069e747aad8bbe036a498c5101ea71200928e9a7690eea52ab"

.field static receiveSocket:Landroid/net/LocalSocket;

.field static serverSocket:Landroid/net/LocalServerSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/vivo/VAPT/VaptImpl;->arrayList:Ljava/util/List;

    new-instance v0, Landroid/net/LocalSocket;

    invoke-direct {v0}, Landroid/net/LocalSocket;-><init>()V

    sput-object v0, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    new-instance v0, Landroid/net/LocalSocket;

    invoke-direct {v0}, Landroid/net/LocalSocket;-><init>()V

    sput-object v0, Lcom/vivo/VAPT/VaptImpl;->receiveSocket:Landroid/net/LocalSocket;

    const-string v0, "perfsdkmon"

    sput-object v0, Lcom/vivo/VAPT/VaptImpl;->SOCKET_ADDRESS:Ljava/lang/String;

    const/16 v0, 0x800

    sput v0, Lcom/vivo/VAPT/VaptImpl;->LOCALSERVER_BUFFER_SIZE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static CloseLocalSocket(Ljava/lang/String;)V
    .locals 3

    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread interrupted: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static ConnectLocalSocket(Ljava/lang/String;)Z
    .locals 3

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    invoke-virtual {p0}, Landroid/net/LocalSocket;->isConnected()Z

    move-result p0

    return p0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread interrupted: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static ConnectServerSocket(Ljava/lang/String;)Z
    .locals 4

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 p0, 0x0

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->receiveSocket:Landroid/net/LocalSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/LocalSocket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Thread interrupted: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public static IsSupport()Z
    .locals 1

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isSupported:Z

    return v0
.end method

.method public static RegisterScreenReceiver(Landroid/app/Activity;)V
    .locals 3

    new-instance v0, Lcom/vivo/VAPT/VaptImpl$2;

    invoke-direct {v0}, Lcom/vivo/VAPT/VaptImpl$2;-><init>()V

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public static WriteLocalSocket(Ljava/lang/String;)Z
    .locals 3

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/vivo/VAPT/VaptImpl$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread interrupted: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    return v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->mVAPTFunctionName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->mGAMEFuncitonName:Ljava/lang/String;

    return-object v0
.end method

.method public static callbackInit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sput-object p0, Lcom/vivo/VAPT/VaptImpl;->mGameObjectName:Ljava/lang/String;

    sput-object p1, Lcom/vivo/VAPT/VaptImpl;->mVAPTFunctionName:Ljava/lang/String;

    sput-object p2, Lcom/vivo/VAPT/VaptImpl;->mGAMEFuncitonName:Ljava/lang/String;

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->registerVaptCallback()V

    sget-boolean p1, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz p1, :cond_0

    sget-object p1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, " ,callbackInit gameObjectName:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ,mVAPTFunctionName:"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->mVAPTFunctionName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->mGAMEFuncitonName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static checkPermission()Z
    .locals 4

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,checkPermission:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v2

    sget-object v3, Lcom/vivo/VAPT/VaptImpl;->permissionCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/vivo/vturbo/VturboManager;->checkPermission(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->permissionCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/vivo/vturbo/VturboManager;->checkPermission(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static getApiVersion()I
    .locals 4

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vivo/vturbo/VturboManager;->getApiVersion()I

    move-result v0

    sget-boolean v1, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ,getApiVersion:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method private static getServiceName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x7

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const-string p0, "SERVICE_TYPE_THERMAL"

    goto :goto_0

    :cond_1
    const-string p0, "SERVICE_TYPE_BATTERY"

    goto :goto_0

    :cond_2
    const-string p0, "SERVICE_TYPE_CPU_GPU_BASE"

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$CloseLocalSocket$2()V
    .locals 4

    :try_start_0
    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "localSocket:closeLocalSocket,error"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method static synthetic lambda$ConnectLocalSocket$0(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    sput-object p0, Lcom/vivo/VAPT/VaptImpl;->SOCKET_ADDRESS:Ljava/lang/String;

    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    invoke-virtual {p0}, Landroid/net/LocalSocket;->isConnected()Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    new-instance v0, Landroid/net/LocalSocketAddress;

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->SOCKET_ADDRESS:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    sget-boolean p0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz p0, :cond_1

    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    const-string v0, " ,ConnectLocalSocket isConnected"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "localSocket:ConnectLocalSocket,error"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$ConnectServerSocket$3(Ljava/lang/String;)V
    .locals 3

    sput-object p0, Lcom/vivo/VAPT/VaptImpl;->SOCKET_ADDRESS:Ljava/lang/String;

    :try_start_0
    new-instance v0, Landroid/net/LocalServerSocket;

    invoke-direct {v0, p0}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/vivo/VAPT/VaptImpl;->serverSocket:Landroid/net/LocalServerSocket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object p0

    sput-object p0, Lcom/vivo/VAPT/VaptImpl;->receiveSocket:Landroid/net/LocalSocket;

    sget v0, Lcom/vivo/VAPT/VaptImpl;->LOCALSERVER_BUFFER_SIZE:I

    invoke-virtual {p0, v0}, Landroid/net/LocalSocket;->setReceiveBufferSize(I)V

    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->receiveSocket:Landroid/net/LocalSocket;

    sget v0, Lcom/vivo/VAPT/VaptImpl;->LOCALSERVER_BUFFER_SIZE:I

    invoke-virtual {p0, v0}, Landroid/net/LocalSocket;->setSendBufferSize(I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "localSocket:ConnectServerSocket4,error"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :catch_1
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "localSocket:ConnectServerSocket2,error"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$WriteLocalSocket$1(Ljava/lang/String;)V
    .locals 4

    const-string v0, " ,WriteLocalSocket message:"

    const-string v1, " ,WriteLocalSocket isConnected:"

    :try_start_0
    sget-boolean v2, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->isConnected()Z

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->isConnected()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    sget-boolean v1, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->localSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "localSocket:writeLocalSocket,error"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public static registerVaptCallback()V
    .locals 3

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    const-string v1, " ,registerVaptCallback"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v0, Lcom/vivo/VAPT/VaptImpl$1;

    invoke-direct {v0}, Lcom/vivo/VAPT/VaptImpl$1;-><init>()V

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v0, v2}, Lcom/vivo/vturbo/VturboManager;->registerCallBack(Lcom/vivo/vturbo/CallBack;I)V

    return-void
.end method

.method private static testReadShareMemoryData(Landroid/os/ParcelFileDescriptor;)V
    .locals 5

    const-string/jumbo v0, "testReadShareMemoryData firstDataInt = "

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "testReadShareMemoryData parcelFileDescriptor "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1

    invoke-static {p0}, Landroid/os/SharedMemory;->fromFileDescriptor(Landroid/os/ParcelFileDescriptor;)Landroid/os/SharedMemory;

    move-result-object p0

    :try_start_0
    invoke-virtual {p0}, Landroid/os/SharedMemory;->mapReadOnly()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    sget-object v3, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Landroid/os/SharedMemory;->close()V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    invoke-virtual {p0}, Landroid/os/SharedMemory;->close()V

    throw v0

    :cond_0
    sget-object p0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "vaptTestShareMemory parcelFileDescriptor = null"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public static vaptInit()I
    .locals 3

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->vaptSupported()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,vaptInit:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/vivo/vturbo/VturboManager;->vapt_init()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vivo/vturbo/VturboManager;->vapt_init()I

    move-result v0

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static vaptQueryShareMemoryConfig()Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/vivo/vturbo/VturboManager;->vapt_getAshmemConfig([IZ)Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ,vaptQueryShareMemoryConfig result:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v0
.end method

.method public static vaptRegisterThread(I[I)V
    .locals 3

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->getApiVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/vivo/vturbo/VturboManager;->registerCriticalThreads(I[I)I

    move-result p0

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,vaptRegisterThread result:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " ,result:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static vaptRelease()I
    .locals 4

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vivo/vturbo/VturboManager;->vapt_release()I

    move-result v0

    sget-boolean v1, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ,vaptRelease:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public static vaptSetVaptConfigCpuGpuMonitorPeriod(I)V
    .locals 1

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/vivo/vturbo/VturboManager;->vapt_cpuGpuBaseMonitorPeriod(I)I

    return-void
.end method

.method public static vaptStartService(I)I
    .locals 4

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->arrayList:Ljava/util/List;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->arrayList:Ljava/util/List;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/vivo/vturbo/VturboManager;->vapt_start(I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "startService "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/vivo/VAPT/VaptImpl;->getServiceName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-boolean v1, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ,vaptStartService result:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ,info:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v0
.end method

.method public static vaptStopService(I)I
    .locals 3

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/vivo/vturbo/VturboManager;->vapt_stop(I)I

    move-result p0

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,vaptStopService:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p0
.end method

.method public static vaptSupported()Z
    .locals 3

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vivo/vturbo/VturboManager;->vapt_isSupported()Z

    move-result v0

    sput-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isSupported:Z

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,vaptSupported:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v2, Lcom/vivo/VAPT/VaptImpl;->isSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isSupported:Z

    return v0
.end method

.method public static vaptTestShareMemory()V
    .locals 1

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vivo/vturbo/VturboManager;->vapt_getAshmem()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    invoke-static {v0}, Lcom/vivo/VAPT/VaptImpl;->testReadShareMemoryData(Landroid/os/ParcelFileDescriptor;)V

    return-void
.end method

.method public static vaptUnRegisterThread([I)V
    .locals 3

    invoke-static {}, Lcom/vivo/VAPT/VaptImpl;->getApiVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/vivo/vturbo/VturboManager;->getInstance()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/vivo/vturbo/VturboManager;->unRegisterCriticalThreads([I)I

    move-result p0

    sget-boolean v0, Lcom/vivo/VAPT/VaptImpl;->isdebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/vivo/VAPT/VaptImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,vaptUnRegisterThread result:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
