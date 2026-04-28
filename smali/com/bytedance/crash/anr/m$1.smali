.class final Lcom/bytedance/crash/anr/m$1;
.super Ljava/lang/Object;
.source "LooperMonitor.java"

# interfaces
.implements Lcom/bytedance/crash/runtime/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/m;->startMainLooperMonitor(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public configFresh()V
    .locals 0

    return-void
.end method

.method public configInit()V
    .locals 5

    const-string v0, "NPTH_KEY init FAILED, status_code: "

    const-string v1, "NPTH_KEY init,status_code: "

    invoke-static {}, Lcom/bytedance/crash/anr/m;->setMessageLogging()V

    invoke-static {}, Lcom/bytedance/crash/runtime/config/c;->c()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/bytedance/crash/runtime/config/c;->d()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enablePthreadKeyMonitor()Z

    move-result v2

    const-string v3, "LooperMonitor"

    if-eqz v2, :cond_1

    :try_start_0
    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->init()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->pthreadKeyMonitorInit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_1
    :goto_0
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableEnvMonitor()Z

    move-result v0

    const/16 v1, 0x15

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-gt v0, v2, :cond_2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableDebug()Z

    move-result v2

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v2, v4}, Lcom/bytedance/crash/util/NativeTools;->EnvMonitor(ZI)V

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableGwpASAN()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->isLocalTest()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/entity/e;->getBytestGwpAsanFlag()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableNativeHeapTrack()Z

    move-result v0

    if-nez v0, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-gt v0, v1, :cond_4

    const-string v0, "[xasan] enable. "

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/crash/NpthCore;->startGwpAsan(Z)V

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableNativeHeapTrack()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "NativeHeapTracker enable."

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->g()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/NpthCore;->a(Lorg/json/JSONArray;)V

    :cond_5
    return-void
.end method
