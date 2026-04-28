.class public Lcom/bytedance/realx/base/RXLogging;
.super Ljava/lang/Object;
.source "RXLogging.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/realx/base/RXLogging$TraceLevel;,
        Lcom/bytedance/realx/base/RXLogging$Severity;
    }
.end annotation


# static fields
.field private static loggableSeverity:Lcom/bytedance/realx/base/RXLogging$Severity; = null

.field private static volatile loggingEnabled:Z = true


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

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_DEBUG:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_ERROR:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_ERROR:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_ERROR:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_ERROR:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {p2}, Lcom/bytedance/realx/base/RXLogging;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static enableLogThreads()V
    .locals 0

    invoke-static {}, Lcom/bytedance/realx/base/RXLogging;->nativeEnableLogThreads()V

    return-void
.end method

.method public static enableLogTimeStamps()V
    .locals 0

    invoke-static {}, Lcom/bytedance/realx/base/RXLogging;->nativeEnableLogTimeStamps()V

    return-void
.end method

.method public static declared-synchronized enableLogToDebugOutput(Lcom/bytedance/realx/base/RXLogging$Severity;)V
    .locals 1

    const-class v0, Lcom/bytedance/realx/base/RXLogging;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/realx/base/RXLogging$Severity;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/bytedance/realx/base/RXLogging;->nativeEnableLogToDebugOutput(I)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/realx/base/RXLogging;->loggingEnabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_INFO:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    sget-boolean v0, Lcom/bytedance/realx/base/RXLogging;->loggingEnabled:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/realx/base/RXLogging$Severity;->ordinal()I

    move-result p0

    invoke-static {p0, p1, p2}, Lcom/bytedance/realx/base/RXLogging;->nativeLog(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Logging tag or message may not be null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static native nativeEnableLogThreads()V
.end method

.method private static native nativeEnableLogTimeStamps()V
.end method

.method private static native nativeEnableLogToDebugOutput(I)V
.end method

.method private static native nativeLog(ILjava/lang/String;Ljava/lang/String;)V
.end method

.method public static t(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_TRACE:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_WARNING:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_WARNING:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_WARNING:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/realx/base/RXLogging$Severity;->LS_WARNING:Lcom/bytedance/realx/base/RXLogging$Severity;

    invoke-static {p2}, Lcom/bytedance/realx/base/RXLogging;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lcom/bytedance/realx/base/RXLogging;->log(Lcom/bytedance/realx/base/RXLogging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
