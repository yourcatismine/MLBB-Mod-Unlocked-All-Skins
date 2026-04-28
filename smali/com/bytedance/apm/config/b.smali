.class public Lcom/bytedance/apm/config/b;
.super Ljava/lang/Object;
.source "ActivityLeakDetectConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/config/b$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:J

.field private c:Z

.field private d:Z

.field private e:Lcom/bytedance/apm/perf/memory/b;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/config/b$a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bytedance/apm/config/b$a;->a(Lcom/bytedance/apm/config/b$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/b;->a:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/b$a;->b(Lcom/bytedance/apm/config/b$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/b;->b:J

    invoke-static {p1}, Lcom/bytedance/apm/config/b$a;->c(Lcom/bytedance/apm/config/b$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/b;->c:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/b$a;->d(Lcom/bytedance/apm/config/b$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/b;->d:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/b$a;->e(Lcom/bytedance/apm/config/b$a;)Lcom/bytedance/apm/perf/memory/b;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/config/b;->e:Lcom/bytedance/apm/perf/memory/b;

    return-void
.end method

.method public static builder()Lcom/bytedance/apm/config/b$a;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/config/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/config/b$a;-><init>(Lcom/bytedance/apm/config/b$1;)V

    return-object v0
.end method


# virtual methods
.method public getActivityLeakListener()Lcom/bytedance/apm/perf/memory/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/b;->e:Lcom/bytedance/apm/perf/memory/b;

    return-object v0
.end method

.method public getWaitDetectActivityTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/b;->b:J

    return-wide v0
.end method

.method public isGcDetect()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/b;->a:Z

    return v0
.end method

.method public isReportActivityLeakEvent()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/b;->c:Z

    return v0
.end method

.method public isUnbindActivityLeak()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/b;->d:Z

    return v0
.end method
