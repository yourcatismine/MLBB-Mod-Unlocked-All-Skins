.class Lgsdk/impl/crash/isolate/c$1;
.super Ljava/lang/Object;
.source "NativeCrashMonitorLifecycleCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgsdk/impl/crash/isolate/c;->onActivityResumed(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lgsdk/impl/crash/isolate/c;


# direct methods
.method public static synthetic $r8$lambda$kb8PGEdaHHv0kgNQhEBLCOW4y6o(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;
    .locals 0

    invoke-static {p0}, Lgsdk/impl/crash/isolate/c$1;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lgsdk/impl/crash/isolate/c;)V
    .locals 0

    iput-object p1, p0, Lgsdk/impl/crash/isolate/c$1;->a:Lgsdk/impl/crash/isolate/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;
    .locals 3

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nativeMonitorInitTime"

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "CrashService"

    :try_start_0
    iget-object v1, p0, Lgsdk/impl/crash/isolate/c$1;->a:Lgsdk/impl/crash/isolate/c;

    invoke-static {v1}, Lgsdk/impl/crash/isolate/c;->a(Lgsdk/impl/crash/isolate/c;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->startMonitorNativeCrash(Landroid/content/Context;)Z

    const-string/jumbo v1, "start native crash monitor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lgsdk/impl/crash/isolate/c$1$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lgsdk/impl/crash/isolate/c$1$$ExternalSyntheticLambda0;-><init>()V

    sget-object v2, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    invoke-static {v1, v2}, Lcom/bytedance/crash/Npth;->addAttachLongUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "exception when start native monitor "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
