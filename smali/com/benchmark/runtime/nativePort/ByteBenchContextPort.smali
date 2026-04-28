.class public Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;
.super Ljava/lang/Object;
.source "ByteBenchContextPort.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native native_init(J)V
.end method


# virtual methods
.method public nativeInit(Lcom/benchmark/runtime/ByteBenchContext;)V
    .locals 4

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/benchmark/ByteBenchBundle;->obtain()Lcom/benchmark/ByteBenchBundle;

    move-result-object v0

    const-string v1, "device_model"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getDeviceModel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "status"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getStatus()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setInt(Ljava/lang/String;I)I

    const-string v1, "appid"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setInt(Ljava/lang/String;I)I

    const-string v1, "app_name"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getAppName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "update_version_code"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getUpdateVersionCode()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/benchmark/ByteBenchBundle;->setLong(Ljava/lang/String;J)I

    const-string v1, "app_version"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getAppVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "did"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getDid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "uid"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getUid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "is_open_runtime_decision"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->isIsOpenRuntimeDecision()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setBool(Ljava/lang/String;Z)I

    const-string/jumbo v1, "workspace"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getWorkspace()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "base_url"

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getBaseUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/benchmark/ByteBenchBundle;->obtain()Lcom/benchmark/ByteBenchBundle;

    move-result-object v1

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getLibraInfo()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string p1, "libraInfo"

    invoke-virtual {v0, p1, v1}, Lcom/benchmark/ByteBenchBundle;->setBundle(Ljava/lang/String;Lcom/benchmark/ByteBenchBundle;)I

    :cond_2
    invoke-virtual {v0}, Lcom/benchmark/ByteBenchBundle;->getHandle()J

    move-result-wide v2

    invoke-direct {p0, v2, v3}, Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;->native_init(J)V

    invoke-virtual {v0}, Lcom/benchmark/ByteBenchBundle;->recycle()V

    invoke-virtual {v1}, Lcom/benchmark/ByteBenchBundle;->recycle()V

    return-void
.end method
