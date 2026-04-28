.class public Lcom/muf/sdk/gsdk/crash/Alog;
.super Ljava/lang/Object;
.source "Alog.java"

# interfaces
.implements Lcom/muf/sdk/api/crash/Logger;


# static fields
.field private static final TAG:Ljava/lang/String; = "Alog"


# instance fields
.field private glog:Lcom/bytedance/ttgame/glog/lib/GLog;

.field private sandbox:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/gsdk/crash/Alog;->glog:Lcom/bytedance/ttgame/glog/lib/GLog;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/muf/sdk/gsdk/crash/Alog;->sandbox:Z

    return-void
.end method


# virtual methods
.method public E(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/crash/Alog;->glog:Lcom/bytedance/ttgame/glog/lib/GLog;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-boolean p2, p0, Lcom/muf/sdk/gsdk/crash/Alog;->sandbox:Z

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public I(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/crash/Alog;->glog:Lcom/bytedance/ttgame/glog/lib/GLog;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLog;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-boolean p2, p0, Lcom/muf/sdk/gsdk/crash/Alog;->sandbox:Z

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected Init(Landroid/app/Application;Z)V
    .locals 3

    iput-boolean p2, p0, Lcom/muf/sdk/gsdk/crash/Alog;->sandbox:Z

    :try_start_0
    invoke-static {}, Lcom/bytedance/ttgame/glog/lib/GLog;->newInstance()Lcom/bytedance/ttgame/glog/lib/GLog;

    move-result-object v0

    new-instance v1, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p2}, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->setDebug(Z)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->setLevel(I)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->setEnableI18n(Z)Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/ttgame/glog/api/GLogConfig$Builder;->build()Lcom/bytedance/ttgame/glog/api/GLogConfig;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/glog/lib/GLog;->init(Lcom/bytedance/ttgame/glog/api/GLogConfig;)V

    iput-object v0, p0, Lcom/muf/sdk/gsdk/crash/Alog;->glog:Lcom/bytedance/ttgame/glog/lib/GLog;

    invoke-static {p0}, Lcom/muf/sdk/service/crash/LogService;->SetLogService(Lcom/muf/sdk/api/crash/Logger;)V

    new-instance v0, Lcom/muf/sdk/gsdk/crash/ActivityTracer;

    invoke-direct {v0, p0}, Lcom/muf/sdk/gsdk/crash/ActivityTracer;-><init>(Lcom/muf/sdk/gsdk/crash/Alog;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Init, Exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Alog"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public W(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/crash/Alog;->glog:Lcom/bytedance/ttgame/glog/lib/GLog;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/ttgame/glog/lib/GLog;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-boolean p2, p0, Lcom/muf/sdk/gsdk/crash/Alog;->sandbox:Z

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
