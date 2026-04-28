.class public Lcom/ss/android/common/active/a;
.super Ljava/lang/Object;
.source "ActiveUser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/common/active/a$b;,
        Lcom/ss/android/common/active/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "message"

.field private static final b:Ljava/lang/String; = "success"

.field private static c:Z

.field private static volatile d:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/ss/android/common/active/a;->d:J

    return-wide p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object p0
.end method

.method private static a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    if-eqz p0, :cond_3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_1

    const-string v0, "?"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_2

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_2
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/common/active/a;->c:Z

    return v0
.end method

.method static synthetic a(Landroid/content/Context;[Ljava/lang/String;ZZ)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/ss/android/common/active/a;->b(Landroid/content/Context;[Ljava/lang/String;ZZ)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/ss/android/common/active/a;->c:Z

    return p0
.end method

.method static synthetic b()J
    .locals 2

    sget-wide v0, Lcom/ss/android/common/active/a;->d:J

    return-wide v0
.end method

.method private static b(Landroid/content/Context;[Ljava/lang/String;ZZ)Z
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->isTouristMode()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, 0x1

    if-nez p2, :cond_4

    if-nez v1, :cond_4

    :try_start_1
    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getGaidTimeOut()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long p2, v4, v6

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    invoke-static {p0, v4, v5}, Lcom/ss/android/deviceregister/utils/c;->getGaid(Landroid/content/Context;J)Landroid/util/Pair;

    move-result-object p2

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcom/ss/android/deviceregister/i;->getGaid(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p2

    :goto_1
    if-eqz p2, :cond_4

    iget-object v1, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_2

    iget-object v1, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    const-string v4, "gaid_limited"

    if-eqz v1, :cond_3

    const-string v1, "1"

    goto :goto_3

    :cond_3
    const-string v1, "0"

    :goto_3
    invoke-static {v2, v4, v1, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "google_aid"

    iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-static {v2, v1, p2, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_4
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/TimeZone;->getRawOffset()I

    move-result p2

    int-to-float p2, p2

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float p2, p2, v1

    const v1, 0x4a5bba00    # 3600000.0f

    div-float/2addr p2, v1

    const/high16 v1, -0x3ec00000    # -12.0f

    cmpg-float v4, p2, v1

    if-gez v4, :cond_5

    const/high16 p2, -0x3ec00000    # -12.0f

    :cond_5
    const/high16 v1, 0x41400000    # 12.0f

    cmpl-float v4, p2, v1

    if-lez v4, :cond_6

    const/high16 p2, 0x41400000    # 12.0f

    :cond_6
    const-string/jumbo v1, "timezone"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v1, p2, v0}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getAppTraitCallback()Lcom/bytedance/bdinstall/intf/a;

    move-result-object p2

    if-eqz p2, :cond_7

    const-string v1, "app_trait"

    invoke-interface {p2, p0}, Lcom/bytedance/bdinstall/intf/a;->get(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v1, p2, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_7
    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->getFakePackage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "package"

    invoke-static {v2, v1, p2, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p2, "real_package_name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, p2, v1, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_8
    const-string p2, "phone"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/TelephonyManager;

    const-string v1, "carrier"

    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v1, v4, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "mcc_mnc"

    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v1, v4, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string/jumbo v1, "sim_region"

    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, v1, p2, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string p2, "custom_bt"

    invoke-static {}, Lcom/ss/android/common/active/a;->c()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, p2, v1, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lcom/ss/android/deviceregister/base/e;->reportPhoneDetailInfo()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-static {p0, v2}, Lcom/ss/android/deviceregister/base/b;->appendActiveUserParam(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    :cond_9
    const-string p0, "app_version_minor"

    invoke-static {}, Lcom/ss/android/common/applog/AppLog;->getAppVersionMinor()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p0, p2, v3}, Lcom/ss/android/common/active/a;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception p0

    :try_start_2
    const-string p2, "prepare app_alert param exception: "

    invoke-static {p2, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object p2, Lcom/bytedance/bdinstall/a;->L0:Lcom/bytedance/bdinstall/a;

    invoke-static {p0, v3, p2}, Lcom/ss/android/common/applog/NetUtil;->putCommonParamsWithLevel(Ljava/util/Map;ZLcom/bytedance/bdinstall/a;)V

    array-length p2, p1

    const/4 v1, 0x0

    :goto_5
    if-ge v1, p2, :cond_c

    aget-object v4, p1, v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5, p0}, Lcom/ss/android/common/applog/NetUtil;->activePutCommonParams(Ljava/lang/StringBuilder;Ljava/util/Map;)V

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "req_id"

    invoke-static {}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->getRequestId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/ss/android/common/active/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "request : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/ss/android/common/util/b;->i(Ljava/lang/String;)V

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    invoke-static {}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->getInstance()Lcom/ss/android/ugc/quota/BDNetworkTagManager;

    move-result-object v6

    new-instance v7, Lcom/ss/android/common/active/a$1;

    invoke-direct {v7, p3}, Lcom/ss/android/common/active/a$1;-><init>(Z)V

    invoke-virtual {v6, v7}, Lcom/ss/android/ugc/quota/BDNetworkTagManager;->buildBDNetworkTag(Lcom/ss/android/ugc/quota/c;)Landroid/util/Pair;

    move-result-object v6

    if-eqz v6, :cond_a

    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v6

    :try_start_4
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :cond_a
    :goto_6
    :try_start_5
    invoke-static {}, Lcom/bytedance/common/utility/k;->getDefault()Lcom/bytedance/common/utility/k;

    move-result-object v6

    invoke-static {v4}, Lcom/ss/android/common/applog/NetUtil;->encryptUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    invoke-virtual {v6, v4, v5, v7}, Lcom/bytedance/common/utility/k;->get(Ljava/lang/String;Ljava/util/Map;Lcom/bytedance/common/utility/k$a;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NetworkClient.getDefault().get response:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_b

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v4, "success"

    const-string v6, "message"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v4, :cond_b

    return v3

    :catchall_1
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5

    :cond_c
    :try_start_6
    sget-object p0, Lcom/bytedance/applog/monitor/c$a;->active:Lcom/bytedance/applog/monitor/c$a;

    sget-object p1, Lcom/bytedance/applog/monitor/c$c;->f_resp_error:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_7

    :catch_1
    move-exception p0

    sget-object p1, Lcom/bytedance/applog/monitor/c$a;->active:Lcom/bytedance/applog/monitor/c$a;

    sget-object p2, Lcom/bytedance/applog/monitor/c$c;->f_exception:Lcom/bytedance/applog/monitor/c$c;

    invoke-static {p1, p2}, Lcom/ss/android/common/applog/AppLogMonitor;->record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V

    const-string p1, "NetworkClient.getDefault().get exception:"

    invoke-static {p1, p0}, Lcom/ss/android/common/util/b;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_7
    return v0
.end method

.method private static c()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public static requestActive(Landroid/content/Context;[Ljava/lang/String;ZZ)V
    .locals 6

    if-eqz p3, :cond_0

    sget-boolean p3, Lcom/ss/android/common/active/a;->c:Z

    if-eqz p3, :cond_0

    return-void

    :cond_0
    new-instance p3, Lcom/ss/android/common/active/a$a;

    sget-boolean v0, Lcom/ss/android/common/active/a;->c:Z

    xor-int/lit8 v4, v0, 0x1

    new-instance v5, Lcom/ss/android/common/active/a$2;

    invoke-direct {v5}, Lcom/ss/android/common/active/a$2;-><init>()V

    move-object v0, p3

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/ss/android/common/active/a$a;-><init>(Landroid/content/Context;[Ljava/lang/String;ZZLcom/ss/android/common/active/a$b;)V

    invoke-virtual {p3}, Lcom/ss/android/common/active/a$a;->start()V

    return-void
.end method
