.class Lcom/bytedance/ttgame/module/crash/CrashService$3;
.super Ljava/lang/Object;
.source "CrashService.java"

# interfaces
.implements Lcom/bytedance/crash/IScriptCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/ttgame/module/crash/CrashService;->setScriptStackCallback(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

.field final synthetic b:Lcom/bytedance/ttgame/module/crash/CrashService;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/module/crash/CrashService;Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$3;->b:Lcom/bytedance/ttgame/module/crash/CrashService;

    iput-object p2, p0, Lcom/bytedance/ttgame/module/crash/CrashService$3;->a:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getScriptStackWhenCrash()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService$3;->a:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

    invoke-interface {v0}, Lcom/bytedance/ttgame/module/crash/IScriptCallback;->getCrashReason()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$3;->a:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

    invoke-interface {v1}, Lcom/bytedance/ttgame/module/crash/IScriptCallback;->getCrashName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/ttgame/module/crash/CrashService$3;->a:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

    invoke-interface {v2}, Lcom/bytedance/ttgame/module/crash/IScriptCallback;->getCrashStack()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "crash_reason"

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "crash_name"

    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "crash_data"

    invoke-virtual {v3, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
