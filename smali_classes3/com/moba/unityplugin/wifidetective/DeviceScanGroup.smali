.class public Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;
.super Ljava/lang/Object;
.source "DeviceScanGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final tag:Ljava/lang/String; = "DeviceScanGroup"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

.field private mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

.field private mGroupIndex:I

.field private mIpMacList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/wifidetective/IP_MAC;",
            ">;"
        }
    .end annotation
.end field

.field public mThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;ILandroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mIpMacList:Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    iput p2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mGroupIndex:I

    iput-object p3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mContext:Landroid/content/Context;

    return-void
.end method

.method private furtherScan()V
    .locals 7

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mIpMacList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :try_start_0
    new-array v1, v0, [Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    iput-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v2, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;-><init>(Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;)V

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mIpMacList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moba/unityplugin/wifidetective/IP_MAC;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v4, Ljava/lang/Thread;

    iget-object v5, v2, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mRunnable:Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v4, v2, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mThread:Ljava/lang/Thread;

    iget-object v4, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    iget-object v5, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3, v4, v5}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->setParams(Lcom/moba/unityplugin/wifidetective/IP_MAC;Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;Landroid/content/Context;)V

    iget-object v3, v2, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mThread:Ljava/lang/Thread;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/Thread;->setPriority(I)V

    iget-object v3, v2, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mThread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v3

    :try_start_2
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->tag:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "furtherScan Thread Exception :"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    aput-object v2, v3, v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->tag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "furtherScan:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private getIpMacFromFile()V
    .locals 7

    const-string v0, "getIpMacFromFile:"

    const-string v1, "((([0-9,A-F,a-f]{1,2}:){1,5})[0-9,A-F,a-f]{1,2})"

    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/proc/net/arp"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "00:00:00:00:00:00"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    new-instance v5, Lcom/moba/unityplugin/wifidetective/IP_MAC;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v4, v3}, Lcom/moba/unityplugin/wifidetective/IP_MAC;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    iget-object v3, v3, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mIpMacInLan:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mIpMacList:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    iget-object v3, v3, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->mIpMacInLan:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->tag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :catch_1
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->tag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->getIpMacFromFile()V

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mIpMacList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->furtherScan()V

    :cond_1
    :goto_0
    return-void
.end method

.method public stop()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mIpMacList:Ljava/util/List;

    if-eqz v0, :cond_3

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    array-length v2, v1

    const/4 v3, 0x0

    if-lt v0, v2, :cond_0

    iput-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    goto :goto_2

    :cond_0
    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mThread:Ljava/lang/Thread;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_1

    :try_start_2
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mDeviceScanTaskArray:[Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    aget-object v1, v1, v0

    iput-object v3, v1, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->mThread:Ljava/lang/Thread;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->tag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DeviceScanGroup mThread stop :"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    monitor-exit p0

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->tag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DeviceScanGroup stop:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_3
    return-void
.end method
