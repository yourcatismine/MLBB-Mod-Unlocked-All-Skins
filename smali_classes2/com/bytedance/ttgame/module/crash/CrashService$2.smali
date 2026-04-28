.class Lcom/bytedance/ttgame/module/crash/CrashService$2;
.super Ljava/lang/Object;
.source "CrashService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/ttgame/module/crash/CrashService;->reportCrash(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/util/Map;

.field final synthetic e:Ljava/util/Map;

.field final synthetic f:Lcom/bytedance/ttgame/module/crash/CrashService;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/module/crash/CrashService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->f:Lcom/bytedance/ttgame/module/crash/CrashService;

    iput-object p2, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->d:Ljava/util/Map;

    iput-object p6, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->e:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/crash/entity/b;->wrapGame(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->d:Ljava/util/Map;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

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

    iget-object v3, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->d:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->e:Ljava/util/Map;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/ttgame/module/crash/CrashService$2;->e:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v1

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/upload/f;->uploadGame(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method
