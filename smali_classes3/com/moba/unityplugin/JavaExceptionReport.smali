.class public Lcom/moba/unityplugin/JavaExceptionReport;
.super Ljava/lang/Object;
.source "JavaExceptionReport.java"


# static fields
.field private static TAG:Ljava/lang/String; = "JavaExceptionReport"

.field private static mInstance:Lcom/moba/unityplugin/JavaExceptionReport;


# instance fields
.field private mFunctionName:Ljava/lang/String;

.field private mGameObjectName:Ljava/lang/String;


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

.method public static getInstance()Lcom/moba/unityplugin/JavaExceptionReport;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/JavaExceptionReport;->mInstance:Lcom/moba/unityplugin/JavaExceptionReport;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/JavaExceptionReport;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/JavaExceptionReport;->mInstance:Lcom/moba/unityplugin/JavaExceptionReport;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/JavaExceptionReport;

    invoke-direct {v1}, Lcom/moba/unityplugin/JavaExceptionReport;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/JavaExceptionReport;->mInstance:Lcom/moba/unityplugin/JavaExceptionReport;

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
    sget-object v0, Lcom/moba/unityplugin/JavaExceptionReport;->mInstance:Lcom/moba/unityplugin/JavaExceptionReport;

    return-object v0
.end method


# virtual methods
.method public Init(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/JavaExceptionReport;->mGameObjectName:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/unityplugin/JavaExceptionReport;->mFunctionName:Ljava/lang/String;

    return-void
.end method

.method public Report(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/JavaExceptionReport;->mGameObjectName:Ljava/lang/String;

    const-string v1, ""

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/JavaExceptionReport;->mFunctionName:Ljava/lang/String;

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v2, "className"

    invoke-virtual {v0, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "functionName"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "info"

    invoke-virtual {v0, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p2, Lcom/moba/unityplugin/JavaExceptionReport;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Report, Json Exception: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    :try_start_1
    iget-object p1, p0, Lcom/moba/unityplugin/JavaExceptionReport;->mGameObjectName:Ljava/lang/String;

    iget-object p2, p0, Lcom/moba/unityplugin/JavaExceptionReport;->mFunctionName:Ljava/lang/String;

    invoke-static {p1, p2, v1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_1

    sget-object p2, Lcom/moba/unityplugin/JavaExceptionReport;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Report, UnitySendMessage Exception: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method
