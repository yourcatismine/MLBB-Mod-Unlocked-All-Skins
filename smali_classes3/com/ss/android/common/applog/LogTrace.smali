.class public Lcom/ss/android/common/applog/LogTrace;
.super Ljava/lang/Object;
.source "LogTrace.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;,
        Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;
    }
.end annotation


# static fields
.field public static final TRACE_LOG_DATA_STATE_CHANGE:I = 0x4

.field public static final TRACE_LOG_DISCARD:I = 0x1

.field public static final TRACE_LOG_EVENT_SIZE_OVERFLOW:I = 0x5

.field public static final TRACE_LOG_EXPIRED:I = 0x3

.field public static final TRACE_LOG_INSERT_RESULT:I = 0x2

.field public static final TRACE_LOG_PACK_SIZE_OVERFLOW:I = 0x6

.field public static final TRACE_LOG_REQUEST_RESULT:I

.field private static volatile sHandler:Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;

.field private static volatile sTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/LogTrace;->sTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    return-object v0
.end method

.method public static notifyLogTrace(II[Ljava/lang/Object;)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/LogTrace;->sHandler:Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    iput p1, p0, Landroid/os/Message;->arg1:I

    iput-object p2, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method static registerLogRequestCallback(Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;)V
    .locals 2

    sput-object p0, Lcom/ss/android/common/applog/LogTrace;->sTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    sget-object p0, Lcom/ss/android/common/applog/LogTrace;->sHandler:Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;

    if-nez p0, :cond_1

    const-class p0, Lcom/ss/android/common/applog/LogTrace;

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/ss/android/common/applog/LogTrace;->sHandler:Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "LogTraceThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/ss/android/common/applog/LogTrace;->sHandler:Lcom/ss/android/common/applog/LogTrace$LogTraceHandler;

    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    return-void
.end method
