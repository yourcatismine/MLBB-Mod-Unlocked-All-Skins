.class final Lcom/bytedance/crash/dart/a$1;
.super Ljava/lang/Object;
.source "DartCrash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/dart/a;->reportError(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/bytedance/crash/IUploadCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/util/Map;

.field final synthetic d:Ljava/util/Map;

.field final synthetic e:Lcom/bytedance/crash/IUploadCallback;


# direct methods
.method constructor <init>(JLjava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/bytedance/crash/IUploadCallback;)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/dart/a$1;->a:J

    iput-object p3, p0, Lcom/bytedance/crash/dart/a$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/crash/dart/a$1;->c:Ljava/util/Map;

    iput-object p5, p0, Lcom/bytedance/crash/dart/a$1;->d:Ljava/util/Map;

    iput-object p6, p0, Lcom/bytedance/crash/dart/a$1;->e:Lcom/bytedance/crash/IUploadCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "custom"

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-wide v2, p0, Lcom/bytedance/crash/dart/a$1;->a:J

    iget-object v4, p0, Lcom/bytedance/crash/dart/a$1;->b:Ljava/lang/String;

    invoke-static {v2, v3, v1, v4}, Lcom/bytedance/crash/entity/b;->warpDart(JLandroid/content/Context;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/CrashType;->DART:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/crash/dart/a$1;->c:Ljava/util/Map;

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_0

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :cond_0
    iget-object v4, p0, Lcom/bytedance/crash/dart/a$1;->c:Ljava/util/Map;

    invoke-static {v3, v4}, Lcom/bytedance/crash/entity/b;->putJson(Lorg/json/JSONObject;Ljava/util/Map;)V

    iget-object v4, p0, Lcom/bytedance/crash/dart/a$1;->d:Ljava/util/Map;

    if-eqz v4, :cond_1

    invoke-static {v3, v4}, Lcom/bytedance/crash/entity/b;->putJson(Lorg/json/JSONObject;Ljava/util/Map;)V

    :cond_1
    invoke-virtual {v1, v0, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    const-string v0, "logcat"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->newNativeUUID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v0

    iget-wide v3, p0, Lcom/bytedance/crash/dart/a$1;->a:J

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v3, v4, v1}, Lcom/bytedance/crash/upload/f;->uploadDart(JLorg/json/JSONObject;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/crash/dart/a$1;->e:Lcom/bytedance/crash/IUploadCallback;

    if-eqz v1, :cond_3

    :try_start_1
    invoke-interface {v1, v0}, Lcom/bytedance/crash/IUploadCallback;->afterUpload(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_3
    return-void
.end method
