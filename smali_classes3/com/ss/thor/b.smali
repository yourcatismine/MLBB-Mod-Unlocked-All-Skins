.class public Lcom/ss/thor/b;
.super Ljava/lang/Object;
.source "Thor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/thor/b$a;
    }
.end annotation


# static fields
.field public static final NO_C:I = 0x3

.field public static final NO_I:I = 0x1

.field public static final NO_U:I = 0x2

.field public static final NO_UI:I = 0x4

.field public static final NO_UIC:I = 0x5

.field public static final TAG:Ljava/lang/String; = "Thor"

.field private static final a:I = 0xbb8

.field private static b:Landroid/os/HandlerThread; = null

.field private static c:Lcom/ss/thor/b$a; = null

.field private static d:Lcom/ss/thor/c; = null

.field private static e:I = 0x0

.field private static f:Ljava/util/concurrent/ExecutorService; = null

.field private static g:Ljava/util/concurrent/atomic/AtomicInteger; = null

.field private static final h:I = 0x1e


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/ss/thor/b;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/ss/thor/c;
    .locals 1

    sget-object v0, Lcom/ss/thor/b;->d:Lcom/ss/thor/c;

    return-object v0
.end method

.method private static a(Ljava/lang/String;ZI)Ljava/util/concurrent/ThreadFactory;
    .locals 1

    new-instance v0, Lcom/ss/thor/b$1;

    invoke-direct {v0, p2, p0, p1}, Lcom/ss/thor/b$1;-><init>(ILjava/lang/String;Z)V

    return-object v0
.end method

.method static synthetic b()I
    .locals 1

    sget v0, Lcom/ss/thor/b;->e:I

    return v0
.end method

.method static synthetic c()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/ss/thor/b;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method private static d()Ljava/util/concurrent/ExecutorService;
    .locals 2

    const-string v0, "Thor"

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lcom/ss/thor/b;->a(Ljava/lang/String;ZI)Ljava/util/concurrent/ThreadFactory;

    move-result-object v0

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    return-object v0
.end method

.method public static getExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 2

    sget-object v0, Lcom/ss/thor/b;->f:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/thor/b;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/thor/b;->f:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/ss/thor/b;->d()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/ss/thor/b;->f:Ljava/util/concurrent/ExecutorService;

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
    sget-object v0, Lcom/ss/thor/b;->f:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static start(Landroid/content/Context;Lcom/ss/thor/c;)V
    .locals 2

    const/4 v0, 0x1

    const/16 v1, 0xbb8

    invoke-static {p0, p1, v0, v1}, Lcom/ss/thor/b;->start(Landroid/content/Context;Lcom/ss/thor/c;II)V

    return-void
.end method

.method public static start(Landroid/content/Context;Lcom/ss/thor/c;II)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/thor/b;->b:Landroid/os/HandlerThread;

    if-nez v0, :cond_1

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "Thor-Handler-Thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ss/thor/b;->b:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Lcom/ss/thor/b$a;

    sget-object v1, Lcom/ss/thor/b;->b:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ss/thor/b$a;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ss/thor/b;->c:Lcom/ss/thor/b$a;

    sput-object p1, Lcom/ss/thor/b;->d:Lcom/ss/thor/c;

    invoke-interface {p1}, Lcom/ss/thor/c;->onStart()V

    sput p3, Lcom/ss/thor/b;->e:I

    :cond_1
    sget-object p1, Lcom/ss/thor/b;->c:Lcom/ss/thor/b$a;

    invoke-virtual {p1, p2, p0}, Lcom/ss/thor/b$a;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/ss/thor/b$a;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public static stop()V
    .locals 1

    sget-object v0, Lcom/ss/thor/b;->b:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    sget-object v0, Lcom/ss/thor/b;->d:Lcom/ss/thor/c;

    invoke-interface {v0}, Lcom/ss/thor/c;->onStop()V

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/thor/b;->b:Landroid/os/HandlerThread;

    sput-object v0, Lcom/ss/thor/b;->c:Lcom/ss/thor/b$a;

    sput-object v0, Lcom/ss/thor/b;->d:Lcom/ss/thor/c;

    :cond_0
    return-void
.end method
