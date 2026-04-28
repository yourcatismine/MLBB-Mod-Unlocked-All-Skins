.class public Lcom/moba/unityplugin/login/LoginLogicImpl;
.super Ljava/lang/Object;
.source "LoginLogicImpl.java"

# interfaces
.implements Lcom/moba/unityplugin/login/LoginLogic;


# static fields
.field private static final TAG:Ljava/lang/String; = "LoginLogicImpl"


# instance fields
.field private activity:Landroid/app/Activity;

.field private fragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;

.field private loginUI:Lcom/moba/unityplugin/login/LoginUI;


# direct methods
.method static bridge synthetic -$$Nest$fgetactivity(Lcom/moba/unityplugin/login/LoginLogicImpl;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfragments(Lcom/moba/unityplugin/login/LoginLogicImpl;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->fragments:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;)Lcom/moba/unityplugin/login/LoginUI;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputloginUI(Lcom/moba/unityplugin/login/LoginLogicImpl;Lcom/moba/unityplugin/login/LoginUI;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const-string v0, "LoginLogicImpl"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    iput-object v1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->fragments:Ljava/util/List;

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->fragments:Ljava/util/List;

    :try_start_0
    const-string v2, "com.unity3d.player.UnityPlayer"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "currentActivity"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    iput-object v1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->activity:Landroid/app/Activity;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "can not find UnityActivity"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "create LoginLogic instance success"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "create LoginLogic Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginLogicImpl"

    const-string v1, "onFinish "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/moba/unityplugin/login/LoginLogicImpl$5;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$5;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFragmentCreate(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFragmentCreate, add tag"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LoginLogicImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->fragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onFragmentDestroy(Ljava/lang/String;)V
    .locals 2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->fragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFragmentDestroy, remove tag: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LoginLogicImpl"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public onLoading(Ljava/lang/String;IIII)V
    .locals 8

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "LoginLogicImpl"

    if-eqz v0, :cond_0

    const-string v0, "onLoading"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v2

    move-object v3, p1

    move v4, p4

    move v5, p5

    move v6, p2

    move v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheDownloadData(Ljava/lang/String;IIII)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "onLoading 0"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "onLoading 1"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/moba/unityplugin/login/LoginLogicImpl$4;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$4;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStart()V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "LoginLogicImpl"

    if-eqz v0, :cond_0

    const-string v0, "onStart____ from ___"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "onStart, can be called only once "

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isAppInForeground()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheShowLoginUI(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStart,  cacheShowLoginUI, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "onStart 0"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/moba/unityplugin/login/LoginLogicImpl$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$1;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showAccountInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "LoginLogicImpl"

    if-eqz v0, :cond_0

    const-string/jumbo v0, "showAccountInfo"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheAccountInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string/jumbo p1, "showAccountInfo 0"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string/jumbo p1, "showAccountInfo 1"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/moba/unityplugin/login/LoginLogicImpl$2;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$2;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showCustomerService(Z)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginLogicImpl"

    const-string/jumbo v1, "showCustomerService "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheShowCustomerServiceStatus(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/moba/unityplugin/login/LoginLogicImpl$7;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$7;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showNetConnectState(ILjava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "LoginLogicImpl"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "showNetConnectState, "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheNetConnectState(ILjava/lang/String;)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez p1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string/jumbo p1, "showNetConnectState 0"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string/jumbo p1, "showNetConnectState 1"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/moba/unityplugin/login/LoginLogicImpl$3;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$3;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showPrivacyAgreement(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 8

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginLogicImpl"

    const-string/jumbo v1, "showPrivacyAgreement "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v2

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/moba/unityplugin/login/LogicDataProvider;->cachePrivacy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/moba/unityplugin/login/LoginLogicImpl$8;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$8;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showProgressBar(Z)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginLogicImpl"

    const-string/jumbo v1, "showProgressBar"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheShowProgressBar(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/moba/unityplugin/login/LoginLogicImpl$9;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/login/LoginLogicImpl$9;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startGame(Landroid/view/View;)Z
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "LoginLogicImpl"

    const-string/jumbo v1, "startGame "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->loginUI:Lcom/moba/unityplugin/login/LoginUI;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/login/LoginLogicImpl;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/moba/unityplugin/login/LoginLogicImpl$6;

    invoke-direct {v1, p0, p1}, Lcom/moba/unityplugin/login/LoginLogicImpl$6;-><init>(Lcom/moba/unityplugin/login/LoginLogicImpl;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method
