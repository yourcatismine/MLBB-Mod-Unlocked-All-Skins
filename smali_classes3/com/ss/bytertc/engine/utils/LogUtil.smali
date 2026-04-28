.class public Lcom/ss/bytertc/engine/utils/LogUtil;
.super Ljava/lang/Object;
.source "LogUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;,
        Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;
    }
.end annotation


# static fields
.field private static final DEBUG_LEVEL:Ljava/lang/String; = "DEBUG"

.field public static final DIR_TAIL:Ljava/lang/String; = "logs"

.field private static final ERROR_LEVEL:Ljava/lang/String; = "ERROR"

.field private static final INFO_LEVEL:Ljava/lang/String; = "INFO"

.field private static final LOG_TAG:Ljava/lang/String; = "ByteRTC"

.field private static final WARN_LEVEL:Ljava/lang/String; = "WARNING"

.field private static sDeviceID:Ljava/lang/String;

.field private static sLogDir:Ljava/lang/String;

.field private static sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

.field private static sLoggerSink:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLoggerSink:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sDeviceID:Ljava/lang/String;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_INFO:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sput-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sput-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogDir:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_DEBUG:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "[msg:%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_DEBUG:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ByteRTC"

    aput-object v4, v3, v2

    aput-object p0, v3, v0

    const/4 p0, 0x2

    aput-object p1, v3, p0

    const-string p0, "[%s:%s]:%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {v1, p0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_ERROR:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "[msg:%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_ERROR:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ByteRTC"

    aput-object v4, v3, v2

    aput-object p0, v3, v0

    const/4 p0, 0x2

    aput-object p1, v3, p0

    const-string p0, "[%s:%s]:%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {v1, p0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 5

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_ERROR:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "[msg:%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_ERROR:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ByteRTC"

    aput-object v4, v3, v2

    aput-object p0, v3, v0

    const/4 p0, 0x2

    aput-object p1, v3, p0

    const-string p0, "[%s:%s]:%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public static getDeviceID()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sDeviceID:Ljava/lang/String;

    return-object v0
.end method

.method public static getLogDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogDir:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "RTCEngine"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "Log"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "logs"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogDir:Ljava/lang/String;

    return-object p0
.end method

.method public static getLogLevel()Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    return-object v0
.end method

.method private static getLoggerSink()Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLoggerSink:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    return-object v0
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_INFO:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "[msg:%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_INFO:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ByteRTC"

    aput-object v4, v3, v2

    aput-object p0, v3, v0

    const/4 p0, 0x2

    aput-object p1, v3, p0

    const-string p0, "[%s:%s]:%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {v1, p0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method private static notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLoggerSink:Ljava/util/concurrent/atomic/AtomicReference;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/ss/bytertc/engine/utils/LogUtil;->getLoggerSink()Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1, p2}, Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;->onLoggerMessage(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public static setDebug(Z)V
    .locals 0

    return-void
.end method

.method public static setDeviceID(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/ss/bytertc/engine/utils/LogUtil;->sDeviceID:Ljava/lang/String;

    return-void
.end method

.method public static setLogDir(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "logs"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogDir:Ljava/lang/String;

    return-void
.end method

.method public static setLogLevel(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;)V
    .locals 0

    sput-object p0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    return-void
.end method

.method public static setLoggerSink(Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;)V
    .locals 2

    if-eqz p0, :cond_0

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLoggerSink:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/ss/bytertc/engine/utils/LogUtil;->sLoggerSink:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lcom/ss/bytertc/engine/utils/LogUtil;->getLoggerSink()Lcom/ss/bytertc/engine/utils/LogUtil$LoggerSink;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/facebook/internal/FetchedAppSettingsManager$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_WARNING:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "[msg:%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_WARNING:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ByteRTC"

    aput-object v4, v3, v2

    aput-object p0, v3, v0

    const/4 p0, 0x2

    aput-object p1, v3, p0

    const-string p0, "[%s:%s]:%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {v1, p0, p1}, Lcom/ss/bytertc/engine/utils/LogUtil;->notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 5

    sget-object v0, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_WARNING:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil;->sLogLevel:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    invoke-virtual {v0, v1}, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "[msg:%s]"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;->LOG_LEVEL_WARNING:Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ByteRTC"

    aput-object v4, v3, v2

    aput-object p0, v3, v0

    const/4 p0, 0x2

    aput-object p1, v3, p0

    const-string p0, "[%s:%s]:%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p2}, Lcom/ss/bytertc/engine/utils/LogUtil;->notifyLoggerSinks(Lcom/ss/bytertc/engine/utils/LogUtil$LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
