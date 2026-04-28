.class public Lcom/ss/bytertc/base/utils/NetworkUtils;
.super Ljava/lang/Object;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;,
        Lcom/ss/bytertc/base/utils/NetworkUtils$CompressType;,
        Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;
    }
.end annotation


# static fields
.field private static final DEBUG_MOBILE:Z = false

.field private static final DEFAULT_CONTENT_CHARSET:Ljava/lang/String; = "ISO-8859-1"

.field private static final NAME_VALUE_SEPARATOR:Ljava/lang/String; = "="

.field private static final PARAMETER_SEPARATOR:Ljava/lang/String; = "&"

.field private static debugInfo:Ljava/lang/String; = ""

.field private static sNetworkTypeInterceptor:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;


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

.method private static encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string p1, "ISO-8859-1"

    :goto_0
    invoke-static {p0, p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static format(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/ss/bytertc/base/utils/NetworkUtils;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-static {v1, p1}, Lcom/ss/bytertc/base/utils/NetworkUtils;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_0
    const-string v1, ""

    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1

    const-string v3, "&"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDebugInfo()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils;->debugInfo:Ljava/lang/String;

    return-object v0
.end method

.method private static getNetWorkTypeThroughBPEA(Landroid/content/Context;)I
    .locals 11

    const-string v0, "BPEA Test"

    const-string v1, "BPEA get networkType: "

    const-string v2, "phone"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    const/4 v2, -0x1

    :try_start_0
    const-string v3, "com.bytedance.bpea.entry.api.device.info.TelephonyManagerEntry"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "com.bytedance.bpea.basics.Cert"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "com.bytedance.bpea.cert.token.TokenCert"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    if-eqz v5, :cond_0

    const-string v6, "getNetworkType"

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/telephony/TelephonyManager;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    const/4 v9, 0x1

    aput-object v4, v8, v9

    invoke-virtual {v3, v6, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string/jumbo v4, "with"

    new-array v6, v9, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v6, v10

    invoke-virtual {v5, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    new-array v5, v7, [Ljava/lang/Object;

    aput-object p0, v5, v10

    new-array v6, v9, [Ljava/lang/Object;

    const-string v7, "bpea-rtc_generic_device_info"

    aput-object v7, v6, v10

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v5, v9

    invoke-virtual {v3, v7, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :cond_0
    const/4 v3, -0x1

    goto :goto_0

    :catch_0
    const/4 v3, -0x1

    :catch_1
    const-string v1, "BPEA not exist"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    if-ne v3, v2, :cond_1

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "system get networkType: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v3
.end method

.method public static getNetworkAccessType(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getNetworkType(Landroid/content/Context;)Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object p0

    invoke-static {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getNetworkAccessType(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNetworkAccessType(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/base/utils/NetworkUtils$1;->$SwitchMap$com$ss$bytertc$base$utils$NetworkUtils$NetworkType:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const-string p0, "mobile"

    goto :goto_0

    :pswitch_1
    const-string p0, "5g"

    goto :goto_0

    :pswitch_2
    const-string p0, "4g"

    goto :goto_0

    :pswitch_3
    const-string p0, "3g"

    goto :goto_0

    :pswitch_4
    const-string p0, "2g"

    goto :goto_0

    :pswitch_5
    const-string/jumbo p0, "wifi"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v0, p0

    :catch_0
    :goto_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getNetworkType(Landroid/content/Context;)Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;
    .locals 3

    const-string v0, "NetworkInfo type:"

    sget-object v1, Lcom/ss/bytertc/base/utils/NetworkUtils;->sNetworkTypeInterceptor:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;->getNetworkType()Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object v1

    sget-object v2, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-eq v1, v2, :cond_0

    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils;->sNetworkTypeInterceptor:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;

    invoke-interface {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;->getNetworkType()Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object p0

    return-object p0

    :cond_0
    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils;->debugInfo:Ljava/lang/String;

    const/4 v0, 0x1

    if-ne v0, v1, :cond_2

    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->WIFI:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    :cond_2
    if-nez v1, :cond_3

    invoke-static {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getNetWorkTypeThroughBPEA(Landroid/content/Context;)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/ss/bytertc/base/utils/NetworkUtils;->debugInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " TelephonyManager type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils;->debugInfo:Ljava/lang/String;

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->UNKNOWN:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    goto :goto_0

    :pswitch_1
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_5G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_4G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    :pswitch_3
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_3G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    :pswitch_4
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_2G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    :pswitch_5
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->UNKNOWN:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    :goto_0
    return-object p0

    :cond_3
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    :cond_4
    :goto_1
    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils;->debugInfo:Ljava/lang/String;

    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->UNKNOWN:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static is2G(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils;->getNetworkType(Landroid/content/Context;)Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object p0

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->MOBILE_2G:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isIpv4(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "^(\\d{1,2}|1\\d\\d|2[0-4]\\d|25[0-5]).(\\d{1,2}|1\\d\\d|2[0-4]\\d|25[0-5]).(\\d{1,2}|1\\d\\d|2[0-4]\\d|25[0-5]).(\\d{1,2}|1\\d\\d|2[0-4]\\d|25[0-5])$"

    invoke-static {v0, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static isIpv6(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "^\\s*((([0-9A-Fa-f]{1,4}:){7}([0-9A-Fa-f]{1,4}|:))|(([0-9A-Fa-f]{1,4}:){6}(:[0-9A-Fa-f]{1,4}|((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3})|:))|(([0-9A-Fa-f]{1,4}:){5}(((:[0-9A-Fa-f]{1,4}){1,2})|:((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3})|:))|(([0-9A-Fa-f]{1,4}:){4}(((:[0-9A-Fa-f]{1,4}){1,3})|((:[0-9A-Fa-f]{1,4})?:((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3}))|:))|(([0-9A-Fa-f]{1,4}:){3}(((:[0-9A-Fa-f]{1,4}){1,4})|((:[0-9A-Fa-f]{1,4}){0,2}:((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3}))|:))|(([0-9A-Fa-f]{1,4}:){2}(((:[0-9A-Fa-f]{1,4}){1,5})|((:[0-9A-Fa-f]{1,4}){0,3}:((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3}))|:))|(([0-9A-Fa-f]{1,4}:){1}(((:[0-9A-Fa-f]{1,4}){1,6})|((:[0-9A-Fa-f]{1,4}){0,4}:((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3}))|:))|(:(((:[0-9A-Fa-f]{1,4}){1,7})|((:[0-9A-Fa-f]{1,4}){0,5}:((25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)(\\.(25[0-5]|2[0-4]\\d|1\\d\\d|[1-9]?\\d)){3}))|:)))(%.+)?\\s*$"

    invoke-static {v0, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static isNetworkAvailable(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method public static isWifi(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/ss/bytertc/base/utils/NetworkUtils;->sNetworkTypeInterceptor:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;->getNetworkType()Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object v1

    sget-object v3, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->NONE:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-eq v1, v3, :cond_2

    sget-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils;->sNetworkTypeInterceptor:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;

    invoke-interface {p0}, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;->getNetworkType()Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    move-result-object p0

    sget-object v1, Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;->WIFI:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkType;

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :cond_2
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->getType()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v2, p0, :cond_3

    const/4 v0, 0x1

    :catch_0
    :cond_3
    :goto_0
    return v0
.end method

.method public static registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 2

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method public static setNetworkTypeInterceptor(Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;)V
    .locals 0

    sput-object p0, Lcom/ss/bytertc/base/utils/NetworkUtils;->sNetworkTypeInterceptor:Lcom/ss/bytertc/base/utils/NetworkUtils$NetworkTypeInterceptor;

    return-void
.end method

.method public static unregisterReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method
