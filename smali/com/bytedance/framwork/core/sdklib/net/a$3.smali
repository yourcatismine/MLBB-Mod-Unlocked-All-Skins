.class Lcom/bytedance/framwork/core/sdklib/net/a$3;
.super Lcom/bytedance/framwork/core/sdklog/a;
.source "DefaultLogSendImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/sdklib/net/a;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/bytedance/framwork/core/sdklib/net/a;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdklib/net/a;Landroid/content/Context;Lcom/bytedance/framwork/core/sdklog/a$b;Lcom/bytedance/framwork/core/sdklog/a$c;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iput-object p5, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->a:Ljava/lang/String;

    invoke-direct {p0, p2, p3, p4}, Lcom/bytedance/framwork/core/sdklog/a;-><init>(Landroid/content/Context;Lcom/bytedance/framwork/core/sdklog/a$b;Lcom/bytedance/framwork/core/sdklog/a$c;)V

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;[B)Z
    .locals 7

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/net/d;->getISendLog(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/net/c;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/net/d;->getISendLog(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdklib/net/c;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/framwork/core/sdklib/net/c;->sendLog(Ljava/lang/String;[B)Lcom/bytedance/framwork/core/sdklib/net/f;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V

    const/4 p2, 0x1

    if-eqz p1, :cond_8

    iget v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    if-lez v0, :cond_8

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iput-boolean v1, v0, Lcom/bytedance/framwork/core/sdklib/net/a;->e:Z

    iget v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_7

    iget-object v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    if-eqz v0, :cond_7

    iget-object v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    const-string v2, "message"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "success"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v3, 0x0

    const-string v5, "delay"

    const-string v6, "redirect"

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/net/a;->b(Lcom/bytedance/framwork/core/sdklib/net/a;)V

    iget-object v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1, v0}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V

    :cond_0
    cmp-long p1, v1, v3

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1, v1, v2}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Lcom/bytedance/framwork/core/sdklib/net/a;J)V

    :cond_1
    return p2

    :cond_2
    iget-object p2, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "drop data"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    iget-object v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "drop all data"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->responseMsg:Lorg/json/JSONObject;

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1, v2}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V

    :cond_3
    cmp-long p1, v5, v3

    if-lez p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1, v5, v6}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Lcom/bytedance/framwork/core/sdklib/net/a;J)V

    :cond_4
    if-eqz p2, :cond_5

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/net/a;->c(Lcom/bytedance/framwork/core/sdklib/net/a;)V

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/net/a;->d(Lcom/bytedance/framwork/core/sdklib/net/a;)V

    :goto_0
    if-eqz v0, :cond_6

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/net/a;->e(Lcom/bytedance/framwork/core/sdklib/net/a;)V

    :cond_6
    return v1

    :cond_7
    const/16 p2, 0x1f4

    iget v0, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    if-gt p2, v0, :cond_9

    iget p1, p1, Lcom/bytedance/framwork/core/sdklib/net/f;->stateCode:I

    const/16 p2, 0x258

    if-gt p1, p2, :cond_9

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/net/a;->f(Lcom/bytedance/framwork/core/sdklib/net/a;)V

    return v1

    :cond_8
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdklib/net/a;->g(Lcom/bytedance/framwork/core/sdklib/net/a;)V

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a$3;->b:Lcom/bytedance/framwork/core/sdklib/net/a;

    iput-boolean p2, p1, Lcom/bytedance/framwork/core/sdklib/net/a;->e:Z

    :cond_9
    return v1
.end method
