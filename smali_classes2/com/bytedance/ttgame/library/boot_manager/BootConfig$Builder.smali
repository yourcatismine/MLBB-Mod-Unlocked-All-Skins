.class public Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
.super Ljava/lang/Object;
.source "BootConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/library/boot_manager/BootConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private downgrade:Z

.field private idleExecutor:Ljava/util/concurrent/Executor;

.field private mainExecutor:Ljava/util/concurrent/Executor;

.field private sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

.field private serialExecutor:Ljava/util/concurrent/Executor;

.field private taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->mainExecutor:Ljava/util/concurrent/Executor;

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->serialExecutor:Ljava/util/concurrent/Executor;

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->idleExecutor:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->downgrade:Z

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->context:Landroid/content/Context;

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    return-void
.end method


# virtual methods
.method public build()Lcom/bytedance/ttgame/library/boot_manager/BootConfig;
    .locals 8

    iget-object v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->mainExecutor:Ljava/util/concurrent/Executor;

    if-eqz v1, :cond_5

    iget-object v2, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->serialExecutor:Ljava/util/concurrent/Executor;

    if-eqz v2, :cond_4

    iget-object v3, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->idleExecutor:Ljava/util/concurrent/Executor;

    if-eqz v3, :cond_3

    iget-object v5, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->context:Landroid/content/Context;

    if-eqz v5, :cond_2

    iget-object v6, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    if-eqz v6, :cond_1

    new-instance v7, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;

    iget-boolean v4, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->downgrade:Z

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;-><init>(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZLandroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)V

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    if-eqz v0, :cond_0

    invoke-static {v7, v0}, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->access$002(Lcom/bytedance/ttgame/library/boot_manager/BootConfig;Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;)Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    :cond_0
    return-object v7

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "sdkConfig\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "context\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "idleExecutor\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "serialExecutor\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "mainExecutor\u4e0d\u80fd\u4e3a\u7a7a"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public context(Landroid/content/Context;)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->context:Landroid/content/Context;

    return-object p0
.end method

.method public downgrade(Z)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->downgrade:Z

    return-object p0
.end method

.method public idleExecutor(Ljava/util/concurrent/Executor;)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->idleExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public mainExecutor(Ljava/util/concurrent/Executor;)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->mainExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public sdkConfig(Lcom/bytedance/ttgame/core/SdkConfig;)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    return-object p0
.end method

.method public serialExecutor(Ljava/util/concurrent/Executor;)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->serialExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public setTaskMonitorImpl(Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;)Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;->taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    return-object p0
.end method
