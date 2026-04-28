.class public final Lcom/bytedance/common/utility/l;
.super Ljava/lang/Object;
.source "NetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/common/utility/l$b;,
        Lcom/bytedance/common/utility/l$a;,
        Lcom/bytedance/common/utility/l$c;
    }
.end annotation


# static fields
.field static final a:Z = false

.field private static b:Lcom/bytedance/common/utility/l$c; = null

.field private static c:Lcom/bytedance/common/utility/l$b; = null

.field private static d:Z = false

.field private static final e:J = 0x7d0L

.field private static f:J = 0x0L

.field private static final g:I = 0x3

.field private static final h:I = 0x960

.field private static final i:I = 0x9c4

.field private static final j:I = 0x1324

.field private static final k:I = 0x170c

.field private static final l:Ljava/lang/String; = "&"

.field private static final m:Ljava/lang/String; = "="

.field private static final n:Ljava/lang/String; = "ISO-8859-1"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Lcom/bytedance/common/utility/l$b;->UNKNOWN:Lcom/bytedance/common/utility/l$b;

    sput-object v0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/common/utility/l;->d:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/bytedance/common/utility/l;->f:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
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

.method private static a(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/bytedance/common/utility/l;->b:Lcom/bytedance/common/utility/l$c;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/common/utility/l$c;->getNetworkType()Lcom/bytedance/common/utility/l$b;

    move-result-object v0

    sget-object v1, Lcom/bytedance/common/utility/l$b;->NONE:Lcom/bytedance/common/utility/l$b;

    if-eq v0, v1, :cond_0

    sget-object p0, Lcom/bytedance/common/utility/l;->b:Lcom/bytedance/common/utility/l$c;

    invoke-interface {p0}, Lcom/bytedance/common/utility/l$c;->getNetworkType()Lcom/bytedance/common/utility/l$b;

    move-result-object p0

    sput-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/common/utility/l;->c(Landroid/content/Context;)V

    sget-object v0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    sget-object v1, Lcom/bytedance/common/utility/l$b;->UNKNOWN:Lcom/bytedance/common/utility/l$b;

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object p0

    sput-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    :cond_1
    return-void
.end method

.method static a(Lcom/bytedance/common/utility/l$b;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    return-void
.end method

.method private static b(Landroid/content/Context;)V
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/bytedance/common/utility/l;->f:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object p0

    sput-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/common/utility/l;->f:J

    :cond_0
    return-void
.end method

.method private static c(Landroid/content/Context;)V
    .locals 2

    sget-boolean v0, Lcom/bytedance/common/utility/l;->d:Z

    if-nez v0, :cond_0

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

    new-instance v1, Lcom/bytedance/common/utility/NetworkConnectChangeReceiver;

    invoke-direct {v1}, Lcom/bytedance/common/utility/NetworkConnectChangeReceiver;-><init>()V

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/common/utility/l;->d:Z

    :cond_0
    return-void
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

    invoke-static {v2, p1}, Lcom/bytedance/common/utility/l;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-static {v1, p1}, Lcom/bytedance/common/utility/l;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

.method public static getNetworkAccessType(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->getNetworkAccessType(Lcom/bytedance/common/utility/l$b;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNetworkAccessType(Lcom/bytedance/common/utility/l$b;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/common/utility/l$b;->WIFI:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_0

    const-string/jumbo p0, "wifi"

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/common/utility/l$b;->WIFI_24GHZ:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_1

    const-string/jumbo p0, "wifi24ghz"

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/bytedance/common/utility/l$b;->WIFI_5GHZ:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_2

    const-string/jumbo p0, "wifi5ghz"

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_2G:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_3

    const-string p0, "2g"

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_3G:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_4

    const-string p0, "3g"

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_3G_H:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_5

    const-string p0, "3gh"

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_3G_HP:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_6

    const-string p0, "3ghp"

    goto :goto_0

    :cond_6
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_4G:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_7

    const-string p0, "4g"

    goto :goto_0

    :cond_7
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_5G:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_8

    const-string p0, "5g"

    goto :goto_0

    :cond_8
    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    if-ne p0, v0, :cond_9

    const-string p0, "mobile"

    goto :goto_0

    :cond_9
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;
    .locals 2

    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_1

    sget-object p0, Lcom/bytedance/common/utility/l$b;->WIFI:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_1
    if-nez v0, :cond_4

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3

    const/16 v0, 0x14

    if-eq p0, v0, :cond_2

    const/4 v0, 0x5

    if-eq p0, v0, :cond_3

    const/4 v0, 0x6

    if-eq p0, v0, :cond_3

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :pswitch_0
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE_4G:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_2
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE_5G:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_3
    :pswitch_1
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE_3G:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_4
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    return-object p0

    :cond_5
    :goto_0
    sget-object p0, Lcom/bytedance/common/utility/l$b;->NONE:Lcom/bytedance/common/utility/l$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    sget-object p0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static getNetworkTypeDetail(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "unknown"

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

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v2, v1, :cond_2

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->isWifi5GHz(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string/jumbo p0, "wifi5g"

    goto :goto_0

    :cond_1
    const-string/jumbo p0, "wifi"

    :goto_0
    return-object p0

    :cond_2
    if-nez v1, :cond_3

    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result p0

    goto :goto_1

    :pswitch_1
    const-string p0, "nr"

    return-object p0

    :pswitch_2
    const-string p0, "lte_ca"

    return-object p0

    :pswitch_3
    const-string p0, "td_scdma"

    return-object p0

    :pswitch_4
    const-string p0, "gsm"

    return-object p0

    :pswitch_5
    const-string p0, "hspap"

    return-object p0

    :pswitch_6
    const-string p0, "ehrpd"

    return-object p0

    :pswitch_7
    const-string p0, "lte"

    return-object p0

    :pswitch_8
    const-string p0, "evdo_b"

    return-object p0

    :pswitch_9
    const-string p0, "iden"

    return-object p0

    :pswitch_a
    const-string p0, "hspa"

    return-object p0

    :pswitch_b
    const-string p0, "hsupa"

    return-object p0

    :pswitch_c
    const-string p0, "hsdpa"

    return-object p0

    :pswitch_d
    const-string p0, "1xrtt"

    return-object p0

    :pswitch_e
    const-string p0, "evdo_a"

    return-object p0

    :pswitch_f
    const-string p0, "evdo_0"

    return-object p0

    :pswitch_10
    const-string p0, "cdma"

    return-object p0

    :pswitch_11
    const-string p0, "umts"

    return-object p0

    :pswitch_12
    const-string p0, "edge"

    return-object p0

    :pswitch_13
    const-string p0, "gprs"

    return-object p0

    :goto_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0

    :cond_4
    :goto_2
    const-string p0, "none"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static getNetworkTypeFast(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;
    .locals 0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->a(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->b(Landroid/content/Context;)V

    sget-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    return-object p0
.end method

.method public static is24GHz(I)Z
    .locals 1

    const/16 v0, 0x960

    if-le p0, v0, :cond_0

    const/16 v0, 0x9c4

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static is2G(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object p0

    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE_2G:Lcom/bytedance/common/utility/l$b;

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

.method public static is2GFast(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->a(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->b(Landroid/content/Context;)V

    sget-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    invoke-virtual {p0}, Lcom/bytedance/common/utility/l$b;->is2G()Z

    move-result p0

    return p0
.end method

.method public static is5GHz(I)Z
    .locals 1

    const/16 v0, 0x1324

    if-le p0, v0, :cond_0

    const/16 v0, 0x170c

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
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

.method public static isNetworkAvailableFast(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->a(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->b(Landroid/content/Context;)V

    sget-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    invoke-virtual {p0}, Lcom/bytedance/common/utility/l$b;->isAvailable()Z

    move-result p0

    return p0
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
    sget-object v1, Lcom/bytedance/common/utility/l;->b:Lcom/bytedance/common/utility/l$c;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/bytedance/common/utility/l$c;->getNetworkType()Lcom/bytedance/common/utility/l$b;

    move-result-object v1

    sget-object v3, Lcom/bytedance/common/utility/l$b;->NONE:Lcom/bytedance/common/utility/l$b;

    if-eq v1, v3, :cond_2

    sget-object p0, Lcom/bytedance/common/utility/l;->b:Lcom/bytedance/common/utility/l$c;

    invoke-interface {p0}, Lcom/bytedance/common/utility/l$c;->getNetworkType()Lcom/bytedance/common/utility/l$b;

    move-result-object p0

    sget-object v1, Lcom/bytedance/common/utility/l$b;->WIFI:Lcom/bytedance/common/utility/l$b;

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

.method public static isWifi5GHz(Landroid/content/Context;)Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo v0, "wifi"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->is5GHz(I)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isWifiFast(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->a(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/bytedance/common/utility/l;->b(Landroid/content/Context;)V

    sget-object p0, Lcom/bytedance/common/utility/l;->c:Lcom/bytedance/common/utility/l$b;

    invoke-virtual {p0}, Lcom/bytedance/common/utility/l$b;->isWifi()Z

    move-result p0

    return p0
.end method

.method public static setNetworkTypeInterceptor(Lcom/bytedance/common/utility/l$c;)V
    .locals 0

    sput-object p0, Lcom/bytedance/common/utility/l;->b:Lcom/bytedance/common/utility/l$c;

    return-void
.end method
