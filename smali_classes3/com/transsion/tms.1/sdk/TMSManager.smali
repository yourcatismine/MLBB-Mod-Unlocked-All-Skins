.class public final Lcom/transsion/tms/sdk/TMSManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/transsion/tms/sdk/TMSManager$c;,
        Lcom/transsion/tms/sdk/TMSManager$d;
    }
.end annotation


# static fields
.field private static final ACTION_TMS_SERVER:Ljava/lang/String; = "com.transsion.tms.sdk.TMS_SERVER"

.field private static final APP_CHECK_GUID:Ljava/lang/String; = "checkGuid"

.field private static final APP_IDENTITY_KEY:Ljava/lang/String; = "com.transsion.tms.sdk.AUTH_CODE"

.field private static final APP_PACKAGE_KEY:Ljava/lang/String; = "package"

.field private static final BINDSERVICE:I = 0x2

.field private static final REGISTER_STATE_FAILED:I = 0x0

.field private static final REGISTER_STATE_SUCCEED:I = 0x1

.field private static final REQUESTWITHOKHTTP:I = 0x1

.field private static final TAG:Ljava/lang/String; = "Tran_TMSManager"

.field private static mTMSManager:Lcom/transsion/tms/sdk/TMSManager;


# instance fields
.field private isDebugMode:Z

.field private mAppForegroundListener:Lcom/transsion/tms/sdk/TMSManager$c;

.field private mClientRegisterState:I

.field private mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

.field private mContext:Landroid/app/Application;

.field private mHandler:Landroid/os/Handler;

.field private mNotifyAppStartCompleted:Z

.field private mServerConnection:Lcom/transsion/tms/sdk/TMSManager$d;

.field private mTMSCallback:Lcom/transsion/tms/sdk/aidl/ITMSCallback;

.field private mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    new-instance v1, Lcom/transsion/tms/sdk/TMSManager$d;

    invoke-direct {v1, p0, v0}, Lcom/transsion/tms/sdk/TMSManager$d;-><init>(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/TMSManager$a;)V

    iput-object v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mServerConnection:Lcom/transsion/tms/sdk/TMSManager$d;

    const/4 v1, 0x0

    iput v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    iput-boolean v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mNotifyAppStartCompleted:Z

    iput-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    new-instance p1, Lcom/transsion/tms/sdk/TMSManager$c;

    invoke-direct {p1, p0, v0}, Lcom/transsion/tms/sdk/TMSManager$c;-><init>(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/TMSManager$a;)V

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mAppForegroundListener:Lcom/transsion/tms/sdk/TMSManager$c;

    return-void
.end method

.method public static synthetic access$1000(Lcom/transsion/tms/sdk/TMSManager;)Landroid/app/Application;
    .locals 0

    iget-object p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    return-object p0
.end method

.method public static synthetic access$1100(Lcom/transsion/tms/sdk/TMSManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mNotifyAppStartCompleted:Z

    return p0
.end method

.method public static synthetic access$1102(Lcom/transsion/tms/sdk/TMSManager;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mNotifyAppStartCompleted:Z

    return p1
.end method

.method public static synthetic access$1202(Lcom/transsion/tms/sdk/TMSManager;I)I
    .locals 0

    iput p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    return p1
.end method

.method public static synthetic access$1300(Lcom/transsion/tms/sdk/TMSManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/transsion/tms/sdk/TMSManager;->isDebugMode:Z

    return p0
.end method

.method public static synthetic access$1400(Lcom/transsion/tms/sdk/TMSManager;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static synthetic access$200(Lcom/transsion/tms/sdk/TMSManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/transsion/tms/sdk/TMSManager;->sendRequstWithOkHTTP()V

    return-void
.end method

.method public static synthetic access$300(Lcom/transsion/tms/sdk/TMSManager;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/transsion/tms/sdk/TMSManager;->getAppIdentity()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$400(Lcom/transsion/tms/sdk/TMSManager;Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/transsion/tms/sdk/TMSManager;->bindService(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$500(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/aidl/ITMSServer;
    .locals 0

    iget-object p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    return-object p0
.end method

.method public static synthetic access$502(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/aidl/ITMSServer;)Lcom/transsion/tms/sdk/aidl/ITMSServer;
    .locals 0

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    return-object p1
.end method

.method public static synthetic access$600(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/aidl/ITMSCallback;
    .locals 0

    iget-object p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSCallback:Lcom/transsion/tms/sdk/aidl/ITMSCallback;

    return-object p0
.end method

.method public static synthetic access$700(Lcom/transsion/tms/sdk/TMSManager;Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/transsion/tms/sdk/TMSManager;->registerClientInternal(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$800(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSConnectionListener;
    .locals 0

    iget-object p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    return-object p0
.end method

.method public static synthetic access$900(Lcom/transsion/tms/sdk/TMSManager;)Lcom/transsion/tms/sdk/TMSManager$c;
    .locals 0

    iget-object p0, p0, Lcom/transsion/tms/sdk/TMSManager;->mAppForegroundListener:Lcom/transsion/tms/sdk/TMSManager$c;

    return-object p0
.end method

.method private bindService(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bindService: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tran_TMSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string/jumbo v2, "server is not find"

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    const-string p1, "App authority value is null!!!"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    if-eqz p1, :cond_0

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    invoke-interface {p1}, Lcom/transsion/tms/sdk/TMSConnectionListener;->onServerBindFail()V

    :cond_0
    return v3

    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v4, "com.transsion.tms.sdk.TMS_SERVER"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/transsion/tms/sdk/TMSManager;->queryService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v4

    if-eqz v4, :cond_2

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const-string v0, "com.transsion.tms.sdk.AUTH_CODE"

    invoke-virtual {v5, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v6, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-virtual {v6}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "package"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v6, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v7, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "checkGuid"

    invoke-virtual {v6, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {v5, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :try_start_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    iget-object p2, p0, Lcom/transsion/tms/sdk/TMSManager;->mServerConnection:Lcom/transsion/tms/sdk/TMSManager$d;

    const/4 v0, 0x1

    invoke-virtual {p1, v5, p2, v0}, Landroid/app/Application;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Filed to bind service: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    if-eqz p1, :cond_3

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    invoke-interface {p1}, Lcom/transsion/tms/sdk/TMSConnectionListener;->onServerBindFail()V

    :cond_3
    return v3
.end method

.method private getAppIdentity()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v1, :cond_1

    const-string v2, "com.transsion.tms.sdk.AUTH_CODE"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :cond_1
    return-object v0
.end method

.method public static getTMSManager(Landroid/content/Context;)Lcom/transsion/tms/sdk/TMSManager;
    .locals 2

    sget-object v0, Lcom/transsion/tms/sdk/TMSManager;->mTMSManager:Lcom/transsion/tms/sdk/TMSManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/transsion/tms/sdk/TMSManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/transsion/tms/sdk/TMSManager;->mTMSManager:Lcom/transsion/tms/sdk/TMSManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/transsion/tms/sdk/TMSManager;

    invoke-direct {v1, p0}, Lcom/transsion/tms/sdk/TMSManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/transsion/tms/sdk/TMSManager;->mTMSManager:Lcom/transsion/tms/sdk/TMSManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSManager:Lcom/transsion/tms/sdk/TMSManager;

    return-object p0
.end method

.method private initHandler()V
    .locals 2

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "TMSHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Lcom/transsion/tms/sdk/TMSManager$a;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Lcom/transsion/tms/sdk/TMSManager$a;-><init>(Lcom/transsion/tms/sdk/TMSManager;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public static isNetworkAvailable(Landroid/content/Context;)Z
    .locals 3

    const-string v0, "Tran_TMSManager"

    const-string v1, "isNetworkAvailable: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-eqz p0, :cond_1

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private queryService(Landroid/content/Intent;)Landroid/content/ComponentName;
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const/high16 v0, 0x100000

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Landroid/content/ComponentName;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v1, v1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object p1, p1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1
    const-string p1, "Tran_TMSManager"

    const-string v0, "Not found TMS Server!!!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method private declared-synchronized registerClientInternal(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "Tran_TMSManager"

    const-string v2, "Client has registered !! only do registerCallback"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1}, Lcom/transsion/tms/sdk/TMSManager;->registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->registerClient()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v2, "Tran_TMSManager"

    const-string v3, "Client register success !!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iput v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    if-eqz p1, :cond_1

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSCallback:Lcom/transsion/tms/sdk/aidl/ITMSCallback;

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z

    move-result v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit p0

    return v0

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private sendRequstWithOkHTTP()V
    .locals 3

    const-string/jumbo v0, "sendRequstWithOkHTTP: "

    const-string v1, "Tran_TMSManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.transsion.tms.sdk.TMS_SERVER"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/transsion/tms/sdk/TMSManager;->queryService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/transsion/tms/sdk/TMSManager$b;

    invoke-direct {v1, p0}, Lcom/transsion/tms/sdk/TMSManager$b;-><init>(Lcom/transsion/tms/sdk/TMSManager;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_0
    const-string v0, "queryService fail!"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    if-eqz v0, :cond_1

    const-string/jumbo v0, "server is not find"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    invoke-interface {v0}, Lcom/transsion/tms/sdk/TMSConnectionListener;->onServerBindFail()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public addConnectionListener(Lcom/transsion/tms/sdk/TMSConnectionListener;)Z
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    invoke-direct {p0}, Lcom/transsion/tms/sdk/TMSManager;->initHandler()V

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x1

    const-wide/16 v1, 0x64

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x2

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :goto_0
    return v0
.end method

.method public appStartCompleted()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mNotifyAppStartCompleted:Z

    iget v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    if-ne v1, v0, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mNotifyAppStartCompleted:Z

    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->appStartCompleted()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public cancelAllRequest()Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->cancelAllRequest()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public cancelRequest(Ljava/lang/String;)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->cancelRequest(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getDeviceTemperature(Ljava/lang/String;)F
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->getDeviceTemperature(Ljava/lang/String;)F

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getSDKVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "1.2.5"

    return-object v0
.end method

.method public getServerVersion()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->getServerVersion()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public isAcceleratedEnabled(Ljava/lang/String;)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->isAcceleratedEnabled(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isAppNetWorkAccelerated()Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->isAppNetWorkAccelerated()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isAppStartAccelerated()Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->isAppStartAccelerated()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isDebugMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/transsion/tms/sdk/TMSManager;->isDebugMode:Z

    return-void
.end method

.method public isLowRamDevice()Z
    .locals 1

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->isLowRamDevice()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isSupportAccelerate()Z
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->isSupportAccelerate()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isSupportFeatureByType(Ljava/lang/String;)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->isSupportFeatureByType(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSCallback:Lcom/transsion/tms/sdk/aidl/ITMSCallback;

    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerClient(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0, p1}, Lcom/transsion/tms/sdk/TMSManager;->registerClientInternal(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z

    move-result p1

    return p1
.end method

.method public requestBindCpu(Ljava/lang/String;J)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->requestBindCpu(Ljava/lang/String;J)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public requestBoost(Ljava/lang/String;ILjava/lang/String;)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->requestBoost(Ljava/lang/String;ILjava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public requestRefreshMode(I)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->requestRefreshMode(I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public requestResource(Ljava/lang/String;IZ)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->requestResource(Ljava/lang/String;IZ)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public requestUnbindCpu(J)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->requestUnbindCpu(J)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public restartTMS()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/transsion/tms/sdk/TMSManager;->getAppIdentity()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/transsion/tms/sdk/TMSManager;->bindService(Ljava/lang/String;Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setMultilinkEnabledByPhone(Z)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->setMultilinkEnabledByPhone(Z)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public startTMS(Lcom/transsion/tms/sdk/TMSConnectionListener;Lcom/transsion/tms/sdk/aidl/ITMSCallback;)V
    .locals 2

    iput-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mConnectionListener:Lcom/transsion/tms/sdk/TMSConnectionListener;

    iput-object p2, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSCallback:Lcom/transsion/tms/sdk/aidl/ITMSCallback;

    invoke-direct {p0}, Lcom/transsion/tms/sdk/TMSManager;->initHandler()V

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    invoke-static {p1}, Lcom/transsion/tms/sdk/TMSManager;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    const-wide/16 v0, 0x64

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/transsion/tms/sdk/TMSManager;->mHandler:Landroid/os/Handler;

    const/4 p2, 0x2

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :goto_0
    return-void
.end method

.method public startVibrator(IIII)V
    .locals 8

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v2, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    :try_start_0
    invoke-interface/range {v2 .. v7}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->startVibrator(Ljava/lang/String;IIII)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public startVibrator(Ljava/lang/String;IIII)V
    .locals 8

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v2, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v2, :cond_0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    :try_start_0
    invoke-interface/range {v2 .. v7}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->startVibrator(Ljava/lang/String;IIII)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public stopTMS()V
    .locals 2

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    iget-object v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mServerConnection:Lcom/transsion/tms/sdk/TMSManager$d;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unbindService(Landroid/content/ServiceConnection;)V

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mContext:Landroid/app/Application;

    iget-object v1, p0, Lcom/transsion/tms/sdk/TMSManager;->mAppForegroundListener:Lcom/transsion/tms/sdk/TMSManager$c;

    invoke-virtual {v0, v1}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method

.method public stopVibrator()V
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->stopVibrator()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public switchAppNetWorkAccelerated(ZLjava/lang/String;)Z
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->switchAppNetWorkAccelerated(ZLjava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public uploadAppInfo(Ljava/lang/String;)V
    .locals 2

    iget v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mClientRegisterState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/transsion/tms/sdk/TMSManager;->mTMSServer:Lcom/transsion/tms/sdk/aidl/ITMSServer;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/transsion/tms/sdk/aidl/ITMSServer;->uploadAppInfo(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
