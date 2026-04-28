.class public Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;
.super Ljava/lang/Object;
.source "ProxyChangeListener.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "net"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Natives;,
        Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;,
        Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Delegate;,
        Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final GET_PROXY_CONFIG_DELAY_MILLIS:I = 0x3e8

.field private static final TAG:Ljava/lang/String; = "ProxyChangeListener"

.field private static sEnabled:Z = true


# instance fields
.field private mDelegate:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Delegate;

.field private final mHandler:Landroid/os/Handler;

.field private final mLooper:Landroid/os/Looper;

.field private mNativePtr:J

.field private mProxyReceiver:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

.field private mRealProxyReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mLooper:Landroid/os/Looper;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Intent;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .locals 0

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->extractNewProxy(Landroid/content/Intent;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->proxySettingsChanged(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;)V

    return-void
.end method

.method private assertOnThread()V
    .locals 2

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/base/BuildConfig;->DCHECK_IS_ON:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->onThread()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must be called on ProxyChangeListener thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method public static create()Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;

    invoke-direct {v0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;-><init>()V

    return-object v0
.end method

.method private static extractNewProxy(Landroid/content/Intent;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .locals 8

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    const-string v0, "android.intent.extra.PROXY_INFO"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ProxyInfo;

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->access$300(Landroid/net/ProxyInfo;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object p0

    return-object p0

    :cond_1
    :try_start_0
    const-string v1, "proxy"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    const-string v1, "android.net.ProxyProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getHost"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v4, "getPort"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const-string v5, "getExclusionList"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const-string v6, "getPacFileUrl"

    new-array v7, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v6, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    invoke-direct {v1, v2, v4, p0, v5}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    return-object v1

    :cond_3
    new-instance p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    invoke-direct {p0, v2, v4, v0, v5}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;-><init>(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    goto :goto_0

    :catch_3
    move-exception p0

    goto :goto_0

    :catch_4
    move-exception p0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Using no proxy configuration due to exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ProxyChangeListener"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getProxyConfig(Landroid/content/Intent;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;
    .locals 3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getDefaultProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->DIRECT:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    return-object p1

    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ne v1, v2, :cond_1

    invoke-virtual {v0}, Landroid/net/ProxyInfo;->getHost()Ljava/lang/String;

    move-result-object v1

    const-string v2, "localhost"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/net/ProxyInfo;->getPort()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->extractNewProxy(Landroid/content/Intent;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->access$300(Landroid/net/ProxyInfo;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object p1

    return-object p1
.end method

.method private onThread()Z
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mLooper:Landroid/os/Looper;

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

.method private proxySettingsChanged(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;)V
    .locals 13

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    sget-boolean v0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->sEnabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mDelegate:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Delegate;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Delegate;->proxySettingsChanged()V

    :cond_1
    iget-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    return-void

    :cond_2
    if-eqz p1, :cond_3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListenerJni;->get()Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Natives;

    move-result-object v5

    iget-wide v6, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    iget-object v9, p1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->mHost:Ljava/lang/String;

    iget v10, p1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPort:I

    iget-object v11, p1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->mPacUrl:Ljava/lang/String;

    iget-object v12, p1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;->mExclusionList:[Ljava/lang/String;

    move-object v8, p0

    invoke-interface/range {v5 .. v12}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Natives;->proxySettingsChangedTo(JLcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListenerJni;->get()Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Natives;

    move-result-object p1

    iget-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    invoke-interface {p1, v0, v1, p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Natives;->proxySettingsChanged(JLcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;)V

    :goto_0
    return-void
.end method

.method private registerReceiver()V
    .locals 4

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.PROXY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;-><init>(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$1;)V

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/net/ProxyBroadcastReceiver;

    invoke-direct {v1, p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyBroadcastReceiver;-><init>(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;)V

    iput-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_0
    return-void
.end method

.method private runOnThread(Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->onThread()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public static setEnabled(Z)V
    .locals 0

    sput-boolean p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->sEnabled:Z

    return-void
.end method

.method private unregisterReceiver()V
    .locals 2

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mProxyReceiver:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyReceiver;

    iput-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mRealProxyReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method synthetic lambda$updateProxyConfigFromConnectivityManager$0$com-ttnet-gsdk-org-chromium-net-ProxyChangeListener(Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->getProxyConfig(Landroid/content/Intent;)Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->proxySettingsChanged(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$ProxyConfig;)V

    return-void
.end method

.method public setDelegateForTesting(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Delegate;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mDelegate:Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$Delegate;

    return-void
.end method

.method public start(J)V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    iput-wide p1, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->registerReceiver()V

    return-void
.end method

.method public stop()V
    .locals 2

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->assertOnThread()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mNativePtr:J

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->unregisterReceiver()V

    return-void
.end method

.method updateProxyConfigFromConnectivityManager(Landroid/content/Intent;)V
    .locals 4

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener$$ExternalSyntheticLambda0;-><init>(Lcom/ttnet/gsdk/org/chromium/net/ProxyChangeListener;Landroid/content/Intent;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
