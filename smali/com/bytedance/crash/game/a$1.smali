.class final Lcom/bytedance/crash/game/a$1;
.super Ljava/lang/Object;
.source "GameCrash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/game/a;->reportError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/game/a$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/game/a$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/crash/game/a$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/game/a$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/crash/game/a$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/crash/game/a$1;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/crash/entity/b;->wrapGame(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/upload/f;->getInstance()Lcom/bytedance/crash/upload/f;

    move-result-object v1

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/upload/f;->uploadGame(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
