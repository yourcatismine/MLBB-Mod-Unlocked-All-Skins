.class public final Lcom/bytedance/gameprotect/t;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gameprotect/t$d;,
        Lcom/bytedance/gameprotect/t$b;,
        Lcom/bytedance/gameprotect/t$c;
    }
.end annotation


# instance fields
.field private final a:Ljava/util/ArrayList;

.field private b:Z

.field private c:Z

.field private d:I

.field private e:J

.field private f:I

.field private g:I

.field private h:I

.field private i:J

.field private j:Z

.field private k:I

.field private l:J

.field private m:I

.field private n:Z


# direct methods
.method private constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/t;->b:Z

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/t;->c:Z

    const/16 v2, 0x8

    iput v2, p0, Lcom/bytedance/gameprotect/t;->d:I

    const-wide/32 v2, 0x1b7740

    iput-wide v2, p0, Lcom/bytedance/gameprotect/t;->e:J

    iput v1, p0, Lcom/bytedance/gameprotect/t;->f:I

    iput v0, p0, Lcom/bytedance/gameprotect/t;->g:I

    iput v0, p0, Lcom/bytedance/gameprotect/t;->h:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/bytedance/gameprotect/t;->i:J

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/bytedance/gameprotect/t;->j:Z

    iput v3, p0, Lcom/bytedance/gameprotect/t;->k:I

    iput-wide v1, p0, Lcom/bytedance/gameprotect/t;->l:J

    iput v0, p0, Lcom/bytedance/gameprotect/t;->m:I

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/t;->n:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/gameprotect/t$a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gameprotect/t;-><init>()V

    return-void
.end method

.method private a(Landroid/view/MotionEvent;)V
    .locals 13

    iget v0, p0, Lcom/bytedance/gameprotect/t;->m:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/gameprotect/t;->m:I

    if-ne v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/gameprotect/t;->i:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    new-instance v12, Lcom/bytedance/gameprotect/t$b;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v6, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v7, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPressure()F

    move-result v10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v11

    move-object v2, v12

    move-object v3, p0

    invoke-direct/range {v2 .. v11}, Lcom/bytedance/gameprotect/t$b;-><init>(Lcom/bytedance/gameprotect/t;IIIIJFI)V

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget v0, p0, Lcom/bytedance/gameprotect/t;->m:I

    iget v1, p0, Lcom/bytedance/gameprotect/t;->f:I

    if-lt v0, v1, :cond_1

    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/t;->c(Landroid/view/MotionEvent;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private a(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    const-class v0, Landroid/view/View;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p3, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View$OnTouchListener;

    new-instance p4, Lcom/bytedance/gameprotect/t$c;

    invoke-direct {p4, p0, p3}, Lcom/bytedance/gameprotect/t$c;-><init>(Lcom/bytedance/gameprotect/t;Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p2, p1, p4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/gameprotect/t;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/t;->b(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static b()Lcom/bytedance/gameprotect/t;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/t$d;->b:Lcom/bytedance/gameprotect/t$d;

    invoke-static {v0}, Lcom/bytedance/gameprotect/t$d;->a(Lcom/bytedance/gameprotect/t$d;)Lcom/bytedance/gameprotect/t;

    move-result-object v0

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/gameprotect/t;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/t;->a(Landroid/view/MotionEvent;)V

    return-void
.end method

.method private b(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/gameprotect/t;->c:Z

    if-eqz v0, :cond_2

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/gameprotect/t;->j:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget v2, p0, Lcom/bytedance/gameprotect/t;->m:I

    iget v3, p0, Lcom/bytedance/gameprotect/t;->f:I

    if-ge v2, v3, :cond_1

    return v1

    :cond_1
    if-nez v0, :cond_2

    iget v0, p0, Lcom/bytedance/gameprotect/t;->k:I

    iget v2, p0, Lcom/bytedance/gameprotect/t;->d:I

    if-ge v0, v2, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/gameprotect/t;->l:J

    sub-long/2addr v2, v4

    iget-wide v4, p0, Lcom/bytedance/gameprotect/t;->e:J

    cmp-long p1, v2, v4

    if-lez p1, :cond_2

    iput-boolean v1, p0, Lcom/bytedance/gameprotect/t;->j:Z

    iget p1, p0, Lcom/bytedance/gameprotect/t;->k:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/bytedance/gameprotect/t;->k:I

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private c(Landroid/view/MotionEvent;)V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/t;->j:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/gameprotect/t;->l:J

    iput v0, p0, Lcom/bytedance/gameprotect/t;->m:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/gameprotect/t;->n:Z

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-boolean v1, p0, Lcom/bytedance/gameprotect/t;->n:Z

    const/4 v2, 0x1

    const-string v3, "result"

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/gameprotect/t;->n:Z

    const-string v1, "ok"

    goto :goto_0

    :cond_0
    const-string v1, "unOk"

    :goto_0
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/gameprotect/t;->b:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/gameprotect/t;->b:Z

    iput-boolean p8, p0, Lcom/bytedance/gameprotect/t;->c:Z

    if-lez p5, :cond_1

    iput p5, p0, Lcom/bytedance/gameprotect/t;->d:I

    :cond_1
    if-lez p6, :cond_2

    mul-int/lit8 p6, p6, 0x3c

    mul-int/lit16 p6, p6, 0x3e8

    int-to-long p5, p6

    iput-wide p5, p0, Lcom/bytedance/gameprotect/t;->e:J

    :cond_2
    if-lez p7, :cond_3

    const/4 p5, 0x7

    if-ge p7, p5, :cond_3

    mul-int/lit8 p7, p7, 0x32

    iput p7, p0, Lcom/bytedance/gameprotect/t;->f:I

    :cond_3
    invoke-static {}, Lcom/bytedance/gameprotect/c;->d()Landroid/util/DisplayMetrics;

    move-result-object p5

    if-eqz p5, :cond_4

    iget p6, p5, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p6, p0, Lcom/bytedance/gameprotect/t;->g:I

    iget p5, p5, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p5, p0, Lcom/bytedance/gameprotect/t;->h:I

    :cond_4
    invoke-static {p1}, Lcom/bytedance/gameprotect/c;->a(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/gameprotect/t;->a(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_5
    return v1
.end method

.method public c()Ljava/lang/Object;
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget v1, p0, Lcom/bytedance/gameprotect/t;->k:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "CollectTimes"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v1, p0, Lcom/bytedance/gameprotect/t;->i:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "FirstEventTime"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/bytedance/gameprotect/t;->g:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "WidthPixels"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/bytedance/gameprotect/t;->h:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "HeightPixels"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public d()Ljava/lang/Object;
    .locals 7

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/gameprotect/t$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "Action"

    :try_start_1
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->a()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v4, "X"

    :try_start_2
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->f()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v4, "Y"

    :try_start_3
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->g()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v4, "HistorySize"

    :try_start_4
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->d()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v4, "EventTime"

    :try_start_5
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->c()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    const-string v4, "DeviceId"

    :try_start_6
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->b()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-string v4, "Pressure"

    :try_start_7
    invoke-virtual {v2}, Lcom/bytedance/gameprotect/t$b;->e()F

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/bytedance/gameprotect/t;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw v0
.end method
