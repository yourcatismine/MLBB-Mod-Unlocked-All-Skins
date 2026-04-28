.class public final Lcom/bytedance/apm/config/b$a;
.super Ljava/lang/Object;
.source "ActivityLeakDetectConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/config/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private a:Z

.field private b:J

.field private c:Z

.field private d:Z

.field private e:Lcom/bytedance/apm/perf/memory/b;


# direct methods
.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/b$a;->a:Z

    const-wide/32 v1, 0xea60

    iput-wide v1, p0, Lcom/bytedance/apm/config/b$a;->b:J

    iput-boolean v0, p0, Lcom/bytedance/apm/config/b$a;->c:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/config/b$a;->d:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/config/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/config/b$a;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/config/b$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/b$a;->a:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/config/b$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/b$a;->b:J

    return-wide v0
.end method

.method static synthetic c(Lcom/bytedance/apm/config/b$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/b$a;->c:Z

    return p0
.end method

.method static synthetic d(Lcom/bytedance/apm/config/b$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/b$a;->d:Z

    return p0
.end method

.method static synthetic e(Lcom/bytedance/apm/config/b$a;)Lcom/bytedance/apm/perf/memory/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/b$a;->e:Lcom/bytedance/apm/perf/memory/b;

    return-object p0
.end method


# virtual methods
.method public activityLeakListener(Lcom/bytedance/apm/perf/memory/b;)Lcom/bytedance/apm/config/b$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/b$a;->e:Lcom/bytedance/apm/perf/memory/b;

    return-object p0
.end method

.method public build()Lcom/bytedance/apm/config/b;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/config/b;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/config/b;-><init>(Lcom/bytedance/apm/config/b$a;)V

    return-object v0
.end method

.method public gcDetectActivityLeak(Z)Lcom/bytedance/apm/config/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/b$a;->a:Z

    return-object p0
.end method

.method public reportActivityLeakEvent(Z)Lcom/bytedance/apm/config/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/b$a;->c:Z

    return-object p0
.end method

.method public unbindActivityLeakSwitch(Z)Lcom/bytedance/apm/config/b$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/b$a;->d:Z

    return-object p0
.end method

.method public waitDetectActivityTimeMs(J)Lcom/bytedance/apm/config/b$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/b$a;->b:J

    return-object p0
.end method
