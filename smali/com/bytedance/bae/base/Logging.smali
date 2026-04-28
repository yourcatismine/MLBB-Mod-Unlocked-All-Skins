.class public Lcom/bytedance/bae/base/Logging;
.super Ljava/lang/Object;
.source "Logging.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/bae/base/Logging$Severity;,
        Lcom/bytedance/bae/base/Logging$TraceLevel;
    }
.end annotation


# static fields
.field private static final fallbackLogger:Ljava/util/logging/Logger;

.field private static loggable:Lcom/bytedance/bae/base/Loggable;

.field private static loggableSeverity:Lcom/bytedance/bae/base/Logging$Severity;

.field private static volatile loggingEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/bae/base/Logging;->createFallbackLogger()Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/bytedance/bae/base/Logging;->fallbackLogger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createFallbackLogger()Ljava/util/logging/Logger;
    .locals 2

    const-string v0, "org.webrtc.Logging"

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sget-object v1, Ljava/util/logging/Level;->ALL:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->setLevel(Ljava/util/logging/Level;)V

    return-object v0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_DEBUG:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static deleteInjectedLoggable()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/bae/base/Logging;->loggable:Lcom/bytedance/bae/base/Loggable;

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_ERROR:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_ERROR:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/bae/base/Logging$Severity;->LS_ERROR:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/bae/base/Logging$Severity;->LS_ERROR:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {p2}, Lcom/bytedance/bae/base/Logging;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static enableLogThreads()V
    .locals 0

    invoke-static {}, Lcom/bytedance/bae/base/Logging;->nativeEnableLogThreads()V

    return-void
.end method

.method public static enableLogTimeStamps()V
    .locals 0

    invoke-static {}, Lcom/bytedance/bae/base/Logging;->nativeEnableLogTimeStamps()V

    return-void
.end method

.method public static declared-synchronized enableLogToDebugOutput(Lcom/bytedance/bae/base/Logging$Severity;)V
    .locals 2

    const-class v0, Lcom/bytedance/bae/base/Logging;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/bae/base/Logging;->loggable:Lcom/bytedance/bae/base/Loggable;

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/bae/base/Logging$Severity;->ordinal()I

    move-result p0

    invoke-static {p0}, Lcom/bytedance/bae/base/Logging;->nativeEnableLogToDebugOutput(I)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/bae/base/Logging;->loggingEnabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Logging to native debug output not supported while Loggable is injected. Delete the Loggable before calling this method."

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static enableTracing(Ljava/lang/String;Ljava/util/EnumSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/EnumSet<",
            "Lcom/bytedance/bae/base/Logging$TraceLevel;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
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

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_INFO:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static injectLoggable(Lcom/bytedance/bae/base/Loggable;Lcom/bytedance/bae/base/Logging$Severity;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/bytedance/bae/base/Logging;->loggable:Lcom/bytedance/bae/base/Loggable;

    sput-object p1, Lcom/bytedance/bae/base/Logging;->loggableSeverity:Lcom/bytedance/bae/base/Logging$Severity;

    :cond_0
    return-void
.end method

.method public static log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_6

    if-eqz p2, :cond_6

    sget-object v0, Lcom/bytedance/bae/base/Logging;->loggable:Lcom/bytedance/bae/base/Loggable;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/bae/base/Logging$Severity;->ordinal()I

    move-result v0

    sget-object v1, Lcom/bytedance/bae/base/Logging;->loggableSeverity:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-virtual {v1}, Lcom/bytedance/bae/base/Logging$Severity;->ordinal()I

    move-result v1

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/bae/base/Logging;->loggable:Lcom/bytedance/bae/base/Loggable;

    invoke-interface {v0, p2, p0, p1}, Lcom/bytedance/bae/base/Loggable;->onLogMessage(Ljava/lang/String;Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;)V

    return-void

    :cond_1
    sget-boolean v0, Lcom/bytedance/bae/base/Logging;->loggingEnabled:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/bae/base/Logging$Severity;->ordinal()I

    move-result p0

    invoke-static {p0, p1, p2}, Lcom/bytedance/bae/base/Logging;->nativeLog(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    sget-object v0, Lcom/bytedance/bae/base/Logging$1;->$SwitchMap$com$bytedance$bae$base$Logging$Severity:[I

    invoke-virtual {p0}, Lcom/bytedance/bae/base/Logging$Severity;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_5

    const/4 v0, 0x2

    if-eq p0, v0, :cond_4

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3

    sget-object p0, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    goto :goto_0

    :cond_3
    sget-object p0, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    goto :goto_0

    :cond_4
    sget-object p0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    goto :goto_0

    :cond_5
    sget-object p0, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    :goto_0
    sget-object v0, Lcom/bytedance/bae/base/Logging;->fallbackLogger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    return-void

    :cond_6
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

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_TRACE:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_WARNING:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/bae/base/Logging$Severity;->LS_WARNING:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {v0, p0, p1}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/bae/base/Logging$Severity;->LS_WARNING:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/bae/base/Logging$Severity;->LS_WARNING:Lcom/bytedance/bae/base/Logging$Severity;

    invoke-static {p2}, Lcom/bytedance/bae/base/Logging;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p0, p2}, Lcom/bytedance/bae/base/Logging;->log(Lcom/bytedance/bae/base/Logging$Severity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
