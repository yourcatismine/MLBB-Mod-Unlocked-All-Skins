.class public Lcom/ss/android/common/applog/ApplogServiceImpl;
.super Ljava/lang/Object;
.source "ApplogServiceImpl.java"

# interfaces
.implements Lcom/service/middleware/applog/ApplogService;


# static fields
.field public static volatile cachedHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b;

.field public static volatile isServicePrepared:Z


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

.method public static handleCachedData()V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->cachedHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->cachedHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b;

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->registerHeaderCustomCallback(Lcom/service/middleware/applog/b;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public onEvent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "ApplogService not prepared!"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static {p1, p2, p3}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "ApplogService not prepared!"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static/range {p1 .. p8}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    goto :goto_0

    :cond_0
    const-string p1, "ApplogService not prepared!"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static/range {p1 .. p9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    const-string p1, "ApplogService not prepared!"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static/range {p1 .. p9}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZ)V

    goto :goto_0

    :cond_0
    const-string p1, "ApplogService not prepared!"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static/range {p1 .. p10}, Lcom/ss/android/common/applog/TeaAgent;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZLorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    const-string p1, "ApplogService not prepared!"

    invoke-static {p1}, Lcom/ss/android/common/util/b;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public registerHeaderCustomCallback(Lcom/service/middleware/applog/b;)V
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/applog/ApplogServiceImpl;->isServicePrepared:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ss/android/common/applog/AppLog;->registerHeaderCustomCallback(Lcom/service/middleware/applog/b;)V

    goto :goto_0

    :cond_0
    sput-object p1, Lcom/ss/android/common/applog/ApplogServiceImpl;->cachedHeaderCustomTimelyCallback:Lcom/service/middleware/applog/b;

    :goto_0
    return-void
.end method
