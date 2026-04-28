.class public Lcom/ss/android/common/applog/NetUtil;
.super Ljava/lang/Object;
.source "NetUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/applog/NetUtil$IExtraParams;,
        Lcom/ss/android/common/applog/NetUtil$IAppParam;
    }
.end annotation


# static fields
.field private static volatile APP_LOG_ENCRYPT_COUNT:Ljava/lang/String; = null

.field private static final APP_LOG_ENCRYPT_FAILD_COUNT:Ljava/lang/String; = "app_log_encrypt_faild_count"

.field public static final KEYS_CONFIG_QUERY:[Ljava/lang/String;

.field public static final KEYS_PLAINTEXT:[Ljava/lang/String;

.field public static final KEYS_REPORT_QUERY:[Ljava/lang/String;

.field private static final KEY_AB_VERSION:Ljava/lang/String; = "ab_version"

.field private static final KEY_DEVICE_PLATFORM:Ljava/lang/String; = "device_platform"

.field private static final KEY_IID:Ljava/lang/String; = "iid"

.field private static final KEY_TT_DATA:Ljava/lang/String; = "tt_data"

.field private static mLock:Ljava/lang/Object;

.field private static sAliYunHandler:Lcom/ss/android/common/applog/IAliYunHandler;

.field private static sAppContext:Lcom/ss/android/common/a;

.field public static sAppParam:Lcom/ss/android/common/applog/NetUtil$IAppParam;

.field private static final sCustomParam:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sEncryptFaildCount:I

.field private static volatile sExtraparams:Lcom/ss/android/common/applog/NetUtil$IExtraParams;

.field private static sFilter:Lcom/bytedance/bdinstall/intf/b;

.field private static volatile sIsReadConfigFromSP:Z

.field private static volatile sIsWriteConfigSP:Z

.field private static final sL0OnlyParams:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const-string v0, "aid"

    const-string v1, "app_version"

    const-string/jumbo v2, "tt_data"

    const-string v3, "device_id"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ss/android/common/applog/NetUtil;->KEYS_PLAINTEXT:[Ljava/lang/String;

    const-string v1, "device_platform"

    const-string v4, "iid"

    filled-new-array {v2, v1, v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->KEYS_CONFIG_QUERY:[Ljava/lang/String;

    const-string v1, "aid"

    const-string/jumbo v2, "version_code"

    const-string v3, "ab_version"

    const-string v4, "device_id"

    const-string v5, "iid"

    const-string v6, "device_platform"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->KEYS_REPORT_QUERY:[Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->sAppContext:Lcom/ss/android/common/a;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->mLock:Ljava/lang/Object;

    const-string v0, "app_log_encrypt_switch_count"

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->APP_LOG_ENCRYPT_COUNT:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->sCustomParam:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/ss/android/common/applog/NetUtil;->sL0OnlyParams:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activePutCommonParams(Ljava/lang/StringBuilder;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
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

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    invoke-static {p0, p1, v0}, Lcom/ss/android/common/applog/NetUtil;->addCommonParamsWithLevel(Ljava/lang/String;ZLcom/bytedance/bdinstall/a;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addCommonParamsWithLevel(Ljava/lang/String;ZLcom/bytedance/bdinstall/a;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->sAppContext:Lcom/ss/android/common/a;

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1, p2}, Lcom/ss/android/common/applog/NetUtil;->appendCommonParamsWithLevel(Ljava/lang/StringBuilder;ZLcom/bytedance/bdinstall/a;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static addCustomParams(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/bdinstall/a;->L1:Lcom/bytedance/bdinstall/a;

    invoke-static {p0, p1, v0}, Lcom/ss/android/common/applog/NetUtil;->addCustomParamsWithLevel(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/bdinstall/a;)V

    return-void
.end method

.method public static addCustomParamsWithLevel(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/bdinstall/a;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/ss/android/common/applog/NetUtil$4;->$SwitchMap$com$bytedance$bdinstall$Level:[I

    invoke-virtual {p2}, Lcom/bytedance/bdinstall/a;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_3

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/ss/android/common/applog/NetUtil;->sCustomParam:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    sget-object p2, Lcom/ss/android/common/applog/NetUtil;->sL0OnlyParams:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_0
    return-void
.end method

.method private static addFailedCount(Landroid/content/Context;)V
    .locals 4

    sget-boolean v0, Lcom/ss/android/common/applog/NetUtil;->sIsReadConfigFromSP:Z

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/NetUtil;->APP_LOG_ENCRYPT_COUNT:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "app_log_encrypt_faild_count"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "app_log_encrypt_faild_count"

    sget v2, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sput-boolean v3, Lcom/ss/android/common/applog/NetUtil;->sIsReadConfigFromSP:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private static appendCommonParam(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/ss/android/deviceregister/utils/e;->isHarmonyUI()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "harmony"

    goto :goto_0

    :cond_0
    const-string v0, "android"

    :goto_0
    const-string v1, "os"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    invoke-static {}, Lcom/ss/android/deviceregister/utils/e;->isHarmonyUI()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string/jumbo v0, "sub_os_api"

    const-string v1, "hw_sc.build.os.apiversion"

    invoke-static {v1}, Lcom/ss/android/deviceregister/utils/h;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

.method public static appendCommonParams(Ljava/lang/StringBuilder;Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    invoke-static {p0, p1, v0}, Lcom/ss/android/common/applog/NetUtil;->appendCommonParamsWithLevel(Ljava/lang/StringBuilder;ZLcom/bytedance/bdinstall/a;)V

    return-void
.end method

.method public static appendCommonParamsWithLevel(Ljava/lang/StringBuilder;ZLcom/bytedance/bdinstall/a;)V
    .locals 5

    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->sAppContext:Lcom/ss/android/common/a;

    if-eqz v0, :cond_4

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v2, p1, p2}, Lcom/ss/android/common/applog/NetUtil;->putCommonParamsWithLevel(Ljava/util/Map;ZLcom/bytedance/bdinstall/a;)V

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, v2, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    :goto_1
    return-void
.end method

.method public static checkHttpRequestException(Ljava/lang/Throwable;[Ljava/lang/String;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 p0, 0x1

    return p0
.end method

.method public static compressAndEncryptData(Landroid/content/Context;[BLjava/lang/String;)[B
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x2000

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v2, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_0
    invoke-virtual {v2, p1}, Ljava/util/zip/GZIPOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/util/zip/GZIPOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->addFailedCount(Landroid/content/Context;)V

    sget v1, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    array-length v0, p1

    invoke-static {p1, v0}, Lcom/bytedance/frameworks/core/encrypt/c;->encrypt([BI)[B

    move-result-object v0

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->minusFailedCount(Landroid/content/Context;)V

    if-nez v0, :cond_2

    sget-object p0, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes_encrypt:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p2, p0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    goto :goto_0

    :cond_1
    array-length p0, p1

    invoke-static {p1, p0}, Lcom/bytedance/frameworks/core/encrypt/c;->encrypt([BI)[B

    move-result-object v0

    if-nez v0, :cond_2

    sget-object p0, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes_encrypt:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p2, p0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    :cond_2
    :goto_0
    return-object v0

    :catchall_0
    move-exception p0

    :try_start_1
    sget-object p1, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes_compress:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p2, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    const-string p1, "compress with gzip exception: "

    invoke-static {p1, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v2}, Ljava/util/zip/GZIPOutputStream;->close()V

    return-object v0

    :catchall_1
    move-exception p0

    invoke-virtual {v2}, Ljava/util/zip/GZIPOutputStream;->close()V

    throw p0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private static copyMap(Ljava/util/Map;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_3
    return-void
.end method

.method public static doPost(Ljava/lang/String;[BZLjava/lang/String;ZZZ)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p2, :cond_0

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/common/utility/k;->compressWithgzip([B)[B

    move-result-object p1

    const-string p2, "Content-Encoding"

    const-string v1, "gzip"

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance p1, Lcom/bytedance/common/utility/d;

    const/4 p2, 0x0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/bytedance/common/utility/d;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_0
    :goto_0
    invoke-static {p3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "Content-Type"

    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-nez p6, :cond_2

    :try_start_1
    invoke-static {}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->getInstance()Lcom/ss/android/ugc/quota/BDNetworkTagManager;

    move-result-object p2

    new-instance p3, Lcom/ss/android/common/applog/NetUtil$1;

    invoke-direct {p3, p5}, Lcom/ss/android/common/applog/NetUtil$1;-><init>(Z)V

    invoke-virtual {p2, p3}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->buildBDNetworkTag(Lcom/ss/android/ugc/quota/c;)Landroid/util/Pair;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_1
    new-instance p2, Lcom/bytedance/common/utility/k$a;

    invoke-direct {p2}, Lcom/bytedance/common/utility/k$a;-><init>()V

    iput-boolean p4, p2, Lcom/bytedance/common/utility/k$a;->addCommonParams:Z

    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object p3

    invoke-virtual {p3, p0, p1, v0, p2}, Lcom/bytedance/common/utility/k;->post(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encryptUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->KEYS_PLAINTEXT:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/ss/android/common/applog/NetUtil;->filterQuery(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v1

    :try_start_0
    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v1, v2}, Lcom/ss/android/common/applog/NetUtil;->compressAndEncryptData(Landroid/content/Context;[BLjava/lang/String;)[B

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v1, v2}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v1

    const-string/jumbo v2, "tt_info"

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0, v2, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public static filterQuery(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    new-instance v0, Ljava/util/HashMap;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri$Builder;->clearQuery()Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAliyunUuid()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->sAliYunHandler:Lcom/ss/android/common/applog/IAliYunHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/ss/android/common/applog/IAliYunHandler;->getCloudUUID()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isBadId(Ljava/lang/String;)Z
    .locals 5

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string/jumbo v0, "unknown"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const-string v0, "None"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-eq v3, v4, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v1
.end method

.method private static minusFailedCount(Landroid/content/Context;)V
    .locals 4

    sget-boolean v0, Lcom/ss/android/common/applog/NetUtil;->sIsWriteConfigSP:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/NetUtil;->APP_LOG_ENCRYPT_COUNT:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget v1, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    const/4 v3, 0x2

    if-le v1, v3, :cond_1

    sget v1, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    sub-int/2addr v1, v3

    sput v1, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    goto :goto_0

    :cond_1
    sput v2, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    :goto_0
    const-string v1, "app_log_encrypt_faild_count"

    sget v2, Lcom/ss/android/common/applog/NetUtil;->sEncryptFaildCount:I

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/ss/android/common/applog/NetUtil;->sIsWriteConfigSP:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_2
    :goto_1
    return-void
.end method

.method public static putCommonParams(Ljava/util/Map;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    invoke-static {p0, p1, v0}, Lcom/ss/android/common/applog/NetUtil;->putCommonParamsWithLevel(Ljava/util/Map;ZLcom/bytedance/bdinstall/a;)V

    return-void
.end method

.method public static putCommonParamsWithLevel(Ljava/util/Map;ZLcom/bytedance/bdinstall/a;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Lcom/bytedance/bdinstall/a;",
            ")V"
        }
    .end annotation

    const-string v0, "idmap = "

    sget-object v1, Lcom/ss/android/common/applog/NetUtil;->sAppContext:Lcom/ss/android/common/a;

    if-eqz p0, :cond_1b

    if-eqz v1, :cond_1b

    if-nez p2, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    :try_start_0
    invoke-interface {v1}, Lcom/ss/android/common/a;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/ss/android/common/util/d;->isMessageProcess(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lcom/ss/android/common/applog/NetUtil;->sAppParam:Lcom/ss/android/common/applog/NetUtil$IAppParam;

    if-eqz v3, :cond_1

    invoke-interface {v1}, Lcom/ss/android/common/a;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Lcom/ss/android/common/applog/NetUtil$IAppParam;->getSSIDs(Landroid/content/Context;Ljava/util/Map;)V

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/common/utility/o;->mapToString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getSSIDs(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {v2}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getSSIDs(Ljava/util/Map;)V

    :goto_0
    const-string v0, "install_id"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "iid"

    invoke-interface {p0, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const-string v0, "device_id"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-interface {p0, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-interface {v1}, Lcom/ss/android/common/a;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->getNetworkAccessType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "ac"

    invoke-interface {p0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-static {v0}, Lcom/ss/android/deviceregister/core/c;->hasAccept(Landroid/content/Context;)Z

    move-result v3

    invoke-interface {v1}, Lcom/ss/android/common/a;->getTweakedChannel()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    const-string v5, "channel"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    invoke-interface {v1}, Lcom/ss/android/common/a;->getAid()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "aid"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1}, Lcom/ss/android/common/a;->getAppName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    const-string v5, "app_name"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    invoke-interface {v1}, Lcom/ss/android/common/a;->getVersionCode()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "version_code"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v4, "version_name"

    invoke-interface {v1}, Lcom/ss/android/common/a;->getVersion()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "device_platform"

    const-string v5, "android"

    invoke-interface {p0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->appendCommonParam(Ljava/util/Map;)V

    invoke-interface {v1}, Lcom/ss/android/common/a;->getAbVersion()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_8

    const-string v5, "ab_version"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    invoke-interface {v1}, Lcom/ss/android/common/a;->getAbClient()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_9

    const-string v5, "ab_client"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    invoke-interface {v1}, Lcom/ss/android/common/a;->getAbGroup()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "ab_group"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    invoke-interface {v1}, Lcom/ss/android/common/a;->getAbFeature()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b

    const-string v5, "ab_feature"

    invoke-interface {p0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    invoke-interface {v1}, Lcom/ss/android/common/a;->getAbFlag()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-lez v8, :cond_c

    const-string v6, "abflag"

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    if-eqz p1, :cond_d

    const-string/jumbo p1, "ssmix"

    const-string v4, "a"

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    const-string p1, "device_type"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "device_brand"

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v4, "language"

    invoke-interface {p0, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v4, "os_api"

    invoke-interface {p0, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_1
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0xa

    if-le v4, v5, :cond_e

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_e
    const-string v4, "os_version"

    invoke-interface {p0, v4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    nop

    :goto_1
    sget-object p1, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    if-ne p2, p1, :cond_10

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isChildMode()Z

    move-result p1

    if-nez p1, :cond_f

    const-string p1, "openudid"

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    sget-object p1, Lcom/ss/android/common/applog/NetUtil;->sAliYunHandler:Lcom/ss/android/common/applog/IAliYunHandler;

    if-eqz p1, :cond_10

    invoke-interface {p1}, Lcom/ss/android/common/applog/IAliYunHandler;->getCloudUUID()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "aliyun_uuid"

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    invoke-interface {v1}, Lcom/ss/android/common/a;->getManifestVersionCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v2, "manifest_version_code"

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1}, Lcom/ss/android/common/a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/common/utility/p;->getScreenResolution(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_11

    const-string/jumbo v2, "resolution"

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    invoke-interface {v1}, Lcom/ss/android/common/a;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/common/utility/p;->getDpi(Landroid/content/Context;)I

    move-result p1

    if-lez p1, :cond_12

    const-string v2, "dpi"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    invoke-interface {v1}, Lcom/ss/android/common/a;->getUpdateVersionCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "update_version_code"

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const-string v2, "_rticket"

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcom/ss/android/common/applog/NetUtil;->sCustomParam:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p0}, Lcom/ss/android/common/applog/NetUtil;->copyMap(Ljava/util/Map;Ljava/util/Map;)V

    sget-object p1, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    if-ne p2, p1, :cond_13

    sget-object p1, Lcom/ss/android/common/applog/NetUtil;->sL0OnlyParams:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p0}, Lcom/ss/android/common/applog/NetUtil;->copyMap(Ljava/util/Map;Ljava/util/Map;)V

    :cond_13
    :try_start_2
    sget-object p1, Lcom/ss/android/common/applog/NetUtil;->sExtraparams:Lcom/ss/android/common/applog/NetUtil$IExtraParams;

    if-eqz p1, :cond_17

    sget-object p1, Lcom/ss/android/common/applog/NetUtil;->sExtraparams:Lcom/ss/android/common/applog/NetUtil$IExtraParams;

    invoke-interface {p1, p2}, Lcom/ss/android/common/applog/NetUtil$IExtraParams;->getExtrparams(Lcom/bytedance/bdinstall/a;)Ljava/util/HashMap;

    move-result-object p1

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez v2, :cond_15

    goto :goto_2

    :cond_15
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_14

    invoke-static {v2}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_14

    invoke-interface {p0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    goto :goto_2

    :cond_16
    invoke-interface {p0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_17
    invoke-static {v0}, Lcom/ss/android/deviceregister/utils/a;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_18

    const-string v2, "cdid"

    invoke-interface {p0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    sget-object p1, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    if-ne p2, p1, :cond_19

    invoke-static {v0, v1, p0, v3}, Lcom/ss/android/deviceregister/base/b;->appendCommonParam(Landroid/content/Context;Lcom/ss/android/common/a;Ljava/util/Map;Z)V

    :cond_19
    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isNewUserMode(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-static {v0}, Lcom/ss/android/deviceregister/newusermode/b;->getInstance(Landroid/content/Context;)Lcom/ss/android/deviceregister/newusermode/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/ss/android/deviceregister/newusermode/b;->mapCustomParams(Ljava/util/Map;)V

    :cond_1a
    sget-object p1, Lcom/ss/android/common/applog/NetUtil;->sFilter:Lcom/bytedance/bdinstall/intf/b;

    if-eqz p1, :cond_1b

    invoke-interface {p1, p0}, Lcom/bytedance/bdinstall/intf/b;->filterCommonParams(Ljava/util/Map;)V

    :cond_1b
    :goto_3
    return-void
.end method

.method public static sendEncryptLog(Ljava/lang/String;[BLandroid/content/Context;Z[Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZZ)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Landroid/content/Context;",
            "Z[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ)",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    if-eqz p1, :cond_9

    array-length v0, p1

    if-gtz v0, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-static {p2, p1, p5}, Lcom/ss/android/common/applog/NetUtil;->compressAndEncryptData(Landroid/content/Context;[BLjava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_8

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&tt_data=a"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p3, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&config_retry=b"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    const-string p3, "Content-Type"

    const-string p5, "application/octet-stream;tt-data=a"

    invoke-virtual {p2, p3, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p6, :cond_3

    invoke-virtual {p2, p6}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_3
    if-nez p8, :cond_4

    :try_start_0
    invoke-static {}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->getInstance()Lcom/ss/android/ugc/quota/BDNetworkTagManager;

    move-result-object p3

    new-instance p5, Lcom/ss/android/common/applog/NetUtil$2;

    invoke-direct {p5, p7}, Lcom/ss/android/common/applog/NetUtil$2;-><init>(Z)V

    invoke-virtual {p3, p5}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->buildBDNetworkTag(Lcom/ss/android/ugc/quota/c;)Landroid/util/Pair;

    move-result-object p3

    if-eqz p3, :cond_4

    iget-object p5, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {p2, p5, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p3

    invoke-virtual {p3}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_0
    invoke-static {p4}, Lcom/ss/android/deviceregister/core/cache/internal/c;->isValidKeyIv([Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object p3

    invoke-virtual {p3, p0, p1, p2, v1}, Lcom/bytedance/common/utility/k;->postDataStream(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)[B

    move-result-object p0

    if-eqz p0, :cond_6

    const/4 p1, 0x0

    aget-object p1, p4, p1

    const/4 p2, 0x1

    aget-object p2, p4, p2

    invoke-static {p0, p1, p2}, Lcom/ss/android/deviceregister/core/cache/internal/c;->decryptAesCbc([BLjava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_5

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    return-object p1

    :cond_5
    new-instance p0, Ljava/lang/String;

    invoke-static {p1}, Lcom/ss/android/deviceregister/core/cache/internal/c;->gzipUncompress([B)[B

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/String;-><init>([B)V

    return-object p0

    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "get encrypted resp failed"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object p3

    invoke-virtual {p3, p0, p1, p2, v1}, Lcom/bytedance/common/utility/k;->post(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "encrypt failed"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    :goto_1
    sget-object p0, Lcom/bytedance/applog/monitor/c$c;->f_to_bytes_null:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p5, p0}, Lcom/ss/android/common/applog/AppLogMonitor;->recordPack(Ljava/lang/String;Lcom/bytedance/applog/monitor/c$c;)V

    return-object v1
.end method

.method public static sendRawLog(Ljava/lang/String;[BZLjava/lang/String;ZLjava/util/Map;ZZ)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[BZ",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;ZZ)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p2, :cond_0

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/common/utility/k;->compressWithgzip([B)[B

    move-result-object p1

    const-string p2, "Content-Encoding"

    const-string v1, "gzip"

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance p1, Lcom/bytedance/common/utility/d;

    const/4 p2, 0x0

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/bytedance/common/utility/d;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_0
    :goto_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "Content-Type"

    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz p5, :cond_2

    invoke-interface {v0, p5}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_2
    if-nez p7, :cond_3

    :try_start_1
    invoke-static {}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->getInstance()Lcom/ss/android/ugc/quota/BDNetworkTagManager;

    move-result-object p2

    new-instance p3, Lcom/ss/android/common/applog/NetUtil$3;

    invoke-direct {p3, p6}, Lcom/ss/android/common/applog/NetUtil$3;-><init>(Z)V

    invoke-virtual {p2, p3}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->buildBDNetworkTag(Lcom/ss/android/ugc/quota/c;)Landroid/util/Pair;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    new-instance p2, Lcom/bytedance/common/utility/k$a;

    invoke-direct {p2}, Lcom/bytedance/common/utility/k$a;-><init>()V

    iput-boolean p4, p2, Lcom/bytedance/common/utility/k$a;->addCommonParams:Z

    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object p3

    invoke-virtual {p3, p0, p1, v0, p2}, Lcom/bytedance/common/utility/k;->post(Ljava/lang/String;[BLjava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setAliYunHanlder(Lcom/ss/android/common/applog/IAliYunHandler;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/NetUtil;->sAliYunHandler:Lcom/ss/android/common/applog/IAliYunHandler;

    return-void
.end method

.method public static setAppContext(Lcom/ss/android/common/a;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/NetUtil;->sAppContext:Lcom/ss/android/common/a;

    return-void
.end method

.method public static setAppParam(Lcom/ss/android/common/applog/NetUtil$IAppParam;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/NetUtil;->sAppParam:Lcom/ss/android/common/applog/NetUtil$IAppParam;

    return-void
.end method

.method public static setEncryptSPName(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p0, Lcom/ss/android/common/applog/NetUtil;->APP_LOG_ENCRYPT_COUNT:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static setExtraparams(Lcom/ss/android/common/applog/NetUtil$IExtraParams;)V
    .locals 1

    sget-object v0, Lcom/ss/android/common/applog/NetUtil;->sExtraparams:Lcom/ss/android/common/applog/NetUtil$IExtraParams;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/ss/android/common/applog/NetUtil;->sExtraparams:Lcom/ss/android/common/applog/NetUtil$IExtraParams;

    :cond_0
    return-void
.end method

.method public static setParamsFilter(Lcom/bytedance/bdinstall/intf/b;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/NetUtil;->sFilter:Lcom/bytedance/bdinstall/intf/b;

    return-void
.end method
