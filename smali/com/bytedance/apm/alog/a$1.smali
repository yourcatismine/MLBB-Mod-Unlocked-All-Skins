.class final Lcom/bytedance/apm/alog/a$1;
.super Ljava/lang/Object;
.source "AlogActiveUploadManager.java"

# interfaces
.implements Lcom/bytedance/apm/alog/net/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/alog/a;->a(Ljava/lang/String;JJLjava/lang/String;Lcom/bytedance/apm/alog/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:[I

.field final synthetic b:Lcom/bytedance/apm/alog/d;


# direct methods
.method constructor <init>([ILcom/bytedance/apm/alog/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/alog/a$1;->a:[I

    iput-object p2, p0, Lcom/bytedance/apm/alog/a$1;->b:Lcom/bytedance/apm/alog/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess(ZILjava/lang/Exception;Lorg/json/JSONObject;)V
    .locals 3

    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/apm/alog/b;->getResult(ZILjava/lang/Exception;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p4

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/alog/b;->log(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/alog/a$1;->a:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    if-nez p1, :cond_0

    const/4 v0, 0x2

    if-ge v2, v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/alog/a$1;->b:Lcom/bytedance/apm/alog/d;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p4}, Lcom/bytedance/apm/alog/d;->onCallback(ZLorg/json/JSONObject;)V

    :cond_1
    const-string v0, "apm_event_stats_alog_fail"

    if-nez p1, :cond_2

    invoke-static {v0, p2, p4}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    :cond_2
    if-eqz p3, :cond_3

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object p1

    invoke-virtual {p1, p3, v0}, Lcom/bytedance/apm/l;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_3
    return-void
.end method
