.class final Lcom/bytedance/apm/launch/evil/c$2;
.super Ljava/lang/Object;
.source "LaunchLockDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/launch/evil/c;->reportLockInfoAfterOneMin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/apm/launch/evil/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bytedance/apm/launch/evil/c;->a(Z)Z

    new-instance v1, Lcom/bytedance/apm/launch/evil/c$2$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/launch/evil/c$2$1;-><init>(Lcom/bytedance/apm/launch/evil/c$2;)V

    const-string v2, "is_launch_lock_one_min"

    invoke-static {v1, v0, v2}, Lcom/bytedance/apm/launch/evil/c;->reportLockInfo(Lcom/bytedance/apm/trace/f$a;ZLjava/lang/String;)V

    return-void
.end method
