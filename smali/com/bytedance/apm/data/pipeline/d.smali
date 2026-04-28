.class public Lcom/bytedance/apm/data/pipeline/d;
.super Lcom/bytedance/apm/data/a;
.source "NetDataPipeline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/data/pipeline/d$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/apm/data/a<",
        "Lcom/bytedance/apm/data/type/a;",
        ">;"
    }
.end annotation


# static fields
.field private static final p:Ljava/lang/String; = "download"

.field private static q:J = 0x7530L

.field private static r:Z


# instance fields
.field private a:I

.field private b:Z

.field private volatile c:I

.field private volatile d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private k:Z

.field private l:Z

.field private m:D

.field private n:Z

.field private o:Lcom/bytedance/apm/data/pipeline/c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/data/a;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->b:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->k:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->l:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/data/pipeline/d$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/data/pipeline/d;-><init>()V

    return-void
.end method

.method private a(Ljava/util/List;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    :try_start_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v0, :cond_2

    :try_start_1
    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method private a(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_4

    :try_start_0
    const-string v0, "api_all"

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "net_log_type"

    if-eqz v0, :cond_0

    :try_start_1
    const-string p2, "api_all_v2"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-string v0, "api_error"

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "api_error_v2"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableBaseApiAll()Z

    move-result p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v0, "inject_tracelog"

    if-eqz p2, :cond_2

    :try_start_2
    invoke-virtual {p0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableHookNetSample()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "01"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm/data/pipeline/d;->getReportSLA()I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableHookNetSample()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "02"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_1
    iget-wide v0, p0, Lcom/bytedance/apm/data/pipeline/d;->m:D

    const-wide/16 v2, 0x0

    cmpl-double p2, v0, v2

    if-eqz p2, :cond_4

    const-string p2, "enable_base_api_all"

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_2
    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->f:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/apm/data/pipeline/d;->g:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lcom/bytedance/apm/util/w;->isMatch(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 1

    const-string v0, "api_all"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2, p3}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p1

    return p1

    :cond_0
    const-string p2, "api_error"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/bytedance/apm/data/pipeline/d;->c:I

    const/4 p3, 0x1

    if-ne p1, p3, :cond_1

    const/4 p2, 0x1

    :cond_1
    return p2
.end method

.method private a(Ljava/lang/String;Lorg/json/JSONObject;)Z
    .locals 5

    invoke-virtual {p0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableBaseApiAll()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget v0, p0, Lcom/bytedance/apm/data/pipeline/d;->a:I

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    const-string v0, "smart_traffic"

    invoke-static {v0}, Lcom/bytedance/apm/samplers/c;->getServiceSwitch(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    or-int/lit8 v3, p1, 0x4

    goto :goto_2

    :cond_2
    move v3, p1

    :goto_2
    :try_start_0
    const-string v4, "hit_rules"

    invoke-virtual {p2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    nop

    :goto_3
    if-nez p1, :cond_3

    if-eqz v0, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private a(Lorg/json/JSONObject;)Z
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    const-string v0, "cronet_internal_error_code"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cronet_error_code"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "11"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "-999"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private b(Lorg/json/JSONObject;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->i:Ljava/util/List;

    const-string v1, "requestHeader"

    invoke-direct {p0, v0, p1, v1}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/util/List;Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->j:Ljava/util/List;

    const-string v1, "responseHeader"

    invoke-direct {p0, v0, p1, v1}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/util/List;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->d:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/apm/data/pipeline/d;->e:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lcom/bytedance/apm/util/w;->isMatch(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method private c(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->h:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/bytedance/apm/util/w;->isHostEquals(Ljava/lang/String;Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method private d(Lcom/bytedance/apm/data/type/a;)V
    .locals 8

    iget-object v0, p1, Lcom/bytedance/apm/data/type/a;->sendUrl:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/data/pipeline/d;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/util/s;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/bytedance/apm/data/pipeline/d;->n:Z

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v1, p1, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lcom/bytedance/apm/data/pipeline/d;->a(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/bytedance/apm/data/pipeline/d;->l:Z

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-object v4, p1, Lcom/bytedance/apm/data/type/a;->apiType:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/bytedance/apm/data/type/a;->packLog()Lorg/json/JSONObject;

    move-result-object v5

    iget-object v1, p1, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    invoke-static {v5, v1}, Lcom/bytedance/apm/util/l;->combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    if-nez v5, :cond_2

    return-void

    :cond_2
    const-string v1, "api_all"

    invoke-static {v4, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableBaseApiAll()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0, v0, v5}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Z

    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    invoke-direct {p0, v0}, Lcom/bytedance/apm/data/pipeline/d;->b(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-direct {p0, v0, v5}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v2

    move v7, v2

    goto :goto_2

    :cond_5
    const-string v2, "api_error"

    invoke-static {v4, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget v2, p0, Lcom/bytedance/apm/data/pipeline/d;->c:I

    if-ne v2, v3, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x0

    :goto_0
    move v7, v3

    goto :goto_2

    :cond_7
    :goto_1
    const/4 v7, 0x0

    :goto_2
    iget-boolean v2, p0, Lcom/bytedance/apm/data/pipeline/d;->k:Z

    if-eqz v2, :cond_8

    iget-object v2, p1, Lcom/bytedance/apm/data/type/a;->apiType:Ljava/lang/String;

    invoke-direct {p0, v5, v2}, Lcom/bytedance/apm/data/pipeline/d;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_8
    invoke-direct {p0, v5}, Lcom/bytedance/apm/data/pipeline/d;->b(Lorg/json/JSONObject;)V

    iget-object v2, p0, Lcom/bytedance/apm/data/pipeline/d;->o:Lcom/bytedance/apm/data/pipeline/c;

    if-eqz v2, :cond_9

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p1, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    const-string v2, "download"

    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lcom/bytedance/apm/data/pipeline/d;->o:Lcom/bytedance/apm/data/pipeline/c;

    iget-object p1, p1, Lcom/bytedance/apm/data/type/a;->extJson:Lorg/json/JSONObject;

    invoke-interface {v1, v0, p1}, Lcom/bytedance/apm/data/pipeline/c;->deliver(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_9
    const/4 p1, 0x1

    move-object v2, p0

    move-object v3, v4

    move v6, v7

    move v7, p1

    invoke-virtual/range {v2 .. v7}, Lcom/bytedance/apm/data/pipeline/d;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;ZZ)V

    :cond_a
    :goto_3
    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/data/pipeline/d;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d$a;->a()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    return-object v0
.end method

.method public static isNeedNetInfo()Z
    .locals 6

    sget-boolean v0, Lcom/bytedance/apm/data/pipeline/d;->r:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v4

    sub-long/2addr v2, v4

    sget-wide v4, Lcom/bytedance/apm/data/pipeline/d;->q:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public static setLaunchCollectExtraInfoFlag(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/data/pipeline/d;->r:Z

    return-void
.end method

.method public static setLaunchCollectExtraInfoTimeMs(J)V
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/data/pipeline/d;->q:J

    return-void
.end method


# virtual methods
.method protected bridge synthetic a(Lcom/bytedance/apm/data/b;)Z
    .locals 0

    check-cast p1, Lcom/bytedance/apm/data/type/a;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/data/pipeline/d;->a(Lcom/bytedance/apm/data/type/a;)Z

    move-result p1

    return p1
.end method

.method protected a(Lcom/bytedance/apm/data/type/a;)Z
    .locals 0

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/bytedance/apm/data/type/a;->sendUrl:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected bridge synthetic b(Lcom/bytedance/apm/data/b;)V
    .locals 0

    check-cast p1, Lcom/bytedance/apm/data/type/a;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/data/pipeline/d;->b(Lcom/bytedance/apm/data/type/a;)V

    return-void
.end method

.method protected b(Lcom/bytedance/apm/data/type/a;)V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->a()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/bytedance/apm/data/type/a;->appendFront(Z)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->isNeedNetInfo()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/apm/data/type/a;->appendLaunchTraceInfo()V

    :cond_1
    const-string v0, "ttnet"

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/data/type/a;->appendConsumeType(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected bridge synthetic c(Lcom/bytedance/apm/data/b;)V
    .locals 0

    check-cast p1, Lcom/bytedance/apm/data/type/a;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/data/pipeline/d;->c(Lcom/bytedance/apm/data/type/a;)V

    return-void
.end method

.method protected c(Lcom/bytedance/apm/data/type/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/data/pipeline/d;->d(Lcom/bytedance/apm/data/type/a;)V

    return-void
.end method

.method public getReportSLA()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/data/pipeline/d;->a:I

    return v0
.end method

.method public isEnableBaseApiAll()Z
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->k:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/bytedance/apm/data/pipeline/d;->m:D

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEnableHookNetSample()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->b:Z

    return v0
.end method

.method public isNetWorkV2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->k:Z

    return v0
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 3

    const-string p2, "network_image_modules"

    invoke-static {p1, p2}, Lcom/bytedance/apm/util/w;->getJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string p2, "network"

    invoke-static {p1, p2}, Lcom/bytedance/apm/util/w;->getJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_1

    const-string v0, "api_block_list"

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/w;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/apm/data/pipeline/d;->d:Ljava/util/List;

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/w;->parsePatterns(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->e:Ljava/util/List;

    const-string v0, "api_allow_list"

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/w;->parseMapList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/apm/data/pipeline/d;->f:Ljava/util/List;

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/w;->parseMapPatterns(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->g:Ljava/util/List;

    const-string v0, "enable_api_all_upload"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/data/pipeline/d;->a:I

    const-string v0, "enable_trace_log"

    const/4 v2, 0x1

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/data/pipeline/d;->b:Z

    const-string v0, "enable_api_error_upload"

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/data/pipeline/d;->c:I

    const-string v0, "enable_cancel_error_report"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, p0, Lcom/bytedance/apm/data/pipeline/d;->l:Z

    const-string v0, "request_allow_header"

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/w;->parseMapList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->i:Ljava/util/List;

    const-string v0, "response_allow_header"

    invoke-static {p2, v0}, Lcom/bytedance/apm/util/w;->parseMapList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/data/pipeline/d;->j:Ljava/util/List;

    const-string v0, "enable_base_api_all"

    const-wide/16 v1, 0x0

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/data/pipeline/d;->m:D

    :cond_1
    const-string p2, "image"

    invoke-static {p1, p2}, Lcom/bytedance/apm/util/w;->getJsonObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string p2, "image_allow_list"

    invoke-static {p1, p2}, Lcom/bytedance/apm/util/w;->parseMapList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/data/pipeline/d;->h:Ljava/util/List;

    :cond_2
    return-void
.end method

.method public setNetMonitorWithDisconnected(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/data/pipeline/d;->n:Z

    return-void
.end method

.method public setNetSlaListener(Lcom/bytedance/apm/data/pipeline/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/pipeline/d;->o:Lcom/bytedance/apm/data/pipeline/c;

    return-void
.end method
