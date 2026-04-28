.class Lgsdk/impl/crash/isolate/a$a;
.super Ljava/lang/Object;
.source "AppLogInitHelper.java"

# interfaces
.implements Lcom/ss/android/common/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgsdk/impl/crash/isolate/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getAbClient()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAbFeature()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAbFlag()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getAbGroup()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAbVersion()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAid()I
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "parse aid failed, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CrashService"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x6f6

    return v0
.end method

.method public getAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getChannel()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getChannel()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "GooglePlay"

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public getFeedbackAppKey()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getManifestVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getManifestVersionCode()I
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->c(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public getStringAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTweakedChannel()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getChannel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUpdateVersionCode()I
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->d(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVersionCode()I
    .locals 1

    iget-object v0, p0, Lgsdk/impl/crash/isolate/a$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lgsdk/impl/crash/isolate/f;->c(Landroid/content/Context;)I

    move-result v0

    return v0
.end method
