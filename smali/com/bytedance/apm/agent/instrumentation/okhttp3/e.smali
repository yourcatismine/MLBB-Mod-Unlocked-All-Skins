.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;
.super Ljava/lang/Object;
.source "OkHttpRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;,
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;,
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;,
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;,
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;,
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;,
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;
    }
.end annotation


# instance fields
.field public addressList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;",
            ">;"
        }
    .end annotation
.end field

.field public headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

.field public otherInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;

.field public recordJson:Lorg/json/JSONObject;

.field public recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

.field public socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

.field public timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

.field public timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->addressList:Ljava/util/List;

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;-><init>(Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;)V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->otherInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    return-void
.end method

.method private a()V
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string/jumbo v1, "x-tt-content-encoding"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_content_encoding:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "x-tt-trace-host"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_trace_host:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "x-tt-trace-id"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_trace_id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "x-tt-trace-tag"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->x_tt_trace_tag:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->headerRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$c;->serverTimings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    const-string v2, "server-timing"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    const-string v2, "header"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private b()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "libcore"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->otherInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;->libcore:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "version"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->otherInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "is_main_process"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->otherInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;

    iget-boolean v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$d;->is_main_process:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    const-string v2, "other"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private c()V
    .locals 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "duration"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->duration:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "request_sent_time"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->request_sent_time:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "response_recv_time"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->response_recv_time:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "start_time"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeRequest:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;

    iget-wide v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$g;->start_time:J

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "request"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v2, "edge"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->edge:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "ttfb"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->ttfb:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "rtt"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->rtt:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "inner"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->inner:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "cdn_hit_cache"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget-boolean v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->cdn_hit_cache:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "origin"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->origin:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "proxy"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->proxy:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "dns"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->dns:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "tcp"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->tcp:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "ssl"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->ssl:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "send"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->send:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "header_recv"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->header_recv:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "body_recv"

    iget-object v3, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->timeDetailedDuration:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;

    iget v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$a;->body_recv:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "detailed_duration"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    :try_start_2
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    const-string v2, "timing"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private d()V
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "code"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->code:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "sent_bytes"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->sent_bytes:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "received_bytes"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-wide v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->received_bytes:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string/jumbo v1, "via_proxy"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-boolean v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->via_Proxy:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "network_accessed"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordResponse:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;

    iget-boolean v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$e;->network_accessed:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    const-string v2, "response"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private e()V
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "remote"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->remote:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "remote_host"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->host:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "remote_port"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    iget-object v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->port:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "socket_reused"

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->socketInfo:Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;

    iget-boolean v2, v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$f;->socketReused:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    const-string v2, "socket"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private f()V
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->addressList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->addressList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;

    iget-object v3, v3, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e$b;->address:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v2, "address_list"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_1
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    const-string v2, "dns"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->f()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->e()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->d()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->c()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->b()V

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->a()V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/okhttp3/e;->recordJson:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
