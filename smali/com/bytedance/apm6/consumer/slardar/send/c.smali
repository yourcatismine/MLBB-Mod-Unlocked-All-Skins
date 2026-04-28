.class public Lcom/bytedance/apm6/consumer/slardar/send/c;
.super Ljava/lang/Object;
.source "LogReportController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/consumer/slardar/send/c$a;
    }
.end annotation


# static fields
.field private static final a:I = 0xf

.field private static final b:I = 0x3e8

.field private static final c:I = 0xea60

.field private static final d:I = 0x493e0

.field private static final e:I = 0xdbba0

.field private static final f:I = 0x1b7740

.field private static final g:I = 0x7530

.field private static final h:I = 0xea60

.field private static final i:I = 0x1d4c0

.field private static final j:I = 0x3a980

.field private static final k:I = 0x493e0

.field private static final l:J = 0x1d4c0L

.field private static final m:J = 0x493e0L

.field private static final n:J = 0x927c0L

.field private static final o:J = 0x1b7740L

.field private static final p:J = 0x36ee80L

.field private static final q:[J


# instance fields
.field private A:Ljava/util/concurrent/atomic/AtomicLong;

.field private B:Ljava/util/concurrent/atomic/AtomicLong;

.field private C:Lcom/bytedance/apm6/consumer/slardar/config/a;

.field private volatile D:Z

.field private volatile r:I

.field private volatile s:I

.field private volatile t:I

.field private volatile u:I

.field private volatile v:I

.field private w:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private x:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x5

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/send/c;->q:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x1d4c0
        0x493e0
        0x927c0
        0x1b7740
        0x36ee80
    .end array-data
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->z:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->w:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->x:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->y:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->A:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->B:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/consumer/slardar/send/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/c$a;->a:Lcom/bytedance/apm6/consumer/slardar/send/c;

    return-object v0
.end method

.method private l()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->z:Z

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->A:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method private m()J
    .locals 5

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    iget v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    :goto_0
    int-to-long v0, v0

    iget v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->v:I

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->v:I

    int-to-long v0, v0

    :goto_1
    return-wide v0
.end method


# virtual methods
.method a(I)J
    .locals 3

    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/send/c;->q:[J

    array-length v1, v0

    if-lt p1, v1, :cond_1

    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    aget-wide v1, v0, p1

    return-wide v1

    :cond_1
    aget-wide v1, v0, p1

    return-wide v1
.end method

.method a()V
    .locals 3

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    const v0, 0x493e0

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    const/4 v2, 0x2

    if-ne v0, v1, :cond_1

    iput v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    const v0, 0xdbba0

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    const v1, 0x1b7740

    if-ne v0, v2, :cond_2

    const/4 v0, 0x3

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    iput v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    iput v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    :goto_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "longBackOff:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " netFailCount:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->l()V

    return-void
.end method

.method a(J)V
    .locals 2

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    long-to-int p2, p1

    iput p2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->v:I

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->l()V

    return-void
.end method

.method b()V
    .locals 3

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const/16 v0, 0x7530

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const/4 v2, 0x2

    if-ne v0, v1, :cond_1

    iput v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const v0, 0xea60

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const/4 v1, 0x3

    if-ne v0, v2, :cond_2

    iput v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const v0, 0x1d4c0

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    if-ne v0, v1, :cond_3

    const/4 v0, 0x4

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const v0, 0x3a980

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    goto :goto_0

    :cond_3
    const/4 v0, 0x5

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    const v0, 0x493e0

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    :goto_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "shortStopInterval:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " shortFailCount:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->l()V

    return-void
.end method

.method c()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->z:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->D:Z

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->r:I

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->s:I

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->t:I

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->u:I

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->v:I

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->B:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->A:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method d()Z
    .locals 6

    iget-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->z:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->A:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->m()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method e()V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->a()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->D:Z

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->B:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method f()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->D:Z

    return-void
.end method

.method g()Z
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->D:Z

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->B:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/c;->m()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->D:Z

    return v0
.end method

.method h()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getReportUrlList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getReportUrlList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->w:Ljava/util/List;

    return-object v0
.end method

.method i()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getTraceReportUrl()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getTraceReportUrl()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->x:Ljava/util/List;

    return-object v0
.end method

.method j()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getExceptionUrl()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getExceptionUrl()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->y:Ljava/util/List;

    return-object v0
.end method

.method k()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/config/a;->isEncrypt()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public setDefaultExceptionUrlList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->y:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setDefaultReportUrlList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->w:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->w:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setTraceReportUrlList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/apm6/util/g;->isEmpty(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->x:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->x:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public updateConfig(Lcom/bytedance/apm6/consumer/slardar/config/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/c;->C:Lcom/bytedance/apm6/consumer/slardar/config/a;

    return-void
.end method
