.class public Lcom/bytedance/ttgame/library/boot_manager/BootConfig;
.super Ljava/lang/Object;
.source "BootConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/library/boot_manager/BootConfig$Builder;
    }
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
.method public constructor <init>(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZLandroid/content/Context;Lcom/bytedance/ttgame/core/SdkConfig;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->mainExecutor:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->serialExecutor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->idleExecutor:Ljava/util/concurrent/Executor;

    iput-boolean p4, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->downgrade:Z

    iput-object p5, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->context:Landroid/content/Context;

    iput-object p6, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    return-void
.end method

.method static synthetic access$002(Lcom/bytedance/ttgame/library/boot_manager/BootConfig;Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;)Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    return-object p1
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getIdleExecutor()Ljava/util/concurrent/Executor;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->idleExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public getMainExecutor()Ljava/util/concurrent/Executor;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->mainExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public getSdkConfig()Lcom/bytedance/ttgame/core/SdkConfig;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->sdkConfig:Lcom/bytedance/ttgame/core/SdkConfig;

    return-object v0
.end method

.method public getSerialExecutor()Ljava/util/concurrent/Executor;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->serialExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public getTaskMonitor()Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->taskMonitor:Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    return-object v0
.end method

.method public isDowngrade()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootConfig;->downgrade:Z

    return v0
.end method
