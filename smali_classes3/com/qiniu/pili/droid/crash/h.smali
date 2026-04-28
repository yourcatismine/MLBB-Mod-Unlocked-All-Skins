.class public Lcom/qiniu/pili/droid/crash/h;
.super Ljava/lang/Object;
.source "JavaCrashHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static final c:Lcom/qiniu/pili/droid/crash/h;


# instance fields
.field private a:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/qiniu/pili/droid/crash/h;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/crash/h;-><init>()V

    sput-object v0, Lcom/qiniu/pili/droid/crash/h;->c:Lcom/qiniu/pili/droid/crash/h;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()V
    .locals 2

    new-instance v0, Lcom/qiniu/pili/droid/crash/a;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/h;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/crash/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/crash/a;->a()V

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/crash/a;->b()V

    return-void
.end method

.method static b()Lcom/qiniu/pili/droid/crash/h;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/crash/h;->c:Lcom/qiniu/pili/droid/crash/h;

    return-object v0
.end method


# virtual methods
.method a(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/h;->b:Landroid/content/Context;

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/qiniu/pili/droid/crash/h;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-direct {p0}, Lcom/qiniu/pili/droid/crash/h;->a()V

    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2

    invoke-static {}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b()Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a()V

    :try_start_0
    new-instance v0, Lcom/qiniu/pili/droid/crash/i;

    iget-object v1, p0, Lcom/qiniu/pili/droid/crash/h;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/qiniu/pili/droid/crash/i;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/Thread;)Lcom/qiniu/pili/droid/crash/i;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/Throwable;)Lcom/qiniu/pili/droid/crash/i;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qiniu/pili/droid/crash/i;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/h;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :goto_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/crash/h;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
