.class public Lcom/vivo/vturbo/VturboManager;
.super Ljava/lang/Object;
.source "VturboManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/vivo/vturbo/VturboManager$Instance;,
        Lcom/vivo/vturbo/VturboManager$BBinder;
    }
.end annotation


# static fields
.field public static final ACTION_FAILED:I = 0x0

.field public static final ACTION_SUCCESS:I = 0x1

.field private static final TRANSACTION_CALL_BACK:I = 0x1

.field private static final VAPT_ACTION_FEATURE_REQUERY:I = 0x20a

.field private static final VAPT_ACTION_FEATURE_SET:I = 0x20b

.field private static final VAPT_ACTION_TURBO_HINT:I = 0x20c

.field private static final VAPT_ACTION_TURBO_HINT_CANCEL:I = 0x20d


# instance fields
.field private final ACTION_GET_API_VERSION:I

.field private final APP_INFO_NOTIFY:I

.field private final APP_LONG_TURBO:I

.field private final APP_SHORT_TURBO:I

.field private final APP_TURBO_END:I

.field private final GAME_ACTION_REGISTER_KEY_INFO:I

.field private final GAME_ACTION_UPDATE_GAME_INFO:I

.field private final GAME_END:I

.field private final GAME_LONG_TURBO:I

.field private final GAME_SHORT_TURBO:I

.field private final GAME_START:I

.field private final GAME_TURBO_END:I

.field private final GET_PHONE_INFO:I

.field private final UPDATE_GAME_INFO:I

.field private final VAPT_ACTION_INIT:I

.field private final VAPT_ACTION_IS_SUPPORT:I

.field private final VAPT_ACTION_RELEASE:I

.field mCallBack:Lcom/vivo/vturbo/CallBack;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_START:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_END:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_LONG_TURBO:I

    const/4 v0, 0x4

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_SHORT_TURBO:I

    const/4 v0, 0x5

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_TURBO_END:I

    const/4 v0, 0x6

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->UPDATE_GAME_INFO:I

    const/4 v0, 0x7

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GET_PHONE_INFO:I

    const/16 v0, 0xb

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->APP_LONG_TURBO:I

    const/16 v0, 0xc

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->APP_SHORT_TURBO:I

    const/16 v0, 0xd

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->APP_TURBO_END:I

    const/16 v0, 0xe

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->ACTION_GET_API_VERSION:I

    const/16 v0, 0xf

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_ACTION_REGISTER_KEY_INFO:I

    const/16 v0, 0x10

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->GAME_ACTION_UPDATE_GAME_INFO:I

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->APP_INFO_NOTIFY:I

    const/16 v0, 0x208

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->VAPT_ACTION_INIT:I

    const/16 v0, 0x209

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->VAPT_ACTION_RELEASE:I

    const/16 v0, 0x212

    iput v0, p0, Lcom/vivo/vturbo/VturboManager;->VAPT_ACTION_IS_SUPPORT:I

    return-void
.end method

.method public static getInstance()Lcom/vivo/vturbo/VturboManager;
    .locals 1

    invoke-static {}, Lcom/vivo/vturbo/VturboManager$Instance;->access$000()Lcom/vivo/vturbo/VturboManager;

    move-result-object v0

    return-object v0
.end method

.method private getWM(Landroid/content/Context;)Landroid/net/wifi/WifiManager;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string/jumbo v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    return-object p1
.end method

.method private turboAction2(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/GameWatchDelegate;->getInstance()Lcom/vivo/vturbo/GameWatchDelegate;

    move-result-object v2

    const-string/jumbo v3, "turbo2"

    const/16 v4, 0x8

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v4, p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v4, p2

    const/4 p1, 0x3

    aput-object p4, v4, p1

    const/4 p1, 0x4

    aput-object p5, v4, p1

    const/4 p1, 0x5

    aput-object p6, v4, p1

    const/4 p1, 0x6

    aput-object p7, v4, p1

    const/4 p1, 0x7

    aput-object p8, v4, p1

    invoke-virtual {v2, v3, v4}, Lcom/vivo/vturbo/GameWatchDelegate;->execute(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    array-length p2, p1

    if-lez p2, :cond_0

    aget-object p1, p1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    :catch_0
    :cond_0
    return-object v1
.end method

.method private vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/GameWatchDelegate;->getInstance()Lcom/vivo/vturbo/GameWatchDelegate;

    move-result-object v2

    const-string/jumbo v3, "vaptTurbo"

    const/16 v4, 0x8

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v4, p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v4, p2

    const/4 p1, 0x3

    aput-object p4, v4, p1

    const/4 p1, 0x4

    aput-object p5, v4, p1

    const/4 p1, 0x5

    aput-object p6, v4, p1

    const/4 p1, 0x6

    aput-object p7, v4, p1

    const/4 p1, 0x7

    aput-object p8, v4, p1

    invoke-virtual {v2, v3, v4}, Lcom/vivo/vturbo/GameWatchDelegate;->execute(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    array-length p2, p1

    if-lez p2, :cond_0

    aget-object p1, p1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    :catch_0
    :cond_0
    return-object v1
.end method

.method private vapt_init(I)I
    .locals 9

    const/16 v1, 0x208

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v2, p1

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public appLongTurbo(II)V
    .locals 2

    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public appShortTurbo(II)V
    .locals 2

    const/16 v0, 0xc

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public appTurboEnd()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/16 v2, 0xd

    invoke-virtual {p0, v2, v0, v0, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public checkPermission(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/GameWatchDelegate;->getInstance()Lcom/vivo/vturbo/GameWatchDelegate;

    move-result-object v1

    const-string v2, "checkPermission"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    invoke-virtual {v1, v2, v3}, Lcom/vivo/vturbo/GameWatchDelegate;->execute(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    array-length v1, p1

    if-lez v1, :cond_0

    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, p1

    :catch_0
    :cond_0
    return v0
.end method

.method public checkVTurboNetworkAuthenticated(I)I
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "checkVTurboNetworkAuthenticated"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v4

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, -0x1

    return p1
.end method

.method public gameLongTurbo(I)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-virtual {p0, v2, p1, v0, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public gameSceneEnd()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-virtual {p0, v2, v0, v0, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public gameSceneStart()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0, v0, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public gameShortTurbo(I)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {p0, v2, p1, v0, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public gameTurboEnd()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-virtual {p0, v2, v0, v0, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public getApiVersion()I
    .locals 9

    const/16 v1, 0xe

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->turboAction2(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getDualWifiEnabledState(Landroid/content/Context;)I
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "getDualWifiEnabledState"

    :try_start_0
    invoke-direct {p0, p1}, Lcom/vivo/vturbo/VturboManager;->getWM(Landroid/content/Context;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lcom/vivo/vturbo/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public getNetworkInfoForExtWifi(Landroid/content/Context;)Landroid/net/NetworkInfo;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const-string v1, "getNetworkInfoForExtWifi"

    :try_start_0
    invoke-direct {p0, p1}, Lcom/vivo/vturbo/VturboManager;->getWM(Landroid/content/Context;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lcom/vivo/vturbo/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    :catch_0
    return-object v0
.end method

.method public getPhoneInfo(I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-virtual {p0, v2, v0, p1, v1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getVTurboNetworkCarrierInfo()Landroid/os/Bundle;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "getVTurboNetworkCarrierInfo"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVTurboNetworkCurProcDualDataUsable()I
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "getVTurboNetworkCurProcDualDataUsable"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, -0x1

    return v0
.end method

.method public getVTurboNetworkQoEInfo()Landroid/os/Bundle;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "getVTurboNetworkQoEInfo"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVTurboNetworkSystemInfo()Landroid/os/Bundle;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "getVTurboNetworkSystemInfo"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVTurboNetworkVersion()Ljava/lang/String;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "getVTurboNetworkVersion"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public notifySceneInfoToSystem(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, p1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public registerCallBack(Lcom/vivo/vturbo/CallBack;I)V
    .locals 2

    iput-object p1, p0, Lcom/vivo/vturbo/VturboManager;->mCallBack:Lcom/vivo/vturbo/CallBack;

    invoke-static {}, Lcom/vivo/vturbo/GameWatchDelegate;->getInstance()Lcom/vivo/vturbo/GameWatchDelegate;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v1

    new-instance p2, Lcom/vivo/vturbo/VturboManager$BBinder;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1}, Lcom/vivo/vturbo/VturboManager$BBinder;-><init>(Lcom/vivo/vturbo/VturboManager;Lcom/vivo/vturbo/VturboManager$1;)V

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string p2, "callback_register"

    invoke-virtual {p1, p2, v0}, Lcom/vivo/vturbo/GameWatchDelegate;->execute(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    return-void
.end method

.method public registerCriticalThreads(I[I)I
    .locals 9

    const/16 v1, 0xf

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p1

    move-object v5, p2

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->turboAction2(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public registerVTurboNetworkEvents(Landroid/os/Handler;I)I
    .locals 6

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string v0, "registerVTurboNetworkEvents"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/os/Handler;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v5

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, -0x1

    return p1
.end method

.method public supportDualWifi(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string/jumbo v1, "supportDualWifi"

    :try_start_0
    invoke-direct {p0, p1}, Lcom/vivo/vturbo/VturboManager;->getWM(Landroid/content/Context;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lcom/vivo/vturbo/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public turboAction(IIILjava/lang/String;)Ljava/lang/Object;
    .locals 6

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/GameWatchDelegate;->getInstance()Lcom/vivo/vturbo/GameWatchDelegate;

    move-result-object v2

    const-string/jumbo v3, "turbo"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v5, 0x0

    aput-object p1, v4, v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v4, p2

    const/4 p1, 0x3

    aput-object p4, v4, p1

    invoke-virtual {v2, v3, v4}, Lcom/vivo/vturbo/GameWatchDelegate;->execute(Ljava/lang/String;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    array-length p2, p1

    if-lez p2, :cond_0

    aget-object p1, p1, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    :catch_0
    :cond_0
    return-object v1
.end method

.method public unRegisterCriticalThreads([I)I
    .locals 9

    const/16 v1, 0xf

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v5, p1

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->turboAction2(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public unregisterVTurboNetworkEvents(Landroid/os/Handler;)I
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/vivo/vturbo/VturboNetworkProxy;->getInstance()Lcom/vivo/vturbo/VturboNetworkProxy;

    const-string/jumbo v0, "unregisterVTurboNetworkEvents"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/os/Handler;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {v0, v2, v1}, Lcom/vivo/vturbo/VturboNetworkProxy;->invokeVTurboNetworkMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, -0x1

    return p1
.end method

.method public updateGameInfo(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, p1}, Lcom/vivo/vturbo/VturboManager;->turboAction(IIILjava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public vapt_cpuGpuBaseMonitorPeriod(I)I
    .locals 9

    const/16 v1, 0x20b

    const/16 v2, 0x82

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p1

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public vapt_getAshmem()Landroid/os/ParcelFileDescriptor;
    .locals 9

    const/16 v1, 0x20a

    const/16 v2, 0x78

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/os/ParcelFileDescriptor;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public vapt_getAshmemConfig([IZ)Ljava/lang/String;
    .locals 9

    const/16 v1, 0x20a

    const/16 v2, 0x79

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public vapt_init()I
    .locals 9

    const/16 v1, 0x208

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public vapt_init_simple()I
    .locals 9

    const/16 v1, 0x208

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public vapt_isSupported()Z
    .locals 9

    const/16 v1, 0x212

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public vapt_release()I
    .locals 9

    const/16 v1, 0x209

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public vapt_start(I)I
    .locals 9

    const/16 v1, 0x20b

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v2, p1

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public vapt_stop(I)I
    .locals 9

    const/16 v1, 0x20b

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v2, p1

    :try_start_0
    invoke-direct/range {v0 .. v8}, Lcom/vivo/vturbo/VturboManager;->vaptTurboAction(IIILjava/lang/String;[I[I[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
