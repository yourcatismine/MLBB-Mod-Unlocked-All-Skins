.class public Lcom/qiniu/pili/droid/crash/c;
.super Ljava/lang/Object;
.source "CrashEnv.java"


# static fields
.field private static a:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/qiniu/pili/droid/crash/c;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/qiniu/pili/droid/crash/c;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/qiniu/pili/droid/crash/k;->g(Landroid/content/Context;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    invoke-static {}, Lcom/qiniu/pili/droid/crash/f;->f()Lcom/qiniu/pili/droid/crash/f;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/qiniu/pili/droid/crash/f;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b()Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/qiniu/pili/droid/crash/h;->b()Lcom/qiniu/pili/droid/crash/h;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/qiniu/pili/droid/crash/h;->a(Landroid/content/Context;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/qiniu/pili/droid/crash/c;->a:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
