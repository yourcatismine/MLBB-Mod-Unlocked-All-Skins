.class public Lcom/ss/android/agilelogger/a;
.super Ljava/lang/Object;
.source "ALog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/android/agilelogger/a$b;,
        Lcom/ss/android/agilelogger/a$a;
    }
.end annotation


# static fields
.field private static a:I = 0x3

.field private static volatile b:Z = false

.field private static volatile c:Ljava/util/Set; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile d:Z = false

.field private static volatile e:Lcom/ss/android/agilelogger/d; = null

.field private static volatile f:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ss/android/agilelogger/INativeFuncAddrCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static g:Ljava/util/concurrent/ScheduledExecutorService; = null

.field private static h:Lcom/bytedance/android/alog/Alog; = null

.field private static i:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/bytedance/android/alog/Alog;",
            ">;>;"
        }
    .end annotation
.end field

.field private static j:Landroid/os/HandlerThread; = null

.field private static k:Landroid/os/Handler; = null

.field private static l:J = 0x0L

.field private static final m:I = 0x1

.field private static final n:I = 0x2

.field private static o:Z

.field private static p:Ljava/lang/Object;

.field public static sConfig:Lcom/ss/android/agilelogger/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ss/android/agilelogger/a;->f:Ljava/util/List;

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/android/agilelogger/a;->g:Ljava/util/concurrent/ScheduledExecutorService;

    sput-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ss/android/agilelogger/a;->i:Ljava/util/ArrayList;

    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/ss/android/agilelogger/a;->l:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ss/android/agilelogger/a;->o:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ss/android/agilelogger/a;->p:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(I)I
    .locals 0

    add-int/lit8 p0, p0, -0x2

    return p0
.end method

.method static synthetic a()Lcom/ss/android/agilelogger/d;
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/a;->e:Lcom/ss/android/agilelogger/d;

    return-object v0
.end method

.method private static a(ILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void
.end method

.method private static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Lcom/ss/android/agilelogger/a;->b()V

    invoke-static {}, Lcom/ss/android/agilelogger/a$a;->obtain()Lcom/ss/android/agilelogger/a$a;

    move-result-object v0

    iput p0, v0, Lcom/ss/android/agilelogger/a$a;->level:I

    iput-object p1, v0, Lcom/ss/android/agilelogger/a$a;->tag:Ljava/lang/String;

    iput-object p2, v0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    iput-object p3, v0, Lcom/ss/android/agilelogger/a$a;->throwable:Ljava/lang/Throwable;

    iput-object p4, v0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    iput-object p5, v0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    sget-wide p0, Lcom/ss/android/agilelogger/a;->l:J

    iput-wide p0, v0, Lcom/ss/android/agilelogger/a$a;->tid:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    iput-wide p0, v0, Lcom/ss/android/agilelogger/a$a;->timestampMs:J

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    const/4 p1, 0x1

    iput p1, p0, Landroid/os/Message;->what:I

    iput-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object p1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method static synthetic a(Lcom/ss/android/agilelogger/a$a;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->b(Lcom/ss/android/agilelogger/a$a;)V

    return-void
.end method

.method private static a(Lcom/ss/android/agilelogger/f;)V
    .locals 2

    sget-object v0, Lcom/ss/android/agilelogger/a$7;->a:[I

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-virtual {v1}, Lcom/ss/android/agilelogger/utils/b$a;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/StackTraceElement;

    check-cast v1, [Ljava/lang/StackTraceElement;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;[Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Thread;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Thread;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, Landroid/content/Intent;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_6
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mObj2:Ljava/lang/Object;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v0}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj2:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_7
    iget-object v0, p0, Lcom/ss/android/agilelogger/f;->mObj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/ss/android/agilelogger/f;->mMsg:Ljava/lang/String;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Ljava/util/Queue;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->b(Ljava/util/Queue;)V

    return-void
.end method

.method static synthetic a(ILjava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static addNativeFuncAddrCallback(Lcom/ss/android/agilelogger/INativeFuncAddrCallback;)V
    .locals 1

    sget-object v0, Lcom/ss/android/agilelogger/a;->f:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static asyncFlush()V
    .locals 2

    sget-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    invoke-static {}, Lcom/bytedance/android/alog/c;->asyncFlush()V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->asyncFlush()V

    :cond_1
    sget-object v0, Lcom/ss/android/agilelogger/a;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/android/alog/Alog;->asyncFlush()V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static b()V
    .locals 5

    sget-wide v0, Lcom/ss/android/agilelogger/a;->l:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Lcom/ss/android/agilelogger/a;->l:J

    :cond_0
    return-void
.end method

.method private static b(Lcom/ss/android/agilelogger/a$a;)V
    .locals 8

    iget v0, p0, Lcom/ss/android/agilelogger/a$a;->level:I

    invoke-static {v0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v1

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    const-string v2, ""

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->throwable:Ljava/lang/Throwable;

    invoke-static {v2}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_3

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_4

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_5

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_6

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    check-cast v2, Landroid/content/Intent;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_7

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_7
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_8

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Thread;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Thread;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_8
    iget-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    sget-object v3, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    if-ne v0, v3, :cond_9

    sget-object v0, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/StackTraceElement;

    check-cast v2, [Ljava/lang/StackTraceElement;

    invoke-static {v0, v2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;[Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_9
    move-object v3, v2

    :goto_2
    iget-object v2, p0, Lcom/ss/android/agilelogger/a$a;->tag:Ljava/lang/String;

    iget-wide v4, p0, Lcom/ss/android/agilelogger/a$a;->tid:J

    iget-wide v6, p0, Lcom/ss/android/agilelogger/a$a;->timestampMs:J

    invoke-static/range {v1 .. v7}, Lcom/bytedance/android/alog/c;->writeAsyncMsg(ILjava/lang/String;Ljava/lang/String;JJ)V

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/a$a;->recycle()V

    return-void
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    new-instance p0, Lcom/ss/android/agilelogger/a$5;

    invoke-direct {p0}, Lcom/ss/android/agilelogger/a$5;-><init>()V

    invoke-virtual {v0, p0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/ss/android/agilelogger/a$6;

    invoke-direct {p1}, Lcom/ss/android/agilelogger/a$6;-><init>()V

    invoke-virtual {p0, p1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    array-length p1, p0

    :goto_1
    if-ge v1, p1, :cond_1

    aget-object v0, p0, v1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static b(Ljava/util/Queue;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lcom/ss/android/agilelogger/f;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/agilelogger/f;

    iget v1, v0, Lcom/ss/android/agilelogger/f;->mLevel:I

    iget-object v2, v0, Lcom/ss/android/agilelogger/f;->mTag:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/ss/android/agilelogger/a;->a(Lcom/ss/android/agilelogger/f;)V

    iget v1, v0, Lcom/ss/android/agilelogger/f;->mLevel:I

    invoke-static {v1}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v1

    iget-object v2, v0, Lcom/ss/android/agilelogger/f;->mTag:Ljava/lang/String;

    iget-object v0, v0, Lcom/ss/android/agilelogger/f;->mMsg:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static b(ILjava/lang/String;)Z
    .locals 2

    sget v0, Lcom/ss/android/agilelogger/a;->a:I

    const/4 v1, 0x0

    if-ge p0, v0, :cond_0

    return v1

    :cond_0
    sget-object p0, Lcom/ss/android/agilelogger/a;->c:Ljava/util/Set;

    if-eqz p0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/ss/android/agilelogger/a;->c:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static bundle(ILjava/lang/String;Landroid/os/Bundle;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    move v2, p0

    move-object v3, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static changeLevel(I)V
    .locals 1

    sput p0, Lcom/ss/android/agilelogger/a;->a:I

    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/android/alog/c;->setLevel(I)V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/bytedance/android/alog/Alog;->setLevel(I)V

    :cond_0
    return-void
.end method

.method public static createInstance(Ljava/lang/String;Landroid/content/Context;)Lcom/ss/android/agilelogger/a$b;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/ss/android/agilelogger/b$a;

    invoke-direct {v0, p1}, Lcom/ss/android/agilelogger/b$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/ss/android/agilelogger/b$a;->build()Lcom/ss/android/agilelogger/b;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->createInstance(Ljava/lang/String;Lcom/ss/android/agilelogger/b;)Lcom/ss/android/agilelogger/a$b;

    move-result-object p0

    return-object p0
.end method

.method public static createInstance(Ljava/lang/String;Lcom/ss/android/agilelogger/b;)Lcom/ss/android/agilelogger/a$b;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    sget-boolean v1, Lcom/ss/android/agilelogger/a;->d:Z

    if-nez v1, :cond_1

    :try_start_0
    new-instance v1, Lcom/ss/android/agilelogger/e;

    invoke-direct {v1}, Lcom/ss/android/agilelogger/e;-><init>()V

    invoke-static {v1}, Lcom/bytedance/android/alog/Alog;->init(Lcom/bytedance/android/alog/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    return-object v0

    :cond_1
    :goto_0
    new-instance v1, Lcom/bytedance/android/alog/Alog$b;

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bytedance/android/alog/Alog$b;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p0}, Lcom/bytedance/android/alog/Alog$b;->setInstanceName(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getLevel()I

    move-result v1

    invoke-static {v1}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setLevel(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    sget-boolean v1, Lcom/ss/android/agilelogger/a;->b:Z

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setSyslog(Z)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    sget-object v1, Lcom/ss/android/agilelogger/a;->sConfig:Lcom/ss/android/agilelogger/b;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/ss/android/agilelogger/b;->getLogDirPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getLogDirPath()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setLogFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getPerSize()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setLogFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getMaxDirSize()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setLogFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getLogFileExpDays()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setLogFileExpDays(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    sget-object v1, Lcom/ss/android/agilelogger/a;->sConfig:Lcom/ss/android/agilelogger/b;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/ss/android/agilelogger/b;->getBufferDirPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getBufferDirPath()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    const/high16 v1, 0x10000

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    const/high16 v1, 0x30000

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    sget-object v1, Lcom/bytedance/android/alog/Alog$d;->SAFE:Lcom/bytedance/android/alog/Alog$d;

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setMode(Lcom/bytedance/android/alog/Alog$d;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    sget-object v1, Lcom/bytedance/android/alog/Alog$g;->RAW:Lcom/bytedance/android/alog/Alog$g;

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setTimeFormat(Lcom/bytedance/android/alog/Alog$g;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    sget-object v1, Lcom/bytedance/android/alog/Alog$e;->LEGACY:Lcom/bytedance/android/alog/Alog$e;

    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setPrefixFormat(Lcom/bytedance/android/alog/Alog$e;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->isCompress()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lcom/bytedance/android/alog/Alog$c;->ZSTD:Lcom/bytedance/android/alog/Alog$c;

    goto :goto_3

    :cond_4
    sget-object v1, Lcom/bytedance/android/alog/Alog$c;->NONE:Lcom/bytedance/android/alog/Alog$c;

    :goto_3
    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setCompress(Lcom/bytedance/android/alog/Alog$c;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->isEncrypt()Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/bytedance/android/alog/Alog$f;->TEA_16:Lcom/bytedance/android/alog/Alog$f;

    goto :goto_4

    :cond_5
    sget-object v1, Lcom/bytedance/android/alog/Alog$f;->NONE:Lcom/bytedance/android/alog/Alog$f;

    :goto_4
    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setSymCrypt(Lcom/bytedance/android/alog/Alog$f;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->isEncrypt()Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/bytedance/android/alog/Alog$a;->EC_SECP256K1:Lcom/bytedance/android/alog/Alog$a;

    goto :goto_5

    :cond_6
    sget-object v1, Lcom/bytedance/android/alog/Alog$a;->NONE:Lcom/bytedance/android/alog/Alog$a;

    :goto_5
    invoke-virtual {p0, v1}, Lcom/bytedance/android/alog/Alog$b;->setAsymCrypt(Lcom/bytedance/android/alog/Alog$a;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p1}, Lcom/ss/android/agilelogger/b;->getPubKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/android/alog/Alog$b;->setServerPublicKey(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/android/alog/Alog$b;->build()Lcom/bytedance/android/alog/Alog;

    move-result-object p0

    if-nez p0, :cond_7

    return-object v0

    :cond_7
    sget-object p1, Lcom/ss/android/agilelogger/a;->i:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Lcom/ss/android/agilelogger/a$b;

    invoke-direct {p1, p0}, Lcom/ss/android/agilelogger/a$b;-><init>(Lcom/bytedance/android/alog/Alog;)V

    return-object p1
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x3

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v2, :cond_0

    invoke-static {v0, p0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/android/alog/Alog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static destroy()V
    .locals 1

    invoke-static {}, Lcom/bytedance/android/alog/c;->close()V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->close()V

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ss/android/agilelogger/a;->j:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/android/agilelogger/a;->j:Landroid/os/HandlerThread;

    sput-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    :cond_1
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x6

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v2, :cond_0

    invoke-static {v0, p0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/android/alog/Alog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 8

    const/4 v0, 0x6

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v2, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {p2, p0, p1}, Lcom/bytedance/android/alog/Alog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 8

    const/4 v0, 0x6

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v2, 0x6

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v5, p1

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p1}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1}, Lcom/bytedance/android/alog/Alog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static flush()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    invoke-static {}, Lcom/bytedance/android/alog/c;->asyncFlush()V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->asyncFlush()V

    :cond_1
    return-void
.end method

.method public static forceLogSharding()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static getALogFiles(JJ)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x3e8

    mul-long p0, p0, v3

    mul-long v5, p2, v3

    move-wide v3, p0

    :try_start_0
    invoke-static/range {v1 .. v6}, Lcom/bytedance/android/alog/c;->getLogs(Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p0

    array-length p1, p0

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    aget-object p3, p0, p2

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public static getALogFiles(Ljava/lang/String;Ljava/lang/String;JJ)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x3e8

    mul-long v5, p2, v1

    mul-long v7, p4, v1

    move-object v3, p0

    move-object v4, p1

    :try_start_0
    invoke-static/range {v3 .. v8}, Lcom/bytedance/android/alog/c;->getLogs(Ljava/lang/String;Ljava/lang/String;JJ)[Ljava/io/File;

    move-result-object p0

    array-length p1, p0

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    aget-object p3, p0, p2

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public static getALogSimpleWriteFuncAddr()J
    .locals 2

    invoke-static {}, Lcom/bytedance/android/alog/c;->getNativeWriteFuncAddr()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getALogWriteFuncAddr()J
    .locals 2

    invoke-static {}, Lcom/bytedance/android/alog/c;->getLegacyWriteFuncAddr()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getAlogNativeFlushV2FuncAddr()J
    .locals 2

    invoke-static {}, Lcom/bytedance/android/alog/c;->getLegacyFlushFuncAddr()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getAlogNativeLogStoreDirFuncAddr()J
    .locals 2

    invoke-static {}, Lcom/bytedance/android/alog/c;->getLegacyGetLogFileDirFuncAddr()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getBlockTagSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/agilelogger/a;->c:Ljava/util/Set;

    return-object v0
.end method

.method public static getLastFetchErrorInfo()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/android/alog/c;->getLastFetchErrorInfo()Ljava/util/HashMap;

    move-result-object v0

    return-object v0
.end method

.method public static getNativeFuncAddrCallbackList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ss/android/agilelogger/INativeFuncAddrCallback;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ss/android/agilelogger/a;->f:Ljava/util/List;

    return-object v0
.end method

.method public static getStatus()Ljava/lang/String;
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/bytedance/android/alog/c;->getStatus()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, "getStatus exception"

    return-object v0
.end method

.method public static header(ILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    const/4 v7, 0x0

    move v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x4

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v2, :cond_0

    invoke-static {v0, p0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/android/alog/Alog;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static init(Lcom/ss/android/agilelogger/b;)Z
    .locals 9

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sput-object p0, Lcom/ss/android/agilelogger/a;->sConfig:Lcom/ss/android/agilelogger/b;

    :try_start_0
    new-instance v1, Lcom/ss/android/agilelogger/e;

    invoke-direct {v1}, Lcom/ss/android/agilelogger/e;-><init>()V

    invoke-static {v1}, Lcom/bytedance/android/alog/Alog;->init(Lcom/bytedance/android/alog/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sget-object v1, Lcom/ss/android/agilelogger/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    sget-boolean v2, Lcom/ss/android/agilelogger/a;->o:Z

    if-eqz v2, :cond_1

    monitor-exit v1

    return v0

    :cond_1
    const/4 v2, 0x1

    sput-boolean v2, Lcom/ss/android/agilelogger/a;->o:Z

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLevel()I

    move-result v1

    sput v1, Lcom/ss/android/agilelogger/a;->a:I

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/agilelogger/h;->isMainProcess(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isOffloadMainThreadWrite()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isMainThreadSpeedUp()Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v1, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    new-instance v5, Lcom/bytedance/android/alog/Alog$b;

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/bytedance/android/alog/Alog$b;-><init>(Landroid/content/Context;)V

    const-string v6, "default"

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setInstanceName(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLevel()I

    move-result v6

    invoke-static {v6}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setLevel(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    sget-boolean v6, Lcom/ss/android/agilelogger/a;->b:Z

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setSyslog(Z)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLogDirPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setLogFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getPerSize()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setLogFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    if-eqz v4, :cond_3

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getMaxDirSize()I

    move-result v6

    div-int/lit8 v6, v6, 0x3

    mul-int/lit8 v6, v6, 0x2

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getMaxDirSize()I

    move-result v6

    :goto_1
    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setLogFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLogFileExpDays()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setLogFileExpDays(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getBufferDirPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    const/high16 v6, 0x10000

    const v7, 0x8000

    if-eqz v1, :cond_4

    const/high16 v8, 0x10000

    goto :goto_2

    :cond_4
    const v8, 0x8000

    :goto_2
    invoke-virtual {v5, v8}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    if-eqz v1, :cond_5

    const/high16 v6, 0x30000

    :cond_5
    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    sget-object v6, Lcom/bytedance/android/alog/Alog$d;->SAFE:Lcom/bytedance/android/alog/Alog$d;

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setMode(Lcom/bytedance/android/alog/Alog$d;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    sget-object v6, Lcom/bytedance/android/alog/Alog$g;->RAW:Lcom/bytedance/android/alog/Alog$g;

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setTimeFormat(Lcom/bytedance/android/alog/Alog$g;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    sget-object v6, Lcom/bytedance/android/alog/Alog$e;->LEGACY:Lcom/bytedance/android/alog/Alog$e;

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setPrefixFormat(Lcom/bytedance/android/alog/Alog$e;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isCompress()Z

    move-result v6

    if-eqz v6, :cond_6

    sget-object v6, Lcom/bytedance/android/alog/Alog$c;->ZSTD:Lcom/bytedance/android/alog/Alog$c;

    goto :goto_3

    :cond_6
    sget-object v6, Lcom/bytedance/android/alog/Alog$c;->NONE:Lcom/bytedance/android/alog/Alog$c;

    :goto_3
    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setCompress(Lcom/bytedance/android/alog/Alog$c;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isEncrypt()Z

    move-result v6

    if-eqz v6, :cond_7

    sget-object v6, Lcom/bytedance/android/alog/Alog$f;->TEA_16:Lcom/bytedance/android/alog/Alog$f;

    goto :goto_4

    :cond_7
    sget-object v6, Lcom/bytedance/android/alog/Alog$f;->NONE:Lcom/bytedance/android/alog/Alog$f;

    :goto_4
    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setSymCrypt(Lcom/bytedance/android/alog/Alog$f;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isEncrypt()Z

    move-result v6

    if-eqz v6, :cond_8

    sget-object v6, Lcom/bytedance/android/alog/Alog$a;->EC_SECP256K1:Lcom/bytedance/android/alog/Alog$a;

    goto :goto_5

    :cond_8
    sget-object v6, Lcom/bytedance/android/alog/Alog$a;->NONE:Lcom/bytedance/android/alog/Alog$a;

    :goto_5
    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setAsymCrypt(Lcom/bytedance/android/alog/Alog$a;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getPubKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/bytedance/android/alog/Alog$b;->setServerPublicKey(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedance/android/alog/Alog$b;->build()Lcom/bytedance/android/alog/Alog;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/android/alog/c;->setInstance(Lcom/bytedance/android/alog/Alog;)V

    if-eqz v3, :cond_9

    if-eqz v1, :cond_9

    new-instance v1, Landroid/os/HandlerThread;

    const-string v3, "Alog_main_delegate"

    invoke-direct {v1, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/ss/android/agilelogger/a;->j:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Lcom/ss/android/agilelogger/a$1;

    sget-object v3, Lcom/ss/android/agilelogger/a;->j:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/ss/android/agilelogger/a$1;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    :cond_9
    if-eqz v4, :cond_d

    new-instance v1, Lcom/bytedance/android/alog/Alog$b;

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/bytedance/android/alog/Alog$b;-><init>(Landroid/content/Context;)V

    const-string v3, "main"

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setInstanceName(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLevel()I

    move-result v3

    invoke-static {v3}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setLevel(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    sget-boolean v3, Lcom/ss/android/agilelogger/a;->b:Z

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setSyslog(Z)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLogDirPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setLogFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getPerSize()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setLogFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getMaxDirSize()I

    move-result v3

    div-int/lit8 v3, v3, 0x3

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setLogFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLogFileExpDays()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setLogFileExpDays(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getBufferDirPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileDir(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileSizeEach(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    const v3, 0x18000

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setCacheFileSizeTotal(I)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    sget-object v3, Lcom/bytedance/android/alog/Alog$d;->SAFE:Lcom/bytedance/android/alog/Alog$d;

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setMode(Lcom/bytedance/android/alog/Alog$d;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    sget-object v3, Lcom/bytedance/android/alog/Alog$g;->RAW:Lcom/bytedance/android/alog/Alog$g;

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setTimeFormat(Lcom/bytedance/android/alog/Alog$g;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    sget-object v3, Lcom/bytedance/android/alog/Alog$e;->LEGACY:Lcom/bytedance/android/alog/Alog$e;

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setPrefixFormat(Lcom/bytedance/android/alog/Alog$e;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isCompress()Z

    move-result v3

    if-eqz v3, :cond_a

    sget-object v3, Lcom/bytedance/android/alog/Alog$c;->ZSTD:Lcom/bytedance/android/alog/Alog$c;

    goto :goto_6

    :cond_a
    sget-object v3, Lcom/bytedance/android/alog/Alog$c;->NONE:Lcom/bytedance/android/alog/Alog$c;

    :goto_6
    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setCompress(Lcom/bytedance/android/alog/Alog$c;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isEncrypt()Z

    move-result v3

    if-eqz v3, :cond_b

    sget-object v3, Lcom/bytedance/android/alog/Alog$f;->TEA_16:Lcom/bytedance/android/alog/Alog$f;

    goto :goto_7

    :cond_b
    sget-object v3, Lcom/bytedance/android/alog/Alog$f;->NONE:Lcom/bytedance/android/alog/Alog$f;

    :goto_7
    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setSymCrypt(Lcom/bytedance/android/alog/Alog$f;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->isEncrypt()Z

    move-result v3

    if-eqz v3, :cond_c

    sget-object v3, Lcom/bytedance/android/alog/Alog$a;->EC_SECP256K1:Lcom/bytedance/android/alog/Alog$a;

    goto :goto_8

    :cond_c
    sget-object v3, Lcom/bytedance/android/alog/Alog$a;->NONE:Lcom/bytedance/android/alog/Alog$a;

    :goto_8
    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setAsymCrypt(Lcom/bytedance/android/alog/Alog$a;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getPubKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bytedance/android/alog/Alog$b;->setServerPublicKey(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/android/alog/Alog$b;->build()Lcom/bytedance/android/alog/Alog;

    move-result-object v1

    sput-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    :cond_d
    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getBufferDirPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ss/android/agilelogger/b;->getLogDirPath()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Lcom/ss/android/agilelogger/a;->e:Lcom/ss/android/agilelogger/d;

    const/4 v4, 0x0

    if-eqz v3, :cond_f

    sget-object v3, Lcom/ss/android/agilelogger/a;->e:Lcom/ss/android/agilelogger/d;

    invoke-interface {v3}, Lcom/ss/android/agilelogger/d;->getCachedLog()Ljava/util/Queue;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-interface {v3}, Ljava/util/Queue;->size()I

    move-result v5

    if-nez v5, :cond_e

    goto :goto_9

    :cond_e
    move-object v4, v3

    :cond_f
    :goto_9
    if-nez v4, :cond_10

    invoke-static {}, Lcom/ss/android/agilelogger/a;->getNativeFuncAddrCallbackList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_12

    :cond_10
    new-instance v0, Lcom/ss/android/agilelogger/a$2;

    invoke-direct {v0, v4, v1, p0}, Lcom/ss/android/agilelogger/a$2;-><init>(Ljava/util/Queue;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v3, Lcom/ss/android/agilelogger/a;->g:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v3, :cond_11

    new-instance v3, Ljava/lang/Thread;

    const-string v4, "_ALOG_OPT_"

    invoke-direct {v3, v0, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto :goto_a

    :cond_11
    invoke-interface {v3, v0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    :goto_a
    const/4 v0, 0x1

    :cond_12
    if-nez v0, :cond_14

    sget-object v0, Lcom/ss/android/agilelogger/a;->g:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_13

    new-instance v0, Ljava/util/Timer;

    const-string v3, "_ALOG_OPT_"

    invoke-direct {v0, v3}, Ljava/util/Timer;-><init>(Ljava/lang/String;)V

    new-instance v3, Lcom/ss/android/agilelogger/a$3;

    invoke-direct {v3, v1, p0}, Lcom/ss/android/agilelogger/a$3;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v4, 0x3a98

    invoke-virtual {v0, v3, v4, v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_b

    :cond_13
    new-instance v3, Lcom/ss/android/agilelogger/a$4;

    invoke-direct {v3, v1, p0}, Lcom/ss/android/agilelogger/a$4;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v4, 0xf

    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v3, v4, v5, p0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :cond_14
    :goto_b
    sput-boolean v2, Lcom/ss/android/agilelogger/a;->d:Z

    return v2

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_1
    return v0
.end method

.method public static intent(ILjava/lang/String;Landroid/content/Intent;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    move v2, p0

    move-object v3, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static isInitSuccess()Z
    .locals 1

    sget-boolean v0, Lcom/ss/android/agilelogger/a;->d:Z

    return v0
.end method

.method public static json(ILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    const/4 v7, 0x0

    move v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static println(ILjava/lang/String;Ljava/lang/Object;Lcom/ss/android/agilelogger/utils/b$a;)V
    .locals 2

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result v0

    sget-object v1, Lcom/ss/android/agilelogger/a$7;->a:[I

    invoke-virtual {p3}, Lcom/ss/android/agilelogger/utils/b$a;->ordinal()I

    move-result p3

    aget p3, v1, p3

    packed-switch p3, :pswitch_data_0

    const-string p2, ""

    goto :goto_0

    :pswitch_0
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, [Ljava/lang/StackTraceElement;

    check-cast p2, [Ljava/lang/StackTraceElement;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;[Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_1
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, Ljava/lang/Thread;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Thread;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_2
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, Ljava/lang/Throwable;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_3
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->INTENT:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, Landroid/content/Intent;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_4
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->BUNDLE:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, Landroid/os/Bundle;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_5
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->JSON:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, Ljava/lang/String;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_6
    sget-object p3, Lcom/ss/android/agilelogger/utils/b$a;->BORDER:Lcom/ss/android/agilelogger/utils/b$a;

    check-cast p2, Ljava/lang/String;

    invoke-static {p3, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_7
    check-cast p2, Ljava/lang/Throwable;

    invoke-static {p2}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :pswitch_8
    check-cast p2, Ljava/lang/String;

    :goto_0
    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result p3

    if-eqz p3, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    invoke-static {p0, p1, p2}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object p0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz p0, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-static {v0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static release()V
    .locals 1

    invoke-static {}, Lcom/bytedance/android/alog/c;->close()V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->close()V

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/ss/android/agilelogger/a;->j:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    const/4 v0, 0x0

    sput-object v0, Lcom/ss/android/agilelogger/a;->j:Landroid/os/HandlerThread;

    sput-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    :cond_1
    return-void
.end method

.method public static removeObsoleteInstance(Ljava/lang/String;Landroid/content/Context;Z)V
    .locals 10

    invoke-static {}, Lcom/ss/android/agilelogger/h;->getProcessName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2d

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    sget-object p2, Lcom/ss/android/agilelogger/a;->sConfig:Lcom/ss/android/agilelogger/b;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/ss/android/agilelogger/b;->getLogDirPath()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/ss/android/agilelogger/a;->sConfig:Lcom/ss/android/agilelogger/b;

    invoke-virtual {p2}, Lcom/ss/android/agilelogger/b;->getBufferDirPath()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lcom/ss/android/agilelogger/utils/a;->getDefaultLogDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lcom/ss/android/agilelogger/utils/a;->getBufferDirPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    move-object v9, p2

    move-object p2, p1

    move-object p1, v9

    :goto_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_4

    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "__"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".alog.hot"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v3, :cond_6

    aget-object v6, v1, v5

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v7, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_4

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length p2, p1

    :goto_3
    if-ge v4, p2, :cond_9

    aget-object v1, p1, v4

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_9
    :goto_4
    return-void
.end method

.method public static setBlockTagSet(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    sput-object p0, Lcom/ss/android/agilelogger/a;->c:Ljava/util/Set;

    return-void
.end method

.method public static setDebug(Z)V
    .locals 1

    sput-boolean p0, Lcom/ss/android/agilelogger/a;->b:Z

    sget-boolean p0, Lcom/ss/android/agilelogger/a;->b:Z

    invoke-static {p0}, Lcom/bytedance/android/alog/c;->setSyslog(Z)V

    sget-object p0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz p0, :cond_0

    sget-boolean v0, Lcom/ss/android/agilelogger/a;->b:Z

    invoke-virtual {p0, v0}, Lcom/bytedance/android/alog/Alog;->setSyslog(Z)V

    :cond_0
    return-void
.end method

.method public static setILogCacheCallback(Lcom/ss/android/agilelogger/d;)V
    .locals 0

    sput-object p0, Lcom/ss/android/agilelogger/a;->e:Lcom/ss/android/agilelogger/d;

    return-void
.end method

.method public static setOuterExecutorService(Ljava/util/concurrent/ScheduledExecutorService;)V
    .locals 0

    sput-object p0, Lcom/ss/android/agilelogger/a;->g:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method public static setPrintStackTrace(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static setsPackageClassName(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public static stacktrace(ILjava/lang/String;[Ljava/lang/StackTraceElement;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    move v2, p0

    move-object v3, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->STACKTRACE:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;[Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static statcktrace(ILjava/lang/String;[Ljava/lang/StackTraceElement;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/agilelogger/a;->stacktrace(ILjava/lang/String;[Ljava/lang/StackTraceElement;)V

    return-void
.end method

.method public static syncFlush()V
    .locals 2

    sget-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    invoke-static {}, Lcom/bytedance/android/alog/c;->syncFlush()V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/android/alog/Alog;->syncFlush()V

    :cond_1
    sget-object v0, Lcom/ss/android/agilelogger/a;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/android/alog/Alog;->syncFlush()V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static thread(ILjava/lang/String;Ljava/lang/Thread;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    move v2, p0

    move-object v3, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->THREAD:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Thread;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static throwable(ILjava/lang/String;Ljava/lang/Throwable;)V
    .locals 8

    invoke-static {p0, p1}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    move v2, p0

    move-object v3, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ss/android/agilelogger/a;->a(I)I

    move-result p0

    sget-object v1, Lcom/ss/android/agilelogger/utils/b$a;->THROWABLE:Lcom/ss/android/agilelogger/utils/b$a;

    invoke-static {v1, p2}, Lcom/ss/android/agilelogger/utils/b;->format(Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1, p2}, Lcom/bytedance/android/alog/Alog;->write(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/bytedance/android/alog/c;->write(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static timedSyncFlush(I)V
    .locals 2

    sget-object v0, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    invoke-static {p0}, Lcom/bytedance/android/alog/c;->timedSyncFlush(I)V

    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/bytedance/android/alog/Alog;->timedSyncFlush(I)V

    :cond_1
    sget-object v0, Lcom/ss/android/agilelogger/a;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p0}, Lcom/bytedance/android/alog/Alog;->timedSyncFlush(I)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x2

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v2, :cond_0

    invoke-static {v0, p0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/android/alog/Alog;->v(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->v(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x5

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v2, :cond_0

    invoke-static {v0, p0, p1}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object v0, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/android/alog/Alog;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 8

    const/4 v0, 0x5

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v2, 0x5

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz p2, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {p2, p0, p1}, Lcom/bytedance/android/alog/Alog;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 8

    const/4 v0, 0x5

    invoke-static {v0, p0}, Lcom/ss/android/agilelogger/a;->b(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/ss/android/agilelogger/h;->isMainThread()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/ss/android/agilelogger/a;->k:Landroid/os/Handler;

    if-eqz v1, :cond_0

    const/4 v2, 0x5

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v5, p1

    invoke-static/range {v2 .. v7}, Lcom/ss/android/agilelogger/a;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Lcom/ss/android/agilelogger/utils/b$a;Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {p1}, Lcom/ss/android/agilelogger/utils/e;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ss/android/agilelogger/a;->h:Lcom/bytedance/android/alog/Alog;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v1, p0, p1}, Lcom/bytedance/android/alog/Alog;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/android/alog/c;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
