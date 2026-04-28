.class public Lcom/bytedance/crash/anr/l;
.super Ljava/lang/Object;
.source "CrashANRHandler.java"


# static fields
.field private static volatile a:Lcom/bytedance/crash/anr/l;


# instance fields
.field private final b:Lcom/bytedance/crash/anr/c;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/crash/anr/c;

    invoke-direct {v0, p1}, Lcom/bytedance/crash/anr/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/crash/anr/l;->b:Lcom/bytedance/crash/anr/c;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/anr/l;->a:Lcom/bytedance/crash/anr/l;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/anr/l;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/anr/l;->a:Lcom/bytedance/crash/anr/l;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/anr/l;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/anr/l;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/bytedance/crash/anr/l;->a:Lcom/bytedance/crash/anr/l;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/bytedance/crash/anr/l;->a:Lcom/bytedance/crash/anr/l;

    return-object p0
.end method


# virtual methods
.method public getAnrManager()Lcom/bytedance/crash/anr/c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/l;->b:Lcom/bytedance/crash/anr/c;

    return-object v0
.end method

.method public startAnrMonitor()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/l;->b:Lcom/bytedance/crash/anr/c;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/c;->startMonitorAnr()V

    return-void
.end method

.method public stopMonitorANR()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/l;->b:Lcom/bytedance/crash/anr/c;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/c;->endMonitorAnr()V

    return-void
.end method
