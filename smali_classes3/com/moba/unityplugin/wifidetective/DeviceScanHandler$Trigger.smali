.class Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;
.super Ljava/lang/Object;
.source "DeviceScanHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Trigger"
.end annotation


# instance fields
.field mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

.field final synthetic this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;


# direct methods
.method private constructor <init>(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;-><init>(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)I

    move-result v2

    iget-object v3, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v3}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$1(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;-><init>(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;ILandroid/content/Context;)V

    iput-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    move-result-object v0

    array-length v0, v0

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-le v0, v1, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Device Scan Group Index = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v4}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mThread:Ljava/lang/Thread;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    iget-object v0, v0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mThread:Ljava/lang/Thread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$3()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Trigger ,setPriority :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    iget-object v0, v0, Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;->mThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$2(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)[Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)I

    move-result v1

    iget-object v2, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->mGroup:Lcom/moba/unityplugin/wifidetective/DeviceScanGroup;

    aput-object v2, v0, v1

    iget-object v0, p0, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler$Trigger;->this$0:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-static {v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$0(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$4(Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_4
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->access$3()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Trigger ,run :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method
