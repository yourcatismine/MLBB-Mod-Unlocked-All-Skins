.class public Lcom/moba/unityplugin/login/LogicDataProvider;
.super Ljava/lang/Object;
.source "LogicDataProvider.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LogicDataProvider"

.field private static provider:Lcom/moba/unityplugin/login/LogicDataProvider; = null

.field protected static useCache:Z = true


# instance fields
.field private _customer_service_height:I

.field private _customer_service_position_x:F

.field private _customer_service_position_y:F

.field private _customer_service_width:I

.field private account_fulltxt:Ljava/lang/String;

.field private account_roleid:Ljava/lang/String;

.field private account_version:Ljava/lang/String;

.field private account_version_update:Z

.field private appInForeground:Z

.field private debug:Z

.field private download_fulltxt:Ljava/lang/String;

.field private download_size:I

.field private download_speed:I

.field private download_total_size:I

.field private netConnectState:I

.field private netConnectStateContent:Ljava/lang/String;

.field private popups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;",
            ">;"
        }
    .end annotation
.end field

.field private privacy_accept:Z

.field private privacy_confirm_txt:Ljava/lang/String;

.field private privacy_label:Ljava/lang/String;

.field private privacy_light_txt_start_index:I

.field private privacy_url:Ljava/lang/String;

.field private progress:I

.field private showCustomerService:Z

.field private showLoginUI:Z

.field private showProgressBar:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_accept:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_x:F

    iput v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_y:F

    const/4 v1, 0x0

    iput v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_width:I

    iput v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_height:I

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showProgressBar:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->appInForeground:Z

    iput-boolean v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showLoginUI:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->debug:Z

    if-eqz v0, :cond_0

    const-string v0, "LogicDataProvider"

    const-string v1, "create data provider"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/login/LogicDataProvider;->provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-class v0, Lcom/moba/unityplugin/login/LogicDataProvider;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/login/LogicDataProvider;->provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    if-nez v1, :cond_1

    new-instance v1, Lcom/moba/unityplugin/login/LogicDataProvider;

    invoke-direct {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/login/LogicDataProvider;->provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/moba/unityplugin/login/LogicDataProvider;->provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private setAppInForeground(Z)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setAppInForeground "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-boolean p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->appInForeground:Z

    return-void
.end method


# virtual methods
.method public boundOfCustomerServiceIcon(FF)Z
    .locals 9

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const-string v4, "LogicDataProvider"

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v0, v3

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v0, v1

    iget v5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_x:F

    iget v6, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_width:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v0, v2

    iget v5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_y:F

    iget v6, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_height:I

    int-to-float v6, v6

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x3

    aput-object v5, v0, v6

    iget v5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_x:F

    iget v6, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_width:I

    mul-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x4

    aput-object v5, v0, v6

    iget v5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_y:F

    iget v6, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_height:I

    mul-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x5

    aput-object v5, v0, v6

    const-string v5, "(%f, %f)__ (%f, %f, %f, %f)"

    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_x:F

    iget v5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_width:I

    int-to-float v6, v5

    sub-float v6, v0, v6

    cmpg-float v6, p1, v6

    if-gez v6, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "_customer_service < Left"

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v3

    :cond_2
    iget v6, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_y:F

    iget v7, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_height:I

    int-to-float v8, v7

    sub-float v8, v6, v8

    cmpg-float v8, p2, v8

    if-gez v8, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "_customer_service < Top"

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return v3

    :cond_4
    mul-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    add-float/2addr v0, v5

    cmpl-float p1, p1, v0

    if-lez p1, :cond_6

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "_customer_service > Right"

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return v3

    :cond_6
    mul-int/lit8 v7, v7, 0x2

    int-to-float p1, v7

    add-float/2addr v6, p1

    cmpl-float p1, p2, v6

    if-lez p1, :cond_8

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "_customer_service > Buttom"

    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    return v3

    :cond_8
    return v1
.end method

.method cacheAccountInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->debug:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const/4 v1, 0x2

    aput-object p3, v0, v1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "cache account info fullTxt:%s, ver:%s, roleid:%s, update:%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_fulltxt:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_version:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_roleid:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_version_update:Z

    return-void
.end method

.method public cacheCustomerServiceIconPosition(FFII)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "cache customer service icon info x:%f y:%f w:%d h:%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_x:F

    iput p2, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_position_y:F

    iput p3, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_width:I

    iput p4, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_height:I

    return-void
.end method

.method cacheDownloadData(Ljava/lang/String;IIII)V
    .locals 4

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->debug:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v2, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x3

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v2, "cache download info downloadSize:%d, totalSize:%d, progress:%d, speed:%d"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "LogicDataProvider"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_fulltxt:Ljava/lang/String;

    iput p2, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_size:I

    iput p3, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_total_size:I

    iput p5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_speed:I

    if-gez p4, :cond_1

    iput v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->progress:I

    goto :goto_0

    :cond_1
    const/16 p1, 0x64

    if-le p4, p1, :cond_2

    iput p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->progress:I

    goto :goto_0

    :cond_2
    iput p4, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->progress:I

    :goto_0
    return-void
.end method

.method protected cacheNetConnectState(ILjava/lang/String;)V
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->netConnectState:I

    iput-object p2, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->netConnectStateContent:Ljava/lang/String;

    return-void
.end method

.method cachePrivacy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->debug:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    aput-object p3, v0, v1

    const/4 v1, 0x3

    aput-object p4, v0, v1

    const/4 v1, 0x4

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "cache privacy info label:%s, startIndex:%d, url:%s, confirm:%s, accept:%b"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-object p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_label:Ljava/lang/String;

    iput p2, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_light_txt_start_index:I

    iput-object p3, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_url:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_confirm_txt:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_accept:Z

    return-void
.end method

.method public cacheShowCustomerServiceStatus(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showCustomerService:Z

    return-void
.end method

.method public cacheShowLoginUI(Z)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cacheShowLoginUI "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iput-boolean p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showLoginUI:Z

    return-void
.end method

.method public cacheShowPopupEvent(Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cacheShowPopupEvent, id:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cacheShowProgressBar(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showProgressBar:Z

    return-void
.end method

.method public cleanShowPopupEvent()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    return-void
.end method

.method public getAccount_fulltxt()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_fulltxt:Ljava/lang/String;

    return-object v0
.end method

.method public getAccount_roleid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_roleid:Ljava/lang/String;

    return-object v0
.end method

.method public getAccount_version()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_version:Ljava/lang/String;

    return-object v0
.end method

.method public getDownload_fulltxt()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_fulltxt:Ljava/lang/String;

    return-object v0
.end method

.method public getDownload_size()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_size:I

    return v0
.end method

.method public getDownload_speed()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_speed:I

    return v0
.end method

.method public getDownload_total_size()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->download_total_size:I

    return v0
.end method

.method public getNetConnectState()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->netConnectState:I

    return v0
.end method

.method public getNetConnectStateContent()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->netConnectStateContent:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacy_confirm_txt()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_confirm_txt:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacy_label()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_label:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacy_light_txt_start_index()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_light_txt_start_index:I

    return v0
.end method

.method public getPrivacy_url()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_url:Ljava/lang/String;

    return-object v0
.end method

.method public getProgress()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->progress:I

    return v0
.end method

.method public isAccount_version_update()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->account_version_update:Z

    return v0
.end method

.method public isAppInForeground()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->appInForeground:Z

    return v0
.end method

.method public isPrivacy_accept()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->privacy_accept:Z

    return v0
.end method

.method public isShowCustomerService()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showCustomerService:Z

    return v0
.end method

.method public isShowProgressBar()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showProgressBar:Z

    return v0
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/login/LogicDataProvider;->setAppInForeground(Z)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 11

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->setAppInForeground(Z)V

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/moba/unityplugin/MobaGameUnityActivity;

    if-eq v0, v1, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResumed, MobaGameUnityActivity showLoginUI:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showLoginUI:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LogicDataProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showLoginUI:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->showLoginUI:Z

    invoke-static {}, Lcom/moba/unityplugin/login/LoginMgr;->getLogic()Lcom/moba/unityplugin/login/LoginLogic;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/unityplugin/login/LoginLogic;->onStart()V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;

    iget v3, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->id:I

    iget v4, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->popupType:I

    iget-object v5, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->title:Ljava/lang/String;

    iget-object v6, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->content:Ljava/lang/String;

    iget v7, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->popupButtontype:I

    iget-object v8, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->cancelTxt:Ljava/lang/String;

    iget-object v9, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->confirmTxt:Ljava/lang/String;

    iget-object v10, v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;->extraData:Ljava/lang/String;

    move-object v2, p1

    invoke-static/range {v2 .. v10}, Lcom/moba/unityplugin/login/dialog/PopupCreator;->create2(Landroid/app/Activity;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->popups:Ljava/util/List;

    :cond_5
    return-void
.end method

.method public shouldRefreshCustomerServiceIconPosition()Z
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_width:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/moba/unityplugin/login/LogicDataProvider;->_customer_service_height:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
