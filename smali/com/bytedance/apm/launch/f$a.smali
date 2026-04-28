.class public Lcom/bytedance/apm/launch/f$a;
.super Ljava/lang/Object;
.source "LaunchInitConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/launch/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:J = 0x3e8L


# instance fields
.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:J

.field private h:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->b:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->c:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->d:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->e:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->f:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/launch/f$a;->g:J

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lcom/bytedance/apm/launch/f$a;->h:J

    return-void
.end method


# virtual methods
.method public build()Lcom/bytedance/apm/launch/f;
    .locals 11

    new-instance v10, Lcom/bytedance/apm/launch/f;

    iget-boolean v1, p0, Lcom/bytedance/apm/launch/f$a;->b:Z

    iget-boolean v2, p0, Lcom/bytedance/apm/launch/f$a;->c:Z

    iget-boolean v3, p0, Lcom/bytedance/apm/launch/f$a;->d:Z

    iget-wide v4, p0, Lcom/bytedance/apm/launch/f$a;->g:J

    iget-boolean v6, p0, Lcom/bytedance/apm/launch/f$a;->e:Z

    iget-wide v7, p0, Lcom/bytedance/apm/launch/f$a;->h:J

    iget-boolean v9, p0, Lcom/bytedance/apm/launch/f$a;->f:Z

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/apm/launch/f;-><init>(ZZZJZJZ)V

    return-object v10
.end method

.method public collectDeviceInfo()Lcom/bytedance/apm/launch/f$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->e:Z

    return-object p0
.end method

.method public collectNetData()Lcom/bytedance/apm/launch/f$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->c:Z

    return-object p0
.end method

.method public collectPerfData()Lcom/bytedance/apm/launch/f$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->b:Z

    return-object p0
.end method

.method public collectSlowLaunchTrace()Lcom/bytedance/apm/launch/f$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->f:Z

    return-object p0
.end method

.method public collectTimingTrace()Lcom/bytedance/apm/launch/f$a;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/launch/f$a;->d:Z

    return-object p0
.end method

.method public setMaxCollectTimeMs(J)Lcom/bytedance/apm/launch/f$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/f$a;->g:J

    return-object p0
.end method

.method public setSlowLaunchThreshold(J)Lcom/bytedance/apm/launch/f$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/f$a;->h:J

    return-object p0
.end method
