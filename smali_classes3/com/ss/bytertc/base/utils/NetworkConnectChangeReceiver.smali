.class public Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NetworkConnectChangeReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "NetworkConnectChangeReceiver"


# instance fields
.field private mCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

.field private sNetworkType:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;)V
    .locals 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    iput-object v0, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->sNetworkType:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    iput-object p1, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->mCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

    return-void
.end method

.method private getConstantNetworkType(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;)I
    .locals 1

    invoke-virtual {p1}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->getType(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;)I

    move-result p1

    :goto_0
    return p1
.end method

.method private getType(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;)I
    .locals 1

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$1;->$SwitchMap$com$ss$bytertc$base$utils$NetworkUtils$NetworkType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    const/4 p1, -0x1

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x6

    goto :goto_0

    :pswitch_1
    const/4 p1, 0x5

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x4

    goto :goto_0

    :pswitch_3
    const/4 p1, 0x3

    goto :goto_0

    :pswitch_4
    const/4 p1, 0x2

    goto :goto_0

    :pswitch_5
    const/4 p1, 0x1

    :goto_0
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    :cond_0
    invoke-static {p1}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getNetworkType(Landroid/content/Context;)Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "this: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " before: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->sNetworkType:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " now: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "NetworkConnectChangeReceiver"

    invoke-static {v0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->sNetworkType:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-eq p2, v0, :cond_1

    sget-object p2, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->UNKNOWN:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-ne p1, p2, :cond_1

    return-void

    :cond_1
    iget-object p2, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->sNetworkType:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-eq p2, p1, :cond_2

    invoke-direct {p0, p1}, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->getConstantNetworkType(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;)I

    move-result p2

    iget-object v0, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->mCallback:Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getDebugInfo()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver$Callback;->call(ILjava/lang/String;)V

    :cond_2
    iput-object p1, p0, Lcom/ss/bytertc/base/utils/NetworkConnectChangeReceiver;->sNetworkType:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    :cond_3
    return-void
.end method
