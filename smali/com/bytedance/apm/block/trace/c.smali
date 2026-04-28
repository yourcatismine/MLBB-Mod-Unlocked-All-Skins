.class public Lcom/bytedance/apm/block/trace/c;
.super Lcom/bytedance/apm/block/trace/a;
.source "FrameTracer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/block/trace/c$a;,
        Lcom/bytedance/apm/block/trace/c$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "FrameTracer"


# instance fields
.field private final b:J

.field private final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/apm/trace/fps/RealFpsTracer;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/block/trace/c$b;",
            ">;"
        }
    .end annotation
.end field

.field private e:Lcom/bytedance/apm/block/trace/c$a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/block/trace/a;-><init>()V

    const-wide/16 v0, 0x2710

    iput-wide v0, p0, Lcom/bytedance/apm/block/trace/c;->b:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/c;->c:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/c;->d:Ljava/util/HashMap;

    new-instance v0, Lcom/bytedance/apm/block/trace/c$a;

    invoke-direct {v0}, Lcom/bytedance/apm/block/trace/c$a;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/c;->e:Lcom/bytedance/apm/block/trace/c$a;

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/block/trace/g;->setFullFpsTracer(Z)V

    invoke-static {v1}, Lcom/bytedance/apm/trace/fps/FpsTracer;->setFullFpsTracer(Z)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/c;)Lcom/bytedance/apm/block/trace/c$a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/c;->e:Lcom/bytedance/apm/block/trace/c$a;

    return-object p0
.end method

.method private a(Ljava/lang/String;JJ)V
    .locals 2

    sub-long v0, p4, p2

    long-to-int v1, v0

    if-gtz v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/c;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/block/trace/c$b;

    if-nez v0, :cond_1

    new-instance v0, Lcom/bytedance/apm/block/trace/c$b;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/apm/block/trace/c$b;-><init>(Lcom/bytedance/apm/block/trace/c;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/c;->d:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/bytedance/apm/block/trace/c$b;->a(JJ)V

    iget-wide p2, v0, Lcom/bytedance/apm/block/trace/c$b;->b:J

    const-wide/16 p4, 0x2710

    cmp-long v1, p2, p4

    if-ltz v1, :cond_2

    iget-object p2, p0, Lcom/bytedance/apm/block/trace/c;->d:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/trace/c$b;->a()V

    :cond_2
    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/block/trace/c;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/c;->c:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public addFpsTracer(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    new-instance v1, Lcom/bytedance/apm/block/trace/c$2;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/block/trace/c$2;-><init>(Lcom/bytedance/apm/block/trace/c;Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public doBlock(JZ)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    new-instance v1, Lcom/bytedance/apm/block/trace/c$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/bytedance/apm/block/trace/c$1;-><init>(Lcom/bytedance/apm/block/trace/c;JZ)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public doFrame(Ljava/lang/String;JJ)V
    .locals 1

    invoke-super/range {p0 .. p5}, Lcom/bytedance/apm/block/trace/a;->doFrame(Ljava/lang/String;JJ)V

    invoke-direct/range {p0 .. p5}, Lcom/bytedance/apm/block/trace/c;->a(Ljava/lang/String;JJ)V

    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/c;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->doDropCompute(JJ)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeFpsTracer(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    new-instance v1, Lcom/bytedance/apm/block/trace/c$3;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/apm/block/trace/c$3;-><init>(Lcom/bytedance/apm/block/trace/c;Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
