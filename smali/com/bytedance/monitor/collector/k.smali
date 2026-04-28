.class public Lcom/bytedance/monitor/collector/k;
.super Ljava/lang/Object;
.source "LooperMonitorUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/k$b;,
        Lcom/bytedance/monitor/collector/k$a;
    }
.end annotation


# static fields
.field private static a:Landroid/os/Handler;

.field private static b:Landroid/os/Handler;

.field private static c:Lcom/bytedance/monitor/collector/k$b;

.field private static d:Lcom/bytedance/monitor/collector/k$a;

.field public static mainMessages:Landroid/os/Message;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/monitor/collector/k$b;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/k$b;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/collector/k;->c:Lcom/bytedance/monitor/collector/k$b;

    new-instance v0, Lcom/bytedance/monitor/collector/k$a;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/k$a;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/collector/k;->d:Lcom/bytedance/monitor/collector/k$a;

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/k;->mainMessages:Landroid/os/Message;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/k;->b:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic b()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/k;->a:Landroid/os/Handler;

    return-object v0
.end method

.method public static init()V
    .locals 8

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentActivityThread"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v4, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v4, "mH"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    sput-object v4, Lcom/bytedance/monitor/collector/k;->a:Landroid/os/Handler;

    invoke-static {v0}, Lcom/bytedance/monitor/util/unsafe/b;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    sget-object v0, Lcom/bytedance/monitor/collector/k;->c:Lcom/bytedance/monitor/collector/k$b;

    invoke-static {v1, v4, v5, v0}, Lcom/bytedance/monitor/util/unsafe/b;->putObject(Ljava/lang/Object;JLjava/lang/Object;)J

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v4, Ljava/lang/Class;

    const-string v5, "getDeclaredField"

    new-array v6, v3, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v2

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    const-string v6, "mHandler"

    aput-object v6, v5, v2

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    sput-object v5, Lcom/bytedance/monitor/collector/k;->b:Landroid/os/Handler;

    invoke-static {v1}, Lcom/bytedance/monitor/util/unsafe/b;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    sget-object v1, Lcom/bytedance/monitor/collector/k;->d:Lcom/bytedance/monitor/collector/k$a;

    invoke-static {v0, v5, v6, v1}, Lcom/bytedance/monitor/util/unsafe/b;->putObject(Ljava/lang/Object;JLjava/lang/Object;)J

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v5, v3, [Ljava/lang/Object;

    const-string v6, "mQueue"

    aput-object v6, v5, v2

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/MessageQueue;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v5, v3, [Ljava/lang/Object;

    const-string v6, "mMessages"

    aput-object v6, v5, v2

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Field;

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    sput-object v0, Lcom/bytedance/monitor/collector/k;->mainMessages:Landroid/os/Message;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/services/apm/api/b;->getEnsureImpl()Lcom/bytedance/services/apm/api/IEnsure;

    move-result-object v1

    const-string v2, "LooperMonitorUtil init error"

    invoke-interface {v1, v0, v2}, Lcom/bytedance/services/apm/api/IEnsure;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
