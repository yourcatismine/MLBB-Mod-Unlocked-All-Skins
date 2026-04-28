.class final Lcom/bytedance/crash/Npth$1;
.super Lcom/bytedance/crash/NpthApi;
.source "Npth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/Npth;->init(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/crash/NpthApi;-><init>()V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/util/w;->start()V

    return-void
.end method

.method protected a(Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/Npth$1$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/crash/Npth$1$1;-><init>(Lcom/bytedance/crash/Npth$1;Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V

    sget-object p1, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    invoke-static {v0, p1}, Lcom/bytedance/crash/Npth;->addAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method protected a(Ljava/lang/String;)V
    .locals 1

    const-string v0, "3.1.6-rc.68-g.oversea"

    invoke-static {p1, v0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->checkSoFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/crash/Npth;->registerSdk(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected a(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/crash/Npth;->addTags(Ljava/util/Map;)V

    return-void
.end method

.method protected b()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getByTraceId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/crash/nativecrash/NativeImpl;->checkSoFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected c()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->forceUploadAll()V

    return-void
.end method
