.class public final Lcom/moba/unityplugin/ExceptionHandlerManager;
.super Ljava/lang/Object;
.source "ExceptionHandlerManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ExceptionHandlerManager"

.field private static mDebug:Z = false

.field private static mGameObjectMethodName:Ljava/lang/String; = ""

.field private static mGameObjectName:Ljava/lang/String; = ""


# direct methods
.method static bridge synthetic -$$Nest$sfgetmDebug()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/ExceptionHandlerManager;->mDebug:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmGameObjectMethodName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/ExceptionHandlerManager;->mGameObjectMethodName:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmGameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/ExceptionHandlerManager;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static CheckHistoryException()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ExceptionHandler;->getInstance()Lcom/moba/unityplugin/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ExceptionHandler;->checkHistoryException()V

    return-void
.end method

.method public static GetStackInfo()Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetUncaughtException(Z)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ExceptionHandler;->getInstance()Lcom/moba/unityplugin/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ExceptionHandler;->getUncaughtException(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Install(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ExceptionHandler;->getInstance()Lcom/moba/unityplugin/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ExceptionHandler;->install(Landroid/content/Context;)V

    return-void
.end method

.method public static Raise()V
    .locals 2

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "java-oops"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static SetCallback(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/moba/unityplugin/ExceptionHandlerManager;->mGameObjectName:Ljava/lang/String;

    :cond_0
    if-eqz p1, :cond_1

    sput-object p1, Lcom/moba/unityplugin/ExceptionHandlerManager;->mGameObjectMethodName:Ljava/lang/String;

    :cond_1
    sget-boolean p0, Lcom/moba/unityplugin/ExceptionHandlerManager;->mDebug:Z

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "SetCallback, gameObjectName: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/moba/unityplugin/ExceptionHandlerManager;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", methodName: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lcom/moba/unityplugin/ExceptionHandlerManager;->mGameObjectMethodName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ExceptionHandlerManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/ExceptionHandler;->getInstance()Lcom/moba/unityplugin/ExceptionHandler;

    move-result-object p0

    new-instance p1, Lcom/moba/unityplugin/ExceptionHandlerManager$1;

    invoke-direct {p1}, Lcom/moba/unityplugin/ExceptionHandlerManager$1;-><init>()V

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ExceptionHandler;->setCallback(Lcom/moba/unityplugin/ExceptionHandler$HandleCallback;)V

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 1

    sput-boolean p0, Lcom/moba/unityplugin/ExceptionHandlerManager;->mDebug:Z

    invoke-static {}, Lcom/moba/unityplugin/ExceptionHandler;->getInstance()Lcom/moba/unityplugin/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/ExceptionHandler;->setDebug(Z)V

    return-void
.end method

.method public static Uninstall()V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/ExceptionHandler;->getInstance()Lcom/moba/unityplugin/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/ExceptionHandler;->uninstall()V

    return-void
.end method
