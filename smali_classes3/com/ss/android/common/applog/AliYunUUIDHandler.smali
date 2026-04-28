.class public Lcom/ss/android/common/applog/AliYunUUIDHandler;
.super Ljava/lang/Object;
.source "AliYunUUIDHandler.java"

# interfaces
.implements Lcom/ss/android/common/applog/IAliYunHandler;


# static fields
.field private static sAliYunUUIDHandler:Lcom/ss/android/common/applog/AliYunUUIDHandler;


# instance fields
.field private mCloudUUID:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/ss/android/common/applog/AliYunUUIDHandler;->isAliYunOs()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/AliYunUUIDHandler;->getCommonCloudUUID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/AliYunUUIDHandler;->mCloudUUID:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/android/common/applog/AliYunUUIDHandler;->getMeiZuCloudUUID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/AliYunUUIDHandler;->mCloudUUID:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private static getCommonCloudUUID()Ljava/lang/String;
    .locals 2

    const-string/jumbo v0, "ro.aliyun.clouduuid"

    const-string v1, "false"

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AliYunUUIDHandler;->getSystemProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getMeiZuCloudUUID()Ljava/lang/String;
    .locals 2

    const-string/jumbo v0, "ro.sys.aliyun.clouduuid"

    const-string v1, "false"

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AliYunUUIDHandler;->getSystemProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getSystemProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    aput-object p1, v1, v6

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object p1
.end method

.method public static inst()Lcom/ss/android/common/applog/AliYunUUIDHandler;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/AliYunUUIDHandler;->sAliYunUUIDHandler:Lcom/ss/android/common/applog/AliYunUUIDHandler;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/common/applog/AliYunUUIDHandler;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/AliYunUUIDHandler;->sAliYunUUIDHandler:Lcom/ss/android/common/applog/AliYunUUIDHandler;

    if-nez v1, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/AliYunUUIDHandler;

    invoke-direct {v1}, Lcom/ss/android/common/applog/AliYunUUIDHandler;-><init>()V

    sput-object v1, Lcom/ss/android/common/applog/AliYunUUIDHandler;->sAliYunUUIDHandler:Lcom/ss/android/common/applog/AliYunUUIDHandler;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/ss/android/common/applog/AliYunUUIDHandler;->sAliYunUUIDHandler:Lcom/ss/android/common/applog/AliYunUUIDHandler;

    return-object v0
.end method

.method private static isAliYunOs()Z
    .locals 2

    const-string v0, "java.vm.name"

    :try_start_0
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lemur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string/jumbo v0, "ro.yunos.version"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_2
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public getCloudUUID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/AliYunUUIDHandler;->mCloudUUID:Ljava/lang/String;

    return-object v0
.end method
