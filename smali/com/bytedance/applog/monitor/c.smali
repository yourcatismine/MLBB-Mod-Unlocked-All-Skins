.class public Lcom/bytedance/applog/monitor/c;
.super Ljava/lang/Object;
.source "Monitor.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/applog/monitor/c$b;,
        Lcom/bytedance/applog/monitor/c$c;,
        Lcom/bytedance/applog/monitor/c$a;
    }
.end annotation


# static fields
.field static final a:J = -0x1L

.field static final b:I

.field static final c:I = 0x1

.field static final d:I = 0x4

.field private static final e:I = 0x2

.field private static final f:I = 0x3

.field private static final g:I = 0x5

.field private static final h:J = 0x2710L

.field private static final i:J = 0x5265c00L

.field private static final j:Ljava/lang/String; = "Monitor"

.field private static final s:I = 0x3


# instance fields
.field private k:J

.field private l:Z

.field private final m:Landroid/os/Handler;

.field private volatile n:Lcom/bytedance/applog/monitor/b;

.field private o:Landroid/content/Context;

.field private p:[Ljava/util/HashMap;

.field private q:Lcom/bytedance/applog/monitor/e;

.field private final r:Ljava/lang/String;

.field private t:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/applog/monitor/c$a;->values()[Lcom/bytedance/applog/monitor/c$a;

    move-result-object v0

    array-length v0, v0

    sput v0, Lcom/bytedance/applog/monitor/c;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/bytedance/applog/monitor/b;)V
    .locals 1

    const-string v0, "bdtracker_"

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/applog/monitor/c;-><init>(Landroid/os/Looper;Lcom/bytedance/applog/monitor/b;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/bytedance/applog/monitor/b;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/bytedance/applog/monitor/c;->b:I

    new-array v0, v0, [Ljava/util/HashMap;

    iput-object v0, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c;->t:J

    iput-object p3, p0, Lcom/bytedance/applog/monitor/c;->r:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/applog/monitor/c;->n:Lcom/bytedance/applog/monitor/b;

    if-nez p1, :cond_0

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "bd_monitor_wt"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    :cond_0
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    return-void
.end method

.method private a()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    if-nez v0, :cond_1

    new-instance v0, Lcom/bytedance/applog/monitor/e;

    iget-object v1, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/applog/monitor/c;->r:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/applog/monitor/e;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    invoke-virtual {v0}, Lcom/bytedance/applog/monitor/e;->b()Lcom/bytedance/applog/monitor/e$a;

    move-result-object v0

    iget-object v1, v0, Lcom/bytedance/applog/monitor/e$a;->b:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/bytedance/applog/monitor/g;->a(Ljava/util/List;)[Ljava/util/HashMap;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [[Ljava/util/HashMap;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    iget-object v3, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    aput-object v3, v2, v1

    invoke-static {v2}, Lcom/bytedance/applog/monitor/g;->a([[Ljava/util/HashMap;)[Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    iget-wide v0, v0, Lcom/bytedance/applog/monitor/e$a;->a:J

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c;->k:J

    invoke-direct {p0}, Lcom/bytedance/applog/monitor/c;->b()V

    return-void
.end method

.method private a(ILjava/util/HashMap;Landroid/os/Message;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/applog/monitor/c$b;",
            ">;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    invoke-static {p1}, Lcom/bytedance/applog/monitor/c$c;->getStateById(I)Lcom/bytedance/applog/monitor/c$c;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/applog/monitor/c$c;->getTodayState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v0

    invoke-static {p1}, Lcom/bytedance/applog/monitor/c$c;->getOldState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object p1

    if-eqz v0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/applog/monitor/c$b;

    if-nez p1, :cond_0

    new-instance p1, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {p1}, Lcom/bytedance/applog/monitor/c$b;-><init>()V

    :cond_0
    iget-wide v1, p1, Lcom/bytedance/applog/monitor/c$b;->c:J

    invoke-static {v1, v2}, Lcom/bytedance/applog/monitor/f;->isToday(J)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/bytedance/applog/monitor/c;->f()V

    new-instance p1, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {p1}, Lcom/bytedance/applog/monitor/c$b;-><init>()V

    :cond_1
    iget v1, p3, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    iget v1, p1, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget-object p3, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    add-int/2addr v1, p3

    iput v1, p1, Lcom/bytedance/applog/monitor/c$b;->a:I

    const-wide/16 v1, -0x1

    iput-wide v1, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    goto :goto_0

    :cond_2
    iget v1, p3, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    iget-wide v1, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    iget-object p3, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    add-long/2addr v1, v3

    iput-wide v1, p1, Lcom/bytedance/applog/monitor/c$b;->b:J

    iget p3, p1, Lcom/bytedance/applog/monitor/c$b;->a:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p1, Lcom/bytedance/applog/monitor/c$b;->a:I

    :cond_3
    :goto_0
    invoke-virtual {v0}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    return-void
.end method

.method private a(Landroid/os/Message;Z)V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    const/4 v1, 0x1

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/applog/monitor/c;->l:Z

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/bytedance/applog/monitor/c;->l:Z

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    const-wide/16 v3, 0x2710

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    iget-object v4, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    aget-object v4, v4, v0

    if-nez v4, :cond_1

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4, v2}, Ljava/util/HashMap;-><init>(I)V

    iget-object v2, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    aput-object v4, v2, v0

    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/applog/monitor/c$b;

    if-nez v0, :cond_2

    new-instance v0, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {v0}, Lcom/bytedance/applog/monitor/c$b;-><init>()V

    :cond_2
    if-nez p2, :cond_3

    invoke-direct {p0, v3, v4, p1}, Lcom/bytedance/applog/monitor/c;->a(ILjava/util/HashMap;Landroid/os/Message;)V

    :cond_3
    iget p2, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-ne p2, v2, :cond_4

    iget p2, v0, Lcom/bytedance/applog/monitor/c$b;->a:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p2, p1

    iput p2, v0, Lcom/bytedance/applog/monitor/c$b;->a:I

    const-wide/16 p1, -0x1

    iput-wide p1, v0, Lcom/bytedance/applog/monitor/c$b;->b:J

    goto :goto_0

    :cond_4
    iget p2, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-ne p2, v2, :cond_5

    iget-wide v5, v0, Lcom/bytedance/applog/monitor/c$b;->b:J

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    add-long/2addr v5, p1

    iput-wide v5, v0, Lcom/bytedance/applog/monitor/c$b;->b:J

    iget p1, v0, Lcom/bytedance/applog/monitor/c$b;->a:I

    add-int/2addr p1, v1

    iput p1, v0, Lcom/bytedance/applog/monitor/c$b;->a:I

    :cond_5
    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v4, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private b()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/bytedance/applog/monitor/c;->r:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "monitor"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "monitor_install_time3"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/bytedance/applog/monitor/c;->t:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v6, v4, v2

    if-lez v6, :cond_1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/applog/monitor/c;->t:J

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-wide v2, p0, Lcom/bytedance/applog/monitor/c;->t:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadInstallTimeOrSaveNow[:296]: mInstallTime = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/bytedance/applog/monitor/c;->t:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Monitor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private c()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/applog/monitor/c;->k:J

    sub-long v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/32 v4, 0x5265c00

    cmp-long v6, v2, v4

    if-ltz v6, :cond_1

    invoke-direct {p0}, Lcom/bytedance/applog/monitor/c;->e()Z

    move-result v2

    if-eqz v2, :cond_1

    iput-wide v0, p0, Lcom/bytedance/applog/monitor/c;->k:J

    sget v0, Lcom/bytedance/applog/monitor/c;->b:I

    new-array v0, v0, [Ljava/util/HashMap;

    iput-object v0, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/applog/monitor/c;->l:Z

    invoke-direct {p0}, Lcom/bytedance/applog/monitor/c;->d()V

    return-void
.end method

.method private d()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/applog/monitor/e;

    iget-object v1, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/applog/monitor/c;->r:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/applog/monitor/e;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    invoke-virtual {v0}, Lcom/bytedance/applog/monitor/e;->a()V

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->q:Lcom/bytedance/applog/monitor/e;

    iget-wide v1, p0, Lcom/bytedance/applog/monitor/c;->k:J

    iget-object v3, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    invoke-static {v3}, Lcom/bytedance/applog/monitor/g;->a([Ljava/util/HashMap;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/applog/monitor/e;->a(JLjava/util/List;)V

    return-void
.end method

.method private e()Z
    .locals 3

    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    invoke-static {v0}, Lcom/bytedance/applog/monitor/g;->b([Ljava/util/HashMap;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/applog/monitor/c;->n:Lcom/bytedance/applog/monitor/b;

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[report]: reportDataLists:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Monitor"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/bytedance/applog/monitor/c;->n:Lcom/bytedance/applog/monitor/b;

    invoke-interface {v1, v0}, Lcom/bytedance/applog/monitor/b;->onUpload(Ljava/util/List;)Z

    move-result v0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private f()V
    .locals 14

    invoke-static {}, Lcom/bytedance/applog/monitor/c$a;->values()[Lcom/bytedance/applog/monitor/c$a;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Lcom/bytedance/applog/monitor/c$c;

    sget-object v3, Lcom/bytedance/applog/monitor/c$c;->init:Lcom/bytedance/applog/monitor/c$c;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    sget-object v5, Lcom/bytedance/applog/monitor/c$c;->success:Lcom/bytedance/applog/monitor/c$c;

    aput-object v5, v2, v3

    array-length v3, v0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v0, v5

    iget-object v7, p0, Lcom/bytedance/applog/monitor/c;->p:[Ljava/util/HashMap;

    invoke-virtual {v6}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result v6

    aget-object v6, v7, v6

    if-eqz v6, :cond_2

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v1, :cond_2

    aget-object v8, v2, v7

    invoke-static {v8}, Lcom/bytedance/applog/monitor/c$c;->getTodayState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v9

    invoke-static {v8}, Lcom/bytedance/applog/monitor/c$c;->getOldState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v8

    if-eqz v9, :cond_1

    if-nez v8, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v9}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/bytedance/applog/monitor/c$b;

    invoke-virtual {v8}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/bytedance/applog/monitor/c$b;

    if-eqz v10, :cond_1

    iget-wide v12, v10, Lcom/bytedance/applog/monitor/c$b;->c:J

    invoke-static {v12, v13}, Lcom/bytedance/applog/monitor/f;->isToday(J)Z

    move-result v12

    if-nez v12, :cond_1

    invoke-static {v10, v11}, Lcom/bytedance/applog/monitor/g;->a(Lcom/bytedance/applog/monitor/c$b;Lcom/bytedance/applog/monitor/c$b;)Lcom/bytedance/applog/monitor/c$b;

    move-result-object v10

    invoke-virtual {v8}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Lcom/bytedance/applog/monitor/c$b;

    invoke-direct {v8}, Lcom/bytedance/applog/monitor/c$b;-><init>()V

    invoke-virtual {v9}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_2

    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/bytedance/applog/monitor/c;->a(Landroid/os/Message;Z)V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/applog/monitor/c;->c()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/applog/monitor/c;->a(Landroid/os/Message;Z)V

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/applog/monitor/c;->a()V

    :goto_0
    return v1
.end method

.method public record(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/bytedance/applog/monitor/c;->recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V

    return-void
.end method

.method public recordCount(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;I)V
    .locals 2

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-gtz p3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result p1

    invoke-virtual {p2}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_1
    :goto_0
    return-void
.end method

.method public recordCountWithTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;IJ)V
    .locals 6

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    if-gtz p3, :cond_0

    goto/16 :goto_1

    :cond_0
    const-wide/16 v0, 0x0

    const/4 v2, 0x5

    cmp-long v3, p4, v0

    if-lez v3, :cond_1

    iget-wide v3, p0, Lcom/bytedance/applog/monitor/c;->t:J

    cmp-long v5, p4, v3

    if-gez v5, :cond_1

    invoke-static {p2}, Lcom/bytedance/applog/monitor/c$c;->getDropState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object p2, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result p1

    invoke-virtual {v3}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, v2, p1, p4, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :cond_1
    cmp-long v3, p4, v0

    if-lez v3, :cond_2

    invoke-static {p4, p5}, Lcom/bytedance/applog/monitor/f;->isToday(J)Z

    move-result p4

    if-nez p4, :cond_2

    invoke-static {p2}, Lcom/bytedance/applog/monitor/c$c;->getOldState(Lcom/bytedance/applog/monitor/c$c;)Lcom/bytedance/applog/monitor/c$c;

    move-result-object p4

    if-eqz p4, :cond_2

    iget-object p5, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result v0

    invoke-virtual {p4}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p5, v2, v0, p4, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p4

    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    const/4 p4, 0x1

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    :goto_0
    if-eqz p4, :cond_3

    iget-object p4, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result p1

    invoke-virtual {p2}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p4, v2, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1

    :cond_3
    iget-object p4, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result p1

    invoke-virtual {p2}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 p5, 0x2

    invoke-virtual {p4, p5, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_4
    :goto_1
    return-void
.end method

.method public recordTime(Lcom/bytedance/applog/monitor/c$a;Lcom/bytedance/applog/monitor/c$c;J)V
    .locals 3

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-gtz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    invoke-virtual {p1}, Lcom/bytedance/applog/monitor/c$a;->ordinal()I

    move-result p1

    invoke-virtual {p2}, Lcom/bytedance/applog/monitor/c$c;->ordinal()I

    move-result p2

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const/4 p4, 0x3

    invoke-virtual {v0, p4, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/bytedance/applog/monitor/c;->o:Landroid/content/Context;

    iget-object p1, p0, Lcom/bytedance/applog/monitor/c;->m:Landroid/os/Handler;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public setMonitorUploader(Lcom/bytedance/applog/monitor/b;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/applog/monitor/c;->n:Lcom/bytedance/applog/monitor/b;

    return-void
.end method
