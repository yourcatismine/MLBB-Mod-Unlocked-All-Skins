.class public Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;
.super Ljava/lang/Object;
.source "SDKMonitor.java"

# interfaces
.implements Lcom/bytedance/framwork/core/sdklib/config/b;
.implements Lcom/bytedance/framwork/core/sdklib/net/c;
.implements Lcom/bytedance/framwork/core/sdklib/thread/b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;,
        Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;,
        Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$b;
    }
.end annotation


# static fields
.field private static final J:I = 0x1

.field private static final a:I = 0x190


# instance fields
.field private volatile A:Z

.field private volatile B:Z

.field private volatile C:Z

.field private volatile D:Z

.field private volatile E:J

.field private F:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private G:Lcom/bytedance/framwork/core/sdkmonitor/b;

.field private H:Ljava/lang/String;

.field private I:Z

.field private b:Landroid/content/Context;

.field private c:Lorg/json/JSONObject;

.field private d:Lcom/bytedance/framwork/core/sdklib/e;

.field private e:Lcom/bytedance/framwork/core/sdklib/b;

.field private volatile f:J

.field private volatile g:J

.field private volatile h:I

.field private volatile i:I

.field private volatile j:I

.field private volatile k:I

.field private volatile l:Lorg/json/JSONObject;

.field private volatile m:Lorg/json/JSONObject;

.field private volatile n:Lcom/bytedance/services/apm/api/IHttpService;

.field private volatile o:I

.field private volatile p:I

.field private volatile q:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private volatile s:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private volatile u:I

.field private volatile v:J

.field private w:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

.field private x:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile z:Z


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f:J

    const/4 v0, 0x1

    iput v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->u:I

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->y:Ljava/util/List;

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->B:Z

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->F:Ljava/util/List;

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    new-instance p1, Lcom/bytedance/framwork/core/sdkmonitor/b;

    invoke-direct {p1}, Lcom/bytedance/framwork/core/sdkmonitor/b;-><init>()V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string p1, "UTF-8"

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

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const/16 p1, 0x190

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "sdk_version"

    invoke-direct {p0, v0, v1, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_3

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v2, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private a(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v0

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_0

    const-string v0, "&"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const-string v0, "UTF-8"

    invoke-static {p2, v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x3d

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p3, v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p1
.end method

.method private a(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "log_type"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "duration"

    invoke-virtual {v0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "uri"

    invoke-static {p6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-wide/16 p1, 0x0

    cmp-long p3, p4, p1

    if-lez p3, :cond_2

    const-string p1, "timestamp"

    invoke-virtual {v0, p1, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_2
    const-string p1, "status"

    invoke-virtual {v0, p1, p9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "ip"

    invoke-virtual {v0, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    invoke-static {p8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p2, "trace_code"

    if-nez p1, :cond_4

    :try_start_1
    invoke-virtual {v0, p2, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_4
    const-string p1, ""

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    const-string p1, "network_type"

    iget-object p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/bytedance/framwork/core/sdkmonitor/j;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdkmonitor/j$c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/framwork/core/sdkmonitor/j$c;->getValue()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method

.method private a(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const-string v3, "app_version"

    const-string v4, "channel"

    const-string v5, "device_id"

    const-string v6, "1"

    const-string/jumbo v7, "version_code"

    const-string/jumbo v8, "version_name"

    const-string v9, "2.0.35"

    const-string v10, "sdkmonitor_version"

    const-string v11, "android"

    const-string v12, "device_platform"

    const-string v13, "aid"

    const-string v14, "package_name"

    if-eqz p1, :cond_7

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v15, 0x1

    iput-boolean v15, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->C:Z

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v15

    iput-object v15, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    iput-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    :try_start_0
    iget-object v15, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-virtual {v1, v13, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v15, "os"

    move-object/from16 v16, v3

    const-string v3, "Android"

    invoke-virtual {v1, v15, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v1, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v3, "os_version"

    sget-object v15, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v3, "os_api"

    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v3, "device_model"

    sget-object v15, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v3, "device_brand"

    sget-object v15, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v3, "device_manufacturer"

    sget-object v15, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v1, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    const-string v3, "monitor_from"

    const-string v15, "sdk"

    invoke-virtual {v1, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v14, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v15, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-virtual {v15}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v1, v15, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v15, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    iget-object v3, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v15, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    iget-object v3, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-nez v1, :cond_3

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v3, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x0

    invoke-virtual {v1, v3, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    :cond_3
    iget-object v3, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    iget v1, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v3, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4
    iput-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->w:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

    if-nez v2, :cond_5

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$9;

    invoke-direct {v1, v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$9;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    iput-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->w:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

    :cond_5
    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->w:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

    invoke-interface {v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    if-nez v1, :cond_6

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    :cond_6
    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    const-string v2, "oversea"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->I:Z

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-interface {v1, v13, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    invoke-interface {v1, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    move-object/from16 v3, v16

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    invoke-interface {v1, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    const-string v2, "minor_version"

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/bytedance/framwork/core/sdklib/config/c;->setCommonConfig(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklib/config/b;)V

    iget-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/bytedance/framwork/core/sdklib/net/d;->setISendLog(Ljava/lang/String;Lcom/bytedance/framwork/core/sdklib/net/c;)V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g()V

    new-instance v1, Lcom/bytedance/framwork/core/sdklib/e;

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    iget-object v3, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/bytedance/framwork/core/sdklib/e;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    invoke-virtual {v1}, Lcom/bytedance/framwork/core/sdklib/e;->init()V

    const-class v1, Lcom/bytedance/services/apm/api/IHttpService;

    invoke-static {v1}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/apm/api/IHttpService;

    iput-object v1, v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->n:Lcom/bytedance/services/apm/api/IHttpService;

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b(Lorg/json/JSONObject;)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 3

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    return p0
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    return p1
.end method

.method private a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {p2}, Lcom/bytedance/framwork/core/sdkmonitor/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    :cond_2
    :try_start_0
    new-instance p2, Ljava/net/URI;

    invoke-direct {p2, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3}, Lcom/bytedance/framwork/core/sdkmonitor/g;->isEmpty(Ljava/util/List;)Z

    move-result p2

    if-nez p2, :cond_4

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/regex/Pattern;

    invoke-virtual {p3, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/regex/Matcher;->matches()Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_3

    return v2

    :catchall_0
    :cond_4
    return v1
.end method

.method static synthetic b(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdkmonitor/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    return-object p0
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "ret"

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_0

    :try_start_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lorg/json/JSONObject;)V

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v4, "monitor_configure_refresh_time"

    invoke-interface {v1, v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "monitor_config_update"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "monitor_net_config"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-boolean p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez p1, :cond_0

    iput-boolean v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    invoke-virtual {p1, p0}, Lcom/bytedance/framwork/core/sdkmonitor/b;->handleCacheData(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private b(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->s:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->t:Ljava/util/List;

    invoke-direct {p0, p1, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method private c()Lcom/bytedance/services/apm/api/IHttpService;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->n:Lcom/bytedance/services/apm/api/IHttpService;

    if-nez v0, :cond_0

    const-class v0, Lcom/bytedance/services/apm/api/IHttpService;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/apm/api/IHttpService;

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->n:Lcom/bytedance/services/apm/api/IHttpService;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->n:Lcom/bytedance/services/apm/api/IHttpService;

    return-object v0
.end method

.method static synthetic c(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->x:Ljava/util/Map;

    return-object p0
.end method

.method private c(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->q:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->r:Ljava/util/List;

    invoke-direct {p0, p1, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method static synthetic d(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->y:Ljava/util/List;

    return-object p0
.end method

.method private d()V
    .locals 5

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "monitor_net_config"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "monitor_configure_refresh_time"

    const-wide/16 v3, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f:J

    const-string v2, "monitor_config_update"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v4

    invoke-virtual {v4, p0}, Lcom/bytedance/framwork/core/sdklib/thread/a;->addTimeTask(Lcom/bytedance/framwork/core/sdklib/thread/b;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    :try_start_0
    iput-boolean v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_1

    const-string v0, "report_host_new"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {p0, v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v0, "monitor_config"

    const-string v1, "config error"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    invoke-virtual {p0, v3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Z)V

    return-void
.end method

.method private e()Landroid/content/SharedPreferences;
    .locals 4

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/i;->getShortProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "monitor_config"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic e(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/services/apm/api/IHttpService;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object p0

    return-object p0
.end method

.method private f()Z
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iget-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic f(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->B:Z

    return p0
.end method

.method static synthetic g(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/e;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    return-object p0
.end method

.method private g()V
    .locals 1

    new-instance v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$11;

    invoke-direct {v0, p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$11;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklog/c;->init(Lcom/bytedance/framwork/core/sdklog/c$b;)V

    return-void
.end method

.method static synthetic h(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    return-object p0
.end method

.method private h()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->w:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;->getSessionId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method a(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 13

    move-object v10, p0

    move-object/from16 v11, p5

    const-string v12, "api_all"

    invoke-direct {p0, v11}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v10, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/j;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "api_all"

    move-object v0, p0

    move-wide v2, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v1, p9

    invoke-direct {p0, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    if-eqz v0, :cond_1

    invoke-direct {p0, v11}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    iget v1, v10, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->p:I

    if-eqz v1, :cond_3

    :cond_2
    :try_start_0
    const-string v1, "hit_rules"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v1, v10, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    invoke-virtual {v1, v12, v12, v0}, Lcom/bytedance/framwork/core/sdklib/e;->logSend(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_0
    return-void
.end method

.method a(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    .locals 12

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v11, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$14;

    move-object v1, v11

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-wide/from16 v9, p7

    invoke-direct/range {v1 .. v10}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$14;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V

    invoke-virtual {v0, v11}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method a(Ljava/lang/String;Lorg/json/JSONObject;J)V
    .locals 8

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v7, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$6;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$6;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Ljava/lang/String;Lorg/json/JSONObject;J)V

    invoke-virtual {v0, v7}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method a(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdkmonitor/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->y:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method declared-synchronized a(Lorg/json/JSONObject;)V
    .locals 8

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_GENERAL:Ljava/lang/String;

    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_GENERAL_API:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/f;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    sget-object v2, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_GENERAL_API_FETCH:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    sget-object v3, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_GENERAL_API_FETCH_INTERVAL:Ljava/lang/String;

    const-wide/16 v4, 0x4b0

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    :cond_1
    iget-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    const-wide/16 v4, 0x258

    cmp-long v6, v2, v4

    if-gez v6, :cond_2

    iput-wide v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    monitor-exit p0

    return-void

    :cond_3
    :try_start_1
    sget-object v2, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_GENERAL_API_REPORT:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_b

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v3, "hosts"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_7

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_7

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-boolean v7, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->I:Z

    if-eqz v7, :cond_5

    const-string v7, ".snssdk."

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, ".toutiao."

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    :cond_4
    invoke-interface {v2}, Ljava/util/List;->clear()V

    goto :goto_1

    :cond_5
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_6

    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-lez v7, :cond_6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catch_0
    :cond_7
    :goto_1
    :try_start_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    invoke-static {v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->convertReportUrl(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->F:Ljava/util/List;

    :cond_8
    const-string v2, "uploading_interval"

    const/16 v3, 0x78

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h:I

    iget v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h:I

    if-gez v2, :cond_9

    goto :goto_2

    :cond_9
    iget v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h:I

    :goto_2
    iput v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h:I

    const-string v2, "once_max_count"

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->i:I

    iget v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->i:I

    if-gez v2, :cond_a

    goto :goto_3

    :cond_a
    iget v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->i:I

    :goto_3
    iput v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->i:I

    const-string v2, "max_retry_count"

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->j:I

    const-string v2, "report_fail_base_interval"

    const/16 v3, 0xf

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->k:I

    const-string v2, "log_send_switch"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->u:I

    const-string v2, "more_channel_stop_interval"

    const-wide/16 v4, 0x708

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->v:J

    const-string v2, "enable_encrypt"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->B:Z

    const-string v2, "memory_store_cache_max_count"

    const-wide/16 v3, 0x7d0

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->E:J

    const-string v2, "log_remove_switch"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->z:Z

    :cond_b
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-gtz v0, :cond_c

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->F:Ljava/util/List;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :cond_c
    :try_start_4
    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_CUSTOM_EVENT:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_d

    const-string v2, "allow_service_name"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->l:Lorg/json/JSONObject;

    const-string v2, "allow_log_type"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->m:Lorg/json/JSONObject;

    :cond_d
    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_NETWORK_IMAGE_MODULES:Ljava/lang/String;

    sget-object v2, Lcom/bytedance/framwork/core/sdkmonitor/h;->SETTING_NETWORK:Ljava/lang/String;

    invoke-static {p1, v0, v2}, Lcom/bytedance/framwork/core/sdkmonitor/f;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_e

    const-string v0, "enable_api_error_upload"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->o:I

    const-string v0, "enable_api_all_upload"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->p:I

    const-string v0, "api_block_list"

    invoke-static {p1, v0}, Lcom/bytedance/framwork/core/sdkmonitor/g;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->q:Ljava/util/List;

    const-string v0, "api_block_list"

    invoke-static {p1, v0}, Lcom/bytedance/framwork/core/sdkmonitor/g;->parsePatterns(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->r:Ljava/util/List;

    const-string v0, "api_allow_list"

    invoke-static {p1, v0}, Lcom/bytedance/framwork/core/sdkmonitor/g;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->s:Ljava/util/List;

    const-string v0, "api_allow_list"

    invoke-static {p1, v0}, Lcom/bytedance/framwork/core/sdkmonitor/g;->parsePatterns(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->t:Ljava/util/List;

    :cond_e
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    if-nez p1, :cond_f

    new-instance p1, Lcom/bytedance/framwork/core/sdklib/b;

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->H:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/bytedance/framwork/core/sdklib/b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    invoke-virtual {p1}, Lcom/bytedance/framwork/core/sdklib/b;->init()V

    :cond_f
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    invoke-virtual {p1}, Lcom/bytedance/framwork/core/sdklib/b;->updateConfig()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method

.method a(Z)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    const-wide/16 v2, 0x258

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    :cond_0
    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdkmonitor/j;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-class p1, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    monitor-enter p1

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f:J

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object p1

    new-instance v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;

    invoke-direct {v0, p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    :cond_2
    :goto_0
    return-void
.end method

.method protected a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->C:Z

    return v0
.end method

.method b(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 11

    move-object v10, p0

    iget v0, v10, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->o:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    move-object/from16 v6, p5

    invoke-direct {p0, v6}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "api_error"

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v1, p9

    invoke-direct {p0, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, v10, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    if-eqz v1, :cond_1

    const-string v2, "api_error"

    invoke-virtual {v1, v2, v2, v0}, Lcom/bytedance/framwork/core/sdklib/e;->logSend(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_1
    :goto_0
    return-void
.end method

.method b(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    .locals 3

    const-string v0, "timestamp"

    const-string v1, "service_monitor"

    if-nez p6, :cond_0

    :try_start_0
    new-instance p6, Lorg/json/JSONObject;

    invoke-direct {p6}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    const-string v2, "log_type"

    invoke-virtual {p6, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "service"

    invoke-virtual {p6, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "status"

    invoke-virtual {p6, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "network_type"

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->getNetWorkType()I

    move-result v2

    invoke-virtual {p6, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string/jumbo p2, "value"

    invoke-virtual {p6, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p4, :cond_1

    const-string p2, "category"

    invoke-virtual {p6, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    if-eqz p5, :cond_2

    const-string p2, "metric"

    invoke-virtual {p6, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {p6, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p6, v0, p7, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "session_id"

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p6, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    iget-object p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    if-eqz p2, :cond_5

    invoke-virtual {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->getServiceSwitch(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    invoke-virtual {p1, v1, v1, p6}, Lcom/bytedance/framwork/core/sdklib/e;->logSend(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    return-void
.end method

.method b(Ljava/lang/String;Lorg/json/JSONObject;J)V
    .locals 4

    const-string v0, "common_log"

    const-string v1, "timestamp"

    :try_start_0
    const-string v2, "log_type"

    invoke-virtual {p2, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "network_type"

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->getNetWorkType()I

    move-result v3

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "session_id"

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p2, v1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_1
    iget-object p3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    if-eqz p3, :cond_2

    invoke-virtual {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    invoke-virtual {p1, v0, v0, p2}, Lcom/bytedance/framwork/core/sdklib/e;->logSend(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method b(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdkmonitor/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->F:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method b()Z
    .locals 2

    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->u:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public deleteAllLogs()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklib/e;->clearBufferQueue()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklib/b;->deleteAllLogs()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public dropAllData()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklib/b;->dropAllData()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->A:Z

    return-void
.end method

.method public flushBuffer()V
    .locals 2

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$2;

    invoke-direct {v1, p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$2;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public flushBuffer(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$3;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$3;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public flushReport()V
    .locals 2

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;

    invoke-direct {v1, p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public flushReport(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v0

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->m:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->m:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method public getMonitorLogMaxSaveCount()J
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->getMonitorLogMaxSaveCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNetWorkType()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/util/e;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/framwork/core/sdklib/util/e$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklib/util/e$b;->getValue()I

    move-result v0

    return v0
.end method

.method public getRemoveSwitch()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->A:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->A:Z

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->z:Z

    :goto_0
    return v0
.end method

.method public getServiceSwitch(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->l:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->l:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method public init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$b;)Z
    .locals 1

    if-nez p3, :cond_0

    new-instance p3, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$1;

    invoke-direct {p3, p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$1;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)Z

    move-result p1

    return p1

    :cond_0
    new-instance v0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$7;

    invoke-direct {v0, p0, p3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$7;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$b;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)Z

    move-result p1

    return p1
.end method

.method public init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)Z
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->C:Z

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v1

    new-instance v2, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)V

    const-wide/16 p1, 0x1388

    invoke-virtual {v1, v2, p1, p2}, Lcom/bytedance/framwork/core/sdklib/thread/a;->postDelay(Ljava/lang/Runnable;J)V

    return v0
.end method

.method public isLogSendSwitch()Z
    .locals 2

    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->u:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public monitorApiError(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 23

    move-object/from16 v11, p0

    :try_start_0
    iget-boolean v0, v11, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez v0, :cond_0

    iget-object v0, v11, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/a;

    const-string v13, "api_all"

    move-object v12, v1

    move-wide/from16 v14, p1

    move-wide/from16 v16, p3

    move-object/from16 v18, p5

    move-object/from16 v19, p6

    move-object/from16 v20, p7

    move/from16 v21, p8

    move-object/from16 v22, p9

    invoke-direct/range {v12 .. v22}, Lcom/bytedance/framwork/core/sdkmonitor/a;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->insertApiData(Lcom/bytedance/framwork/core/sdkmonitor/a;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v12

    new-instance v13, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$13;

    move-object v0, v13

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$13;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v12, v13}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 4

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, p1, p2, v2, v3}, Lcom/bytedance/framwork/core/sdkmonitor/c;-><init>(Ljava/lang/String;Lorg/json/JSONObject;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->insertCommonLogData(Lcom/bytedance/framwork/core/sdkmonitor/c;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;Lorg/json/JSONObject;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 19

    move-object/from16 v9, p0

    :try_start_0
    iget-boolean v0, v9, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez v0, :cond_0

    iget-object v0, v9, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/k;

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    move-object v10, v1

    move-object/from16 v11, p1

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    invoke-direct/range {v10 .. v18}, Lcom/bytedance/framwork/core/sdkmonitor/k;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->insertServiceMonitorData(Lcom/bytedance/framwork/core/sdkmonitor/k;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v8}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 23

    move-object/from16 v11, p0

    :try_start_0
    iget-boolean v0, v11, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez v0, :cond_0

    iget-object v0, v11, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/a;

    const-string v13, "api_all"

    move-object v12, v1

    move-wide/from16 v14, p1

    move-wide/from16 v16, p3

    move-object/from16 v18, p5

    move-object/from16 v19, p6

    move-object/from16 v20, p7

    move/from16 v21, p8

    move-object/from16 v22, p9

    invoke-direct/range {v12 .. v22}, Lcom/bytedance/framwork/core/sdkmonitor/a;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->insertApiData(Lcom/bytedance/framwork/core/sdkmonitor/a;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->getInstance()Lcom/bytedance/framwork/core/sdklib/thread/a;

    move-result-object v12

    new-instance v13, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$12;

    move-object v0, v13

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$12;-><init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    invoke-virtual {v12, v13}, Lcom/bytedance/framwork/core/sdklib/thread/a;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 19

    move-object/from16 v9, p0

    :try_start_0
    iget-boolean v0, v9, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez v0, :cond_0

    iget-object v0, v9, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/k;

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    move-object v10, v1

    move-object/from16 v11, p1

    move/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v16, p4

    invoke-direct/range {v10 .. v18}, Lcom/bytedance/framwork/core/sdkmonitor/k;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->insertServiceMonitorData(Lcom/bytedance/framwork/core/sdkmonitor/k;)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v8}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 19

    move-object/from16 v9, p0

    :try_start_0
    iget-boolean v0, v9, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->D:Z

    if-nez v0, :cond_0

    iget-object v0, v9, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->G:Lcom/bytedance/framwork/core/sdkmonitor/b;

    new-instance v1, Lcom/bytedance/framwork/core/sdkmonitor/k;

    const/4 v13, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    move-object v10, v1

    move-object/from16 v11, p1

    move/from16 v12, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v16, p5

    invoke-direct/range {v10 .. v18}, Lcom/bytedance/framwork/core/sdkmonitor/k;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->insertServiceMonitorData(Lcom/bytedance/framwork/core/sdkmonitor/k;)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-virtual/range {v0 .. v8}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public onTimeEvent(J)V
    .locals 3

    iget-wide p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Z)V

    return-void
.end method

.method public reportCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->i:I

    if-gtz v0, :cond_0

    const/16 v0, 0x64

    return v0

    :cond_0
    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->i:I

    return v0
.end method

.method public reportFailRepeatBaseTime()I
    .locals 1

    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->k:I

    if-gtz v0, :cond_0

    const/16 v0, 0xf

    return v0

    :cond_0
    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->k:I

    return v0
.end method

.method public reportFailRepeatCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->j:I

    if-gtz v0, :cond_0

    const/4 v0, 0x4

    return v0

    :cond_0
    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->j:I

    return v0
.end method

.method public reportInterval()I
    .locals 1

    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h:I

    if-gtz v0, :cond_0

    const/16 v0, 0x78

    return v0

    :cond_0
    iget v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h:I

    return v0
.end method

.method public reportJsonHeaderInfo()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c:Lorg/json/JSONObject;

    return-object v0
.end method

.method public reportUrl(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->F:Ljava/util/List;

    return-object p1
.end method

.method public restoreCollectDelay()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklib/b;->restoreCollectDelay()V

    return-void
.end method

.method public sendLog(Ljava/lang/String;[B)Lcom/bytedance/framwork/core/sdklib/net/f;
    .locals 4

    new-instance v0, Lcom/bytedance/framwork/core/sdklib/net/f;

    invoke-direct {v0}, Lcom/bytedance/framwork/core/sdklib/net/f;-><init>()V

    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-static {p2, v1}, Lcom/bytedance/framwork/core/sdkmonitor/j;->compress([BLjava/util/Map;)[B

    move-result-object p2

    iget-boolean v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->B:Z

    if-eqz v2, :cond_1

    array-length v2, p2

    invoke-static {p2, v2}, Lcom/bytedance/frameworks/core/encrypt/c;->encrypt([BI)[B

    move-result-object p2

    if-eqz p2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&tt_data=a"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "application/octet-stream;tt-data=a"

    const-string v3, "Content-Type"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v2

    invoke-interface {v2, p1, p2, v1}, Lcom/bytedance/services/apm/api/IHttpService;->doPost(Ljava/lang/String;[BLjava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getResponseBytes()[B

    move-result-object p2

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c()Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v2

    invoke-interface {v2, p1, p2, v1}, Lcom/bytedance/services/apm/api/IHttpService;->doPost(Ljava/lang/String;[BLjava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getResponseBytes()[B

    move-result-object p2

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/j$a;->GZIP:Lcom/bytedance/framwork/core/sdkmonitor/j$a;

    const-string v2, "application/json; charset=utf-8"

    iget-boolean v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->B:Z

    invoke-static {p1, p2, v1, v2, v3}, Lcom/bytedance/framwork/core/sdkmonitor/j;->excutePost(Ljava/lang/String;[BLcom/bytedance/framwork/core/sdkmonitor/j$a;Ljava/lang/String;Z)Lcom/bytedance/services/apm/api/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getResponseBytes()[B

    move-result-object p2

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/d;->getHeaders()Ljava/util/Map;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "ran"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    const/16 v1, 0xc8

    iput v1, v0, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p2}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string p2, "data"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-static {p2, p1}, Lcom/bytedance/framwork/core/sdklib/util/b;->decodeData([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v1, p2

    goto :goto_2

    :cond_4
    const-string p1, "message"

    const-string p2, "success"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    :goto_2
    iput-object v1, v0, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_3
    iput-object v1, v0, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    :catchall_1
    move-exception p1

    instance-of p2, p1, Lcom/bytedance/framwork/core/sdkmonitor/d;

    if-eqz p2, :cond_6

    check-cast p1, Lcom/bytedance/framwork/core/sdkmonitor/d;

    invoke-virtual {p1}, Lcom/bytedance/framwork/core/sdkmonitor/d;->getStatusCode()I

    move-result p1

    iput p1, v0, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    goto :goto_4

    :cond_6
    const/4 p1, -0x1

    iput p1, v0, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    :goto_4
    return-object v0
.end method

.method public setCollectDelay(J)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e:Lcom/bytedance/framwork/core/sdklib/b;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/framwork/core/sdklib/b;->setCollectDelay(J)V

    return-void
.end method

.method public setStopCollect(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d:Lcom/bytedance/framwork/core/sdklib/e;

    invoke-virtual {v0, p1}, Lcom/bytedance/framwork/core/sdklib/e;->setStopCollect(Z)V

    return-void
.end method

.method public stopMoreChannelInterval()J
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->v:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const-wide/32 v0, 0x1b7740

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->v:J

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method
