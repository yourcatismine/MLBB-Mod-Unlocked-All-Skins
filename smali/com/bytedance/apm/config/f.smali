.class public Lcom/bytedance/apm/config/f;
.super Ljava/lang/Object;
.source "EventConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/config/f$a;
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:Lorg/json/JSONObject;

.field private d:Lorg/json/JSONObject;

.field private e:Lorg/json/JSONObject;

.field private f:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/config/f$a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bytedance/apm/config/f$a;->a(Lcom/bytedance/apm/config/f$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/f;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/config/f$a;->b(Lcom/bytedance/apm/config/f$a;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/config/f;->b:I

    invoke-static {p1}, Lcom/bytedance/apm/config/f$a;->c(Lcom/bytedance/apm/config/f$a;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/f;->c:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/bytedance/apm/config/f$a;->d(Lcom/bytedance/apm/config/f$a;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/f;->d:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/bytedance/apm/config/f$a;->e(Lcom/bytedance/apm/config/f$a;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/f;->e:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/bytedance/apm/config/f$a;->f(Lcom/bytedance/apm/config/f$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/config/f;->f:Z

    return-void
.end method

.method public static builder()Lcom/bytedance/apm/config/f$a;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/config/f$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/config/f$a;-><init>(Lcom/bytedance/apm/config/f$1;)V

    return-object v0
.end method


# virtual methods
.method public getCategory()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/f;->c:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getExtraLog()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/f;->e:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getMetric()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/f;->d:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getServiceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/f;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/config/f;->b:I

    return v0
.end method

.method public isUploadImmediate()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/f;->f:Z

    return v0
.end method
