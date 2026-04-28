.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;
.super Lokhttp3/EventListener;
.source "OkHttpEventListener.java"


# static fields
.field public static final X_TT_CONTENT_ENCODING:Ljava/lang/String; = "x-tt-content-encoding"

.field public static final X_TT_TRACE_HOST:Ljava/lang/String; = "x-tt-trace-host"

.field public static final X_TT_TRACE_ID:Ljava/lang/String; = "x-tt-trace-id"

.field public static final X_TT_TRACE_TAG:Ljava/lang/String; = "x-tt-trace-tag"

.field private static d:Ljava/lang/String;


# instance fields
.field private a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

.field private b:Ljava/lang/String;

.field private c:Z

.field private e:J

.field private f:J

.field private g:J

.field private h:J

.field private i:J

.field private j:J

.field private k:J

.field private l:J

.field private m:Lorg/json/JSONObject;

.field private n:Lorg/json/JSONObject;

.field public originListener:Lokhttp3/EventListener;


# direct methods
.method public constructor <init>(Lokhttp3/EventListener;)V
    .locals 1

    invoke-direct {p0}, Lokhttp3/EventListener;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    new-instance p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    invoke-direct {p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    return-void
.end method

.method private a(Lokhttp3/Headers;)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lokhttp3/Headers;->names()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p1, v2}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_2
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-object v0
.end method

.method private a()V
    .locals 13

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->start_time:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->duration:J

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "timing_totalSendBytes"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->sent_bytes:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "timing_totalReceivedBytes"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->received_bytes:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "request_log"

    invoke-virtual {v12, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "net_consume_type"

    const-string v1, "okhttp"

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "requestHeader"

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->m:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, ""

    if-eqz v1, :cond_2

    :try_start_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "responseHeader"

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->n:Lorg/json/JSONObject;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_3
    invoke-virtual {v12, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v4, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->duration:J

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v6, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->start_time:J

    iget-object v8, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    iget-object v9, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->remote:Ljava/lang/String;

    const-string v10, ""

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget v11, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->code:I

    invoke-static/range {v4 .. v12}, Lcom/bytedance/apm/agent/monitor/a;->monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private a(Lokhttp3/Response;)V
    .locals 10

    const-string v0, "server-timing"

    invoke-virtual {p1, v0}, Lokhttp3/Response;->headers(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v1, v1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    iget-object v1, v1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->serverTimings:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto/16 :goto_6

    :cond_2
    const-string v5, ";"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x2

    if-lt v5, v6, :cond_b

    aget-object v5, v4, v2

    const-string v7, " "

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x1

    aget-object v4, v4, v9

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v8, -0x1

    sparse-switch v7, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v7, "inner"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    const/4 v8, 0x3

    goto :goto_1

    :sswitch_1
    const-string v7, "edge"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_1

    :cond_4
    const/4 v8, 0x2

    goto :goto_1

    :sswitch_2
    const-string v7, "cdn-cache"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_1

    :cond_5
    const/4 v8, 0x1

    goto :goto_1

    :sswitch_3
    const-string v7, "origin"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_1

    :cond_6
    const/4 v8, 0x0

    :goto_1
    const-string v5, "="

    packed-switch v8, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    if-lt v5, v6, :cond_b

    iget-object v5, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v5, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    aget-object v6, v4, v9

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    aget-object v4, v4, v9

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_2

    :cond_7
    const/4 v4, 0x0

    :goto_2
    iput v4, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->inner:I

    goto/16 :goto_6

    :pswitch_1
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    if-lt v5, v6, :cond_b

    iget-object v5, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v5, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    aget-object v6, v4, v9

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    aget-object v4, v4, v9

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_3

    :cond_8
    const/4 v4, 0x0

    :goto_3
    iput v4, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->edge:I

    goto :goto_6

    :pswitch_2
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    if-lt v5, v6, :cond_b

    iget-object v5, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v5, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    aget-object v6, v4, v9

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    aget-object v4, v4, v9

    const-string v6, "hit"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_4

    :cond_9
    const/4 v9, 0x0

    :goto_4
    iput-boolean v9, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->cdn_hit_cache:Z

    goto :goto_6

    :pswitch_3
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    if-lt v5, v6, :cond_b

    iget-object v5, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v5, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    aget-object v6, v4, v9

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    aget-object v4, v4, v9

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_5

    :cond_a
    const/4 v4, 0x0

    :goto_5
    iput v4, v5, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->origin:I

    :cond_b
    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_c
    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->ttfb:I

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->edge:I

    sub-int/2addr p1, v0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->origin:I

    sub-int/2addr p1, v0

    if-lez p1, :cond_d

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iput p1, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->rtt:I

    :cond_d
    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->origin:I

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->inner:I

    sub-int/2addr p1, v0

    if-lez p1, :cond_e

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iput p1, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->origin:I

    :cond_e
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3c1e50da -> :sswitch_3
        -0x83b521e -> :sswitch_2
        0x2f6dbd -> :sswitch_1
        0x5fb4e56 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static setIgnoreMonitorLabel(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public callEnd(Lokhttp3/Call;)V
    .locals 1

    invoke-super {p0, p1}, Lokhttp3/EventListener;->callEnd(Lokhttp3/Call;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->callEnd(Lokhttp3/Call;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a()V

    return-void
.end method

.method public callFailed(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 1

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->callFailed(Lokhttp3/Call;Ljava/io/IOException;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->callFailed(Lokhttp3/Call;Ljava/io/IOException;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a()V

    return-void
.end method

.method public callStart(Lokhttp3/Call;)V
    .locals 2

    invoke-super {p0, p1}, Lokhttp3/EventListener;->callStart(Lokhttp3/Call;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->callStart(Lokhttp3/Call;)V

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->start_time:J

    :cond_1
    return-void
.end method

.method public connectEnd(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lokhttp3/Protocol;)V
    .locals 1

    invoke-super {p0, p1, p2, p3, p4}, Lokhttp3/EventListener;->connectEnd(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lokhttp3/Protocol;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Lokhttp3/EventListener;->connectEnd(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lokhttp3/Protocol;)V

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    invoke-virtual {p3}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p3

    if-eqz p3, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    iput-boolean p3, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->via_Proxy:Z

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p4

    invoke-virtual {p4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ":"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->remote:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p3

    invoke-virtual {p3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->host:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->port:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public connectFailed(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lokhttp3/Protocol;Ljava/io/IOException;)V
    .locals 6

    invoke-super/range {p0 .. p5}, Lokhttp3/EventListener;->connectFailed(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lokhttp3/Protocol;Ljava/io/IOException;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lokhttp3/EventListener;->connectFailed(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lokhttp3/Protocol;Ljava/io/IOException;)V

    :cond_0
    return-void
.end method

.method public connectStart(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Lokhttp3/EventListener;->connectStart(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->g:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2, p3}, Lokhttp3/EventListener;->connectStart(Lokhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;)V

    :cond_1
    return-void
.end method

.method public connectionAcquired(Lokhttp3/Call;Lokhttp3/Connection;)V
    .locals 3

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->connectionAcquired(Lokhttp3/Call;Lokhttp3/Connection;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->connectionAcquired(Lokhttp3/Call;Lokhttp3/Connection;)V

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_2

    iget-wide p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->f:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->socketReused:Z

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->socketReused:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public connectionReleased(Lokhttp3/Call;Lokhttp3/Connection;)V
    .locals 1

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->connectionReleased(Lokhttp3/Call;Lokhttp3/Connection;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->connectionReleased(Lokhttp3/Call;Lokhttp3/Connection;)V

    :cond_0
    return-void
.end method

.method public dnsEnd(Lokhttp3/Call;Ljava/lang/String;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Call;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;)V"
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lokhttp3/EventListener;->dnsEnd(Lokhttp3/Call;Ljava/lang/String;Ljava/util/List;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3}, Lokhttp3/EventListener;->dnsEnd(Lokhttp3/Call;Ljava/lang/String;Ljava/util/List;)V

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->f:J

    sub-long/2addr v0, v2

    long-to-int p2, v0

    iput p2, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->dns:I

    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/net/InetAddress;

    new-instance p3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;

    invoke-direct {p3}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;-><init>()V

    invoke-virtual {p2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;->address:Ljava/lang/String;

    iget-object p2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p2, p2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->addressList:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public dnsStart(Lokhttp3/Call;Ljava/lang/String;)V
    .locals 2

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->dnsStart(Lokhttp3/Call;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->f:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->dnsStart(Lokhttp3/Call;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public requestBodyEnd(Lokhttp3/Call;J)V
    .locals 5

    invoke-super {p0, p1, p2, p3}, Lokhttp3/EventListener;->requestBodyEnd(Lokhttp3/Call;J)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->j:J

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->i:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->send:I

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2, p3}, Lokhttp3/EventListener;->requestBodyEnd(Lokhttp3/Call;J)V

    :cond_1
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->sent_bytes:J

    add-long/2addr v0, p2

    iput-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->sent_bytes:J

    :cond_2
    return-void
.end method

.method public requestBodyStart(Lokhttp3/Call;)V
    .locals 1

    invoke-super {p0, p1}, Lokhttp3/EventListener;->requestBodyStart(Lokhttp3/Call;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->requestBodyStart(Lokhttp3/Call;)V

    :cond_0
    return-void
.end method

.method public requestHeadersEnd(Lokhttp3/Call;Lokhttp3/Request;)V
    .locals 5

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->requestHeadersEnd(Lokhttp3/Call;Lokhttp3/Request;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->e:J

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->i:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->send:I

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->requestHeadersEnd(Lokhttp3/Call;Lokhttp3/Request;)V

    :cond_1
    const-string p1, "User-Agent"

    invoke-virtual {p2, p1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->d:Ljava/lang/String;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    :cond_2
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->sent_bytes:J

    invoke-virtual {p2}, Lokhttp3/Request;->headers()Lokhttp3/Headers;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Headers;->byteCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->sent_bytes:J

    invoke-virtual {p2}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->b:Ljava/lang/String;

    invoke-virtual {p2}, Lokhttp3/Request;->headers()Lokhttp3/Headers;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a(Lokhttp3/Headers;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->m:Lorg/json/JSONObject;

    :cond_3
    return-void
.end method

.method public requestHeadersStart(Lokhttp3/Call;)V
    .locals 3

    invoke-super {p0, p1}, Lokhttp3/EventListener;->requestHeadersStart(Lokhttp3/Call;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->i:J

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->i:J

    iput-wide v1, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->request_sent_time:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->requestHeadersStart(Lokhttp3/Call;)V

    :cond_1
    return-void
.end method

.method public responseBodyEnd(Lokhttp3/Call;J)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Lokhttp3/EventListener;->responseBodyEnd(Lokhttp3/Call;J)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3}, Lokhttp3/EventListener;->responseBodyEnd(Lokhttp3/Call;J)V

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->received_bytes:J

    add-long/2addr v0, p2

    iput-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->received_bytes:J

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->l:J

    sub-long/2addr p2, v0

    long-to-int p3, p2

    iput p3, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->body_recv:I

    :cond_1
    return-void
.end method

.method public responseBodyStart(Lokhttp3/Call;)V
    .locals 2

    invoke-super {p0, p1}, Lokhttp3/EventListener;->responseBodyStart(Lokhttp3/Call;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->l:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->responseBodyStart(Lokhttp3/Call;)V

    :cond_1
    return-void
.end method

.method public responseHeadersEnd(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 4

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->responseHeadersEnd(Lokhttp3/Call;Lokhttp3/Response;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->responseHeadersEnd(Lokhttp3/Call;Lokhttp3/Response;)V

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->k:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->header_recv:I

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result v0

    iput v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->code:I

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->received_bytes:J

    invoke-virtual {p2}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Headers;->byteCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->received_bytes:J

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/s;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->network_accessed:Z

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    const-string/jumbo v0, "x-tt-trace-id"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lokhttp3/Response;->header(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_trace_id:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    const-string/jumbo v0, "x-tt-trace-host"

    invoke-virtual {p2, v0, v1}, Lokhttp3/Response;->header(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_trace_host:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    const-string/jumbo v0, "x-tt-trace-tag"

    invoke-virtual {p2, v0, v1}, Lokhttp3/Response;->header(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_trace_tag:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object p1, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    const-string/jumbo v0, "x-tt-content-encoding"

    invoke-virtual {p2, v0, v1}, Lokhttp3/Response;->header(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_content_encoding:Ljava/lang/String;

    :try_start_0
    invoke-direct {p0, p2}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a(Lokhttp3/Response;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {p2}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a(Lokhttp3/Headers;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->n:Lorg/json/JSONObject;

    :cond_1
    return-void
.end method

.method public responseHeadersStart(Lokhttp3/Call;)V
    .locals 5

    invoke-super {p0, p1}, Lokhttp3/EventListener;->responseHeadersStart(Lokhttp3/Call;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->k:J

    iget-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->j:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->j:J

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->e:J

    :goto_0
    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    long-to-int v1, v0

    iput v1, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->ttfb:I

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->response_recv_time:J

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->responseHeadersStart(Lokhttp3/Call;)V

    :cond_2
    return-void
.end method

.method public secureConnectEnd(Lokhttp3/Call;Lokhttp3/Handshake;)V
    .locals 5

    invoke-super {p0, p1, p2}, Lokhttp3/EventListener;->secureConnectEnd(Lokhttp3/Call;Lokhttp3/Handshake;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->h:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->ssl:I

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lokhttp3/EventListener;->secureConnectEnd(Lokhttp3/Call;Lokhttp3/Handshake;)V

    :cond_1
    return-void
.end method

.method public secureConnectStart(Lokhttp3/Call;)V
    .locals 5

    invoke-super {p0, p1}, Lokhttp3/EventListener;->secureConnectStart(Lokhttp3/Call;)V

    iget-boolean v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->c:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->a:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;

    iget-object v0, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->g:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->tcp:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->h:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/d;->originListener:Lokhttp3/EventListener;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lokhttp3/EventListener;->secureConnectStart(Lokhttp3/Call;)V

    :cond_1
    return-void
.end method
