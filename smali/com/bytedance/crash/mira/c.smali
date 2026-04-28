.class public Lcom/bytedance/crash/mira/c;
.super Ljava/lang/Object;
.source "NpthMiraApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/mira/c$a;,
        Lcom/bytedance/crash/mira/c$b;,
        Lcom/bytedance/crash/mira/c$c;
    }
.end annotation


# static fields
.field static a:Lcom/bytedance/crash/mira/c$a;

.field private static b:Lcom/bytedance/crash/mira/c$c;

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(Lcom/bytedance/crash/mira/c$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/mira/c;->a:Lcom/bytedance/crash/mira/c$a;

    return-void
.end method

.method public static getPluginInfo()Lorg/json/JSONArray;
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/mira/c;->b:Lcom/bytedance/crash/mira/c$c;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Lcom/bytedance/crash/mira/c$c;->getPluginInfo()Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method public static miraInited()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/mira/c;->c:Z

    return v0
.end method

.method public static registerMiraCallback(Lcom/bytedance/crash/mira/c$b;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/mira/c;->a:Lcom/bytedance/crash/mira/c$a;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p0}, Lcom/bytedance/crash/mira/c$a;->setMiraCallbackImpl(Lcom/bytedance/crash/mira/c$b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static setMiraInited()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/mira/c;->c:Z

    return-void
.end method

.method public static setPluginInfoCallback(Lcom/bytedance/crash/mira/c$c;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/mira/c;->b:Lcom/bytedance/crash/mira/c$c;

    return-void
.end method
