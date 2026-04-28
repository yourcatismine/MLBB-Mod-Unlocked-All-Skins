.class public abstract Lcom/bytedance/ttgame/library/boot_manager/BootTask;
.super Ljava/lang/Object;
.source "BootTask.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/library/boot_manager/BootTask$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u000c\u0008\'\u0018\u0000  2\u00020\u0001:\u0001 B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0011\u001a\u00020\u00122\u0008\u0008\u0001\u0010\u0013\u001a\u00020\u0010J\u0010\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u0015H\u0014J\u0006\u0010\u0016\u001a\u00020\u0012J\u0008\u0010\u0017\u001a\u00020\u0012H&J\u0008\u0010\u0018\u001a\u00020\u0012H\u0016J\u0008\u0010\u0019\u001a\u00020\u0010H\u0017J\u0008\u0010\u001a\u001a\u00020\u0006H\u0014J\u0010\u0010\u001b\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u0015H\u0014J\u0010\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u0000\u0018\u00010\u0015H\u0016J\u0008\u0010\u001d\u001a\u00020\u000cH\u0016J\u0008\u0010\u001e\u001a\u00020\u0010H\u0014J\u0006\u0010\u001f\u001a\u00020\u0012R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u000c8TX\u0094\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
        "",
        "context",
        "Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;",
        "(Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;)V",
        "initialized",
        "",
        "initializing",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "isFinished",
        "()Z",
        "name",
        "",
        "getName",
        "()Ljava/lang/String;",
        "triggerOnAllFlag",
        "",
        "clearFlagAndTryStart",
        "",
        "type",
        "dependOns",
        "",
        "doInit",
        "init",
        "release",
        "runOn",
        "runOnAllProcess",
        "subProcessOns",
        "subTasks",
        "toString",
        "triggerOn",
        "waitInit",
        "Companion",
        "boot_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# static fields
.field public static final Companion:Lcom/bytedance/ttgame/library/boot_manager/BootTask$Companion;

.field public static moduleContext:Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;


# instance fields
.field private initialized:Z

.field private final initializing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private triggerOnAllFlag:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/ttgame/library/boot_manager/BootTask$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/ttgame/library/boot_manager/BootTask$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->Companion:Lcom/bytedance/ttgame/library/boot_manager/BootTask$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->initializing:Ljava/util/concurrent/atomic/AtomicBoolean;

    sput-object p1, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->moduleContext:Lcom/bytedance/ttgame/library/boot_manager/SubModuleContext;

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->triggerOn()I

    move-result p1

    iput p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->triggerOnAllFlag:I

    return-void
.end method


# virtual methods
.method public final clearFlagAndTryStart(I)V
    .locals 1
    .param p1    # I
        .annotation runtime Lcom/bytedance/ttgame/library/boot_manager/TriggerType;
        .end annotation
    .end param

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->triggerOnAllFlag:I

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, v0

    iput p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->triggerOnAllFlag:I

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    iget p1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->triggerOnAllFlag:I

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->doInit()V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected dependOns()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public final doInit()V
    .locals 11

    iget-object v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->initializing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    move-result-object v0

    const-string v1, "BootManager.getInstance()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->isSubProcessLimitFlag()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->runOnAllProcess()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->subProcessOns()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getSubProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v2, :cond_1

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->init()V

    iput-boolean v2, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->initialized:Z

    invoke-static {}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getBootTaskMonitor()Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getInstance()Lcom/bytedance/ttgame/library/boot_manager/BootManager;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/ttgame/library/boot_manager/BootManager;->getBootTaskMonitor()Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;

    move-result-object v5

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long v7, v0, v3

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->runOn()I

    move-result v9

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->triggerOn()I

    move-result v10

    invoke-interface/range {v5 .. v10}, Lcom/bytedance/ttgame/library/boot_manager/IBootTaskMonitor;->finishInit(Ljava/lang/String;JII)V

    :cond_1
    return-void
.end method

.method protected getName()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "javaClass.name"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public abstract init()V
.end method

.method public final isFinished()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->initialized:Z

    return v0
.end method

.method public release()V
    .locals 0

    return-void
.end method

.method public runOn()I
    .locals 1
    .annotation runtime Lcom/bytedance/ttgame/library/boot_manager/RunType;
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method protected runOnAllProcess()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected subProcessOns()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public subTasks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/ttgame/library/boot_manager/BootTask;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BootTask{name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected triggerOn()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final waitInit()V
    .locals 3

    const-string v0, "\u6240\u4f9d\u8d56\u521d\u59cb\u5316\u4efb\u52a1\u672a\u6267\u884c\uff0c\u5f3a\u5236\u6267\u884c"

    :try_start_0
    iget-boolean v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->initialized:Z

    if-nez v1, :cond_1

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean v1, p0, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->initialized:Z

    if-nez v1, :cond_0

    const-string v1, "BootManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->doInit()V

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    const-string v0, "BootManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5f3a\u5236\u6267\u884c\u51fa\u9519\uff0c\u518d\u8bd5\u4e00\u6b21"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/bytedance/ttgame/library/boot_manager/BootTask;->doInit()V

    :cond_1
    :goto_0
    return-void
.end method
