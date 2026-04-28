.class public Lcom/bytedance/apm/launch/f;
.super Ljava/lang/Object;
.source "LaunchInitConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/launch/f$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:J

.field private g:J


# direct methods
.method public constructor <init>(ZZZJZJZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/apm/launch/f;->a:Z

    iput-boolean p2, p0, Lcom/bytedance/apm/launch/f;->b:Z

    iput-boolean p3, p0, Lcom/bytedance/apm/launch/f;->c:Z

    iput-wide p4, p0, Lcom/bytedance/apm/launch/f;->f:J

    iput-boolean p6, p0, Lcom/bytedance/apm/launch/f;->d:Z

    iput-wide p7, p0, Lcom/bytedance/apm/launch/f;->g:J

    iput-boolean p9, p0, Lcom/bytedance/apm/launch/f;->e:Z

    return-void
.end method


# virtual methods
.method public getMaxCollectTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/f;->f:J

    return-wide v0
.end method

.method public getSlowLaunchThreshold()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/f;->g:J

    return-wide v0
.end method

.method public isNeedCollectDeviceInfo()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/launch/f;->d:Z

    return v0
.end method

.method public isNeedCollectNetData()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/launch/f;->b:Z

    return v0
.end method

.method public isNeedCollectPerfData()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/launch/f;->a:Z

    return v0
.end method

.method public isNeedCollectSlowLaunchTrace()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/launch/f;->e:Z

    return v0
.end method

.method public isNeedCollectTimingTrace()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/launch/f;->c:Z

    return v0
.end method
