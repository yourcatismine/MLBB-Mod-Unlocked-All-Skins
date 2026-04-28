.class public Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;
.super Ljava/lang/Object;
.source "TTNetMpaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;,
        Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$SingletonInstance;
    }
.end annotation


# static fields
.field private static final CRONET_MPA_SERVICE_IMPL_CLASS:Ljava/lang/String; = "org.chromium.gsdk.mpa.CronetMpaServiceImpl"

.field public static final TAG:Ljava/lang/String; = "TTNetMpaService"


# instance fields
.field private mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;-><init>()V

    return-void
.end method

.method private command(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;->command(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "error command:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " extraMessage:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TTNetMpaService"

    invoke-static {p2, p1}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;
    .locals 1

    invoke-static {}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$SingletonInstance;->access$100()Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;

    move-result-object v0

    return-object v0
.end method

.method private tryResolveCronetMpaServiceImpl()Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    const-string v0, "org.chromium.gsdk.mpa.CronetMpaServiceImpl"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    move-object v2, v0

    check-cast v2, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    iput-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method


# virtual methods
.method public enableWiseMultiPath(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "enable"

    goto :goto_0

    :cond_0
    const-string p1, "disable"

    :goto_0
    const-string/jumbo v0, "wise_mpath"

    invoke-direct {p0, v0, p1}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->command(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public init()V
    .locals 1

    sget-object v0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;->SYMBOL:Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;

    invoke-virtual {p0, v0}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->init(Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;)V

    return-void
.end method

.method public init(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;->SYMBOL:Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->init(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;)V

    return-void
.end method

.method public init(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V

    invoke-virtual {p0, p2}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->init(Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;)V

    return-void
.end method

.method public init(Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$1;->$SwitchMap$com$bytedance$gsdk$ttnet$mpa$TTNetMpaService$HookMode:[I

    invoke-virtual {p1}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService$HookMode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const-string v1, "init"

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :try_start_0
    const-string p1, "com.bytedance.shadowhook.ShadowHook"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/base/Reflect;->on(Ljava/lang/Object;)Lcom/ttnet/gsdk/org/chromium/base/Reflect;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/ttnet/gsdk/org/chromium/base/Reflect;->call(Ljava/lang/String;)Lcom/ttnet/gsdk/org/chromium/base/Reflect;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ttnet/gsdk/org/chromium/base/Reflect;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    :cond_3
    :try_start_1
    const-string p1, "com.bytedance.android.bytehook.ByteHook"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/ttnet/gsdk/org/chromium/base/Reflect;->on(Ljava/lang/Object;)Lcom/ttnet/gsdk/org/chromium/base/Reflect;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/ttnet/gsdk/org/chromium/base/Reflect;->call(Ljava/lang/String;)Lcom/ttnet/gsdk/org/chromium/base/Reflect;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ttnet/gsdk/org/chromium/base/Reflect;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_4

    return-void

    :cond_4
    iget-object p1, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    invoke-interface {p1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;->init()V

    return-void
.end method

.method public registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->tryResolveCronetMpaServiceImpl()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    const-string p3, "Load CronetMpaServiceImpl Failed"

    invoke-interface {p1, p2, p3}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;->onFinish(ZLjava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;->registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V

    return-void
.end method

.method public reportUserLog(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "error userLog:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TTNetMpaService"

    invoke-static {v0, p1}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "user_log"

    invoke-direct {p0, v0, p1}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->command(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAccAddress(Ljava/util/List;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, ""

    invoke-virtual {p0, p1, v0, p2}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->setAccAddress(Ljava/util/List;Ljava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;)V

    return-void
.end method

.method public setAccAddress(Ljava/util/List;Ljava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p3, v0}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V

    return-void
.end method

.method public setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;->setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;->start(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public stop(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->mMpsService:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;->stop(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public stop(Ljava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, p2}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V

    invoke-virtual {p0, p1}, Lcom/bytedance/gsdk/ttnet/mpa/TTNetMpaService;->stop(Ljava/lang/String;)V

    return-void
.end method
