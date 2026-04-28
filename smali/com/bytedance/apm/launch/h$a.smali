.class public Lcom/bytedance/apm/launch/h$a;
.super Ljava/lang/Object;
.source "LaunchPerfDataFetcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/launch/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:J

.field private b:J

.field private c:J

.field private d:J

.field private e:D

.field private f:J

.field private g:J

.field private h:D

.field private i:D

.field private j:D

.field private k:J

.field private l:J

.field private m:J

.field private n:J

.field private o:J

.field private p:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->a:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->b:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->c:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->d:J

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    iput-wide v2, p0, Lcom/bytedance/apm/launch/h$a;->e:D

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->f:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->g:J

    iput-wide v2, p0, Lcom/bytedance/apm/launch/h$a;->h:D

    iput-wide v2, p0, Lcom/bytedance/apm/launch/h$a;->i:D

    iput-wide v2, p0, Lcom/bytedance/apm/launch/h$a;->j:D

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->k:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->l:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->m:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->n:J

    iput-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->o:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/launch/h$a;->p:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/launch/h$a;D)D
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->h:D

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->f:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/launch/h$a;Ljava/util/List;)Ljava/util/List;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/launch/h$a;->p:Ljava/util/List;

    return-object p1
.end method

.method static synthetic b(Lcom/bytedance/apm/launch/h$a;D)D
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->i:D

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->g:J

    return-wide p1
.end method

.method static synthetic c(Lcom/bytedance/apm/launch/h$a;D)D
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->j:D

    return-wide p1
.end method

.method static synthetic c(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->m:J

    return-wide p1
.end method

.method static synthetic d(Lcom/bytedance/apm/launch/h$a;D)D
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->e:D

    return-wide p1
.end method

.method static synthetic d(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->n:J

    return-wide p1
.end method

.method static synthetic e(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->a:J

    return-wide p1
.end method

.method static synthetic f(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->b:J

    return-wide p1
.end method

.method static synthetic g(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->c:J

    return-wide p1
.end method

.method static synthetic h(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->d:J

    return-wide p1
.end method

.method static synthetic i(Lcom/bytedance/apm/launch/h$a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->o:J

    return-wide p1
.end method


# virtual methods
.method public getAllThreadCount()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->o:J

    return-wide v0
.end method

.method public getBinderTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->l:J

    return-wide v0
.end method

.method public getBlockGcCount()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->c:J

    return-wide v0
.end method

.method public getBlockGcTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->d:J

    return-wide v0
.end method

.method public getCpuTime()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->e:D

    return-wide v0
.end method

.method public getGcCount()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->a:J

    return-wide v0
.end method

.method public getGcTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->b:J

    return-wide v0
.end method

.method public getInVoluntarySwitches()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->g:J

    return-wide v0
.end method

.method public getIowaitTime()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->h:D

    return-wide v0
.end method

.method public getJavaThreadNameList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/launch/h$a;->p:Ljava/util/List;

    return-object v0
.end method

.method public getLockTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->k:J

    return-wide v0
.end method

.method public getMajorFault()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->n:J

    return-wide v0
.end method

.method public getMinorFault()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->m:J

    return-wide v0
.end method

.method public getRunnableTime()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->i:D

    return-wide v0
.end method

.method public getSleepTime()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->j:D

    return-wide v0
.end method

.method public getVoluntarySwitches()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/launch/h$a;->f:J

    return-wide v0
.end method

.method public setBinderTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->l:J

    return-void
.end method

.method public setLockTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/launch/h$a;->k:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LaunchTraceData{gcCount="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", gcTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockGcCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockGcTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", cpuTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->e:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", voluntarySwitches="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", inVoluntarySwitches="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", iowaitTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->h:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", runnableTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->i:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", sleepTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->j:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", minorFault="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->m:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", majorFault="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->n:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", allThreadCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->o:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", javaThreadNameList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/launch/h$a;->p:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", lockTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->k:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", binderTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/launch/h$a;->l:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
