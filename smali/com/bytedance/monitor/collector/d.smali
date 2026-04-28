.class public Lcom/bytedance/monitor/collector/d;
.super Ljava/lang/Object;
.source "DoFrameBooster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/d$a;
    }
.end annotation


# static fields
.field public static final SEND_AFTER_CURRENT:I = 0x1

.field public static final SEND_AT_FRONT:I = 0x0

.field private static final a:Ljava/lang/String; = "doFrameBooster"

.field private static volatile b:Z

.field private static c:Landroid/os/Handler;

.field private static final d:Lcom/bytedance/monitor/collector/d$a;

.field private static e:Ljava/lang/Object;

.field private static volatile f:Z

.field private static g:I

.field private static h:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/monitor/collector/d$a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/monitor/collector/d$a;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/bytedance/monitor/collector/d;->d:Lcom/bytedance/monitor/collector/d$a;

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/monitor/collector/d;->e:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/monitor/collector/d;->f:Z

    sput v0, Lcom/bytedance/monitor/collector/d;->g:I

    const/4 v0, 0x1

    sput v0, Lcom/bytedance/monitor/collector/d;->h:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/d;->c:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic b()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/d;->e:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic c()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/monitor/collector/d;->f:Z

    return v0
.end method

.method static synthetic d()I
    .locals 1

    sget v0, Lcom/bytedance/monitor/collector/d;->h:I

    return v0
.end method

.method static synthetic e()I
    .locals 1

    sget v0, Lcom/bytedance/monitor/collector/d;->g:I

    return v0
.end method

.method public static declared-synchronized init()V
    .locals 2

    const-class v0, Lcom/bytedance/monitor/collector/d;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/monitor/collector/d;->init(Landroid/view/Choreographer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized init(Landroid/view/Choreographer;)V
    .locals 4

    const-class v0, Lcom/bytedance/monitor/collector/d;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/d;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    const-string v1, "mHandler"

    invoke-static {p0, v1}, Lcom/bytedance/monitor/collector/service/a;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    sput-object v1, Lcom/bytedance/monitor/collector/d;->c:Landroid/os/Handler;

    const-string v1, "mDisplayEventReceiver"

    invoke-static {p0, v1}, Lcom/bytedance/monitor/collector/service/a;->readField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/collector/d;->e:Ljava/lang/Object;

    const-class v1, Landroid/view/Choreographer;

    const-string v2, "mHandler"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/collector/service/a;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/monitor/util/unsafe/b;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v1

    sget-object v3, Lcom/bytedance/monitor/collector/d;->d:Lcom/bytedance/monitor/collector/d$a;

    invoke-static {p0, v1, v2, v3}, Lcom/bytedance/monitor/util/unsafe/b;->putObject(Ljava/lang/Object;JLjava/lang/Object;)J

    const-string p0, "doFrameBooster"

    const-string v1, "hack Choreographer Success"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/monitor/collector/d;->b:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_2
    const-string v1, "doFrameBooster"

    const-string v2, "hack Choreographer Error"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setMessageGap(I)V
    .locals 0

    sput p0, Lcom/bytedance/monitor/collector/d;->g:I

    return-void
.end method

.method public static setNeedHook(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/monitor/collector/d;->f:Z

    return-void
.end method

.method public static setRunMode(I)V
    .locals 0

    sput p0, Lcom/bytedance/monitor/collector/d;->h:I

    return-void
.end method
