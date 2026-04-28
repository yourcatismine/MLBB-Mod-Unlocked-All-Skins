.class Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;
.super Ljava/lang/Object;
.source "DeviceScanTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/wifidetective/DeviceScanTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceScanRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;


# direct methods
.method private constructor <init>(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;-><init>(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "phone"

    :try_start_0
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v1

    iget-object v1, v1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mIp:Ljava/lang/String;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->isPingOk(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v1

    iget-object v1, v1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mIp:Ljava/lang/String;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->isAnyPortOk(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_0
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v2

    iget-object v2, v2, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mMac:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$1(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v2

    iput-object v1, v2, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mManufacture:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :try_start_1
    new-instance v1, Lcom/moba/unityplugin/wifidetective/NetBios;

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v2

    iget-object v2, v2, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mIp:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/moba/unityplugin/wifidetective/NetBios;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/moba/unityplugin/wifidetective/NetBios;->getNbName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v2

    iput-object v1, v2, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mDeviceName:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v1

    iput-object v0, v1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mDeviceName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v1

    iput-object v0, v1, Lcom/moba/unityplugin/wifidetective/IP_MAC;->mDeviceName:Ljava/lang/String;

    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanTask$DeviceScanRunnable;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanTask;

    invoke-static {v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanTask;)Lcom/moba/unityplugin/wifidetective/IP_MAC;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->sendMessage(Landroid/os/Message;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanTask;->access$3()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DeviceScanRunnable:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method
