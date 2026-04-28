.class public final Lperfsight/pp/h;
.super Landroid/os/HandlerThread;
.source "MessageLoop.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lperfsight/pp/h$a;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001:\u0001\u0011B\u0011\u0012\u0008\u0010\u000e\u001a\u0004\u0018\u00010\r\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\u0008\u0010\u0003\u001a\u00020\u0002H\u0016J\u0008\u0010\u0005\u001a\u00020\u0004H\u0016J\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0006J\u0006\u0010\u0008\u001a\u00020\u0004R\u0018\u0010\t\u001a\u0004\u0018\u00010\u00068\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\t\u0010\nR\u0016\u0010\u000b\u001a\u00020\u00048\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/core/MessageLoop;",
        "Landroid/os/HandlerThread;",
        "",
        "start",
        "",
        "quitSafely",
        "Landroid/os/Handler;",
        "getHandler",
        "isQuit",
        "handler",
        "Landroid/os/Handler;",
        "quit",
        "Z",
        "",
        "name",
        "<init>",
        "(Ljava/lang/String;)V",
        "Companion",
        "perfsight_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
.end annotation


# static fields
.field public static final a:Lperfsight/pp/h$a;

.field private static b:Ljava/util/concurrent/ScheduledExecutorService;


# instance fields
.field private c:Landroid/os/Handler;

.field private d:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lperfsight/pp/h$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lperfsight/pp/h$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lperfsight/pp/h;->a:Lperfsight/pp/h$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic a()Ljava/util/concurrent/ScheduledExecutorService;
    .locals 1

    sget-object v0, Lperfsight/pp/h;->b:Ljava/util/concurrent/ScheduledExecutorService;

    return-object v0
.end method

.method public static final synthetic a(Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 0

    sput-object p0, Lperfsight/pp/h;->b:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method


# virtual methods
.method public final b()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lperfsight/pp/h;->c:Landroid/os/Handler;

    return-object v0
.end method

.method public final c()Z
    .locals 1

    iget-boolean v0, p0, Lperfsight/pp/h;->d:Z

    return v0
.end method

.method public quitSafely()Z
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lperfsight/pp/h;->d:Z

    invoke-super {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    move-result v0

    return v0
.end method

.method public start()V
    .locals 3

    invoke-super {p0}, Landroid/os/HandlerThread;->start()V

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    sput-object v0, Lperfsight/pp/h;->b:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lperfsight/pp/h$b;

    invoke-direct {v2}, Lperfsight/pp/h$b;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lperfsight/pp/h;->c:Landroid/os/Handler;

    return-void
.end method
