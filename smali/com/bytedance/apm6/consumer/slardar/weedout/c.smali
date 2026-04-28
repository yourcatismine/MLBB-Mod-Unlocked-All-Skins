.class public Lcom/bytedance/apm6/consumer/slardar/weedout/c;
.super Ljava/lang/Object;
.source "WeedOutManager.java"


# static fields
.field private static final a:J = 0xdbba00L

.field private static volatile b:Lcom/bytedance/apm6/consumer/slardar/weedout/c;


# instance fields
.field private c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/apm6/consumer/slardar/weedout/d;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/bytedance/apm6/consumer/slardar/weedout/b;

.field private e:I

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    invoke-direct {v0}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->b:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->c:Ljava/util/Set;

    const/16 v0, 0x50

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->e:I

    const/4 v0, 0x5

    iput v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->f:I

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->f:I

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->e:I

    return p0
.end method

.method static synthetic c(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->c:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm6/consumer/slardar/weedout/c;)Lcom/bytedance/apm6/consumer/slardar/weedout/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->d:Lcom/bytedance/apm6/consumer/slardar/weedout/b;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/weedout/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->b:Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized addStrategy(Lcom/bytedance/apm6/consumer/slardar/weedout/d;)V
    .locals 1

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->c:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public init()V
    .locals 8

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v7, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;

    const-wide/16 v3, 0x0

    const-wide/32 v5, 0xdbba00

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/apm6/consumer/slardar/weedout/c$1;-><init>(Lcom/bytedance/apm6/consumer/slardar/weedout/c;JJ)V

    invoke-virtual {v0, v7}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public declared-synchronized register(Lcom/bytedance/apm6/consumer/slardar/weedout/b;)V
    .locals 0

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->d:Lcom/bytedance/apm6/consumer/slardar/weedout/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setWeedOutConfig(II)V
    .locals 3

    if-lez p1, :cond_1

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->e:I

    iput p2, p0, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->f:I

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "weed out config:maxSizeMB:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " keepDays:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
