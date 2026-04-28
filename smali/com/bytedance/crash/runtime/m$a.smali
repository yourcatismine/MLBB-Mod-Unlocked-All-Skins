.class public Lcom/bytedance/crash/runtime/m$a;
.super Ljava/lang/Object;
.source "MonitorCrashInner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/runtime/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field a:Lorg/json/JSONObject;

.field b:Lorg/json/JSONObject;

.field c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/m$a;->a:Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/m$a;->b:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/bytedance/crash/runtime/m$a;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public varargs addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/m$a;->a:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/bytedance/crash/util/q;->addKVs(Lorg/json/JSONObject;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public varargs addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/m$a;->b:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/bytedance/crash/util/q;->addKVs(Lorg/json/JSONObject;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public upload()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/m$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/m$a;->b:Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/m$a;->a:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/bytedance/crash/runtime/m$a;->c:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/m$a;->a:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/m$a;->b:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/m;->reportEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method
