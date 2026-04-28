.class public Lcom/bytedance/tracing/internal/f;
.super Ljava/lang/Object;
.source "TracingData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field private final a:Lorg/json/JSONObject;

.field private final b:Ljava/lang/String;

.field private final c:Z

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/tracing/internal/f;->a:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/bytedance/tracing/internal/f;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/bytedance/tracing/internal/f;->c:Z

    iput-object p4, p0, Lcom/bytedance/tracing/internal/f;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/internal/f;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "tracing"

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 2

    const-string p1, "app_launch_trace"

    iget-object v0, p0, Lcom/bytedance/tracing/internal/f;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "start_trace"

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/bytedance/tracing/internal/d;->getInstance()Lcom/bytedance/tracing/internal/d;

    move-result-object p1

    iget-boolean v0, p0, Lcom/bytedance/tracing/internal/f;->c:Z

    iget-object v1, p0, Lcom/bytedance/tracing/internal/f;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/tracing/internal/d;->isErrorOrSampleHit(ZLjava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/tracing/internal/f;->a:Lorg/json/JSONObject;

    return-object v0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
