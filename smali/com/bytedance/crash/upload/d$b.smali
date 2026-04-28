.class public Lcom/bytedance/crash/upload/d$b;
.super Ljava/lang/Object;
.source "CrashFileCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Lcom/bytedance/crash/upload/d$a;

.field c:Lcom/bytedance/crash/upload/d$a;

.field d:Z

.field e:I

.field f:I

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field h:Ljava/lang/String;

.field i:Z

.field j:Z

.field k:Z

.field l:Lcom/bytedance/crash/nativecrash/g$c;

.field m:Ljava/lang/String;

.field public mJavaCrashFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/crash/upload/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public mNativeCrashFile:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/crash/upload/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public mPid:I

.field public mStartTime:J

.field n:J

.field o:J

.field p:Z

.field q:Ljava/lang/String;

.field r:Ljava/lang/String;

.field s:Ljava/lang/Long;

.field t:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/crash/upload/d$b;->f:I

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    const/4 v1, -0x1

    iput v1, p0, Lcom/bytedance/crash/upload/d$b;->mPid:I

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$b;->j:Z

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$b;->k:Z

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iput-object v4, p0, Lcom/bytedance/crash/upload/d$b;->s:Ljava/lang/Long;

    iput v1, p0, Lcom/bytedance/crash/upload/d$b;->t:I

    iput-wide v2, p0, Lcom/bytedance/crash/upload/d$b;->n:J

    iput-wide v2, p0, Lcom/bytedance/crash/upload/d$b;->o:J

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$b;->p:Z

    iput-object p1, p0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    :try_start_0
    aget-object v0, p1, v2

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/crash/upload/d$b;->mStartTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    array-length v0, p1

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    :try_start_1
    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/bytedance/crash/upload/d$b;->mPid:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$b;->k:Z

    :cond_0
    return-void
.end method

.method b()V
    .locals 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/upload/d$b;->j:Z

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->g:Ljava/util/ArrayList;

    if-nez v1, :cond_c

    iget-wide v1, p0, Lcom/bytedance/crash/upload/d$b;->mStartTime:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_c

    iget-boolean v1, p0, Lcom/bytedance/crash/upload/d$b;->i:Z

    if-nez v1, :cond_c

    iget-boolean v1, p0, Lcom/bytedance/crash/upload/d$b;->p:Z

    if-nez v1, :cond_c

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-boolean v1, p0, Lcom/bytedance/crash/upload/d$b;->k:Z

    if-eqz v1, :cond_1

    return-void

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/bytedance/crash/upload/d$b;->g:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, "null"

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/crash/upload/d$a;

    iget-boolean v4, v3, Lcom/bytedance/crash/upload/d$a;->c:Z

    if-nez v4, :cond_2

    iget-boolean v4, v3, Lcom/bytedance/crash/upload/d$a;->f:Z

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v4

    iget-wide v5, v3, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v7, p0, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    invoke-virtual {v4, v5, v6, v7}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4

    iget-object v5, p0, Lcom/bytedance/crash/upload/d$b;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_4
    sget-object v4, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v4}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v2, v3, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v2}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_5
    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/crash/upload/d$a;

    iget-boolean v4, v3, Lcom/bytedance/crash/upload/d$a;->c:Z

    if-nez v4, :cond_6

    iget-boolean v4, v3, Lcom/bytedance/crash/upload/d$a;->f:Z

    if-eqz v4, :cond_7

    goto :goto_1

    :cond_7
    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v4

    iget-wide v5, v3, Lcom/bytedance/crash/upload/d$a;->a:J

    iget-object v7, p0, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    invoke-virtual {v4, v5, v6, v7}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_8

    iget-object v5, p0, Lcom/bytedance/crash/upload/d$b;->g:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_8
    sget-object v4, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v4}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v2, v3, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v2}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_9
    iget-boolean v1, p0, Lcom/bytedance/crash/upload/d$b;->k:Z

    if-nez v1, :cond_c

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c

    iget-boolean v1, p0, Lcom/bytedance/crash/upload/d$b;->j:Z

    if-eqz v1, :cond_c

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->g:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/bytedance/crash/upload/d$b;->h:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/bytedance/crash/alog/a;->uploadAlog(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "check_result"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    aput-object v1, v3, v0

    const/4 v1, 0x2

    const-string v4, "crash_type"

    aput-object v4, v3, v1

    const/4 v1, 0x3

    aput-object v2, v3, v1

    const/4 v1, 0x4

    const-string v2, "alog_inited"

    aput-object v2, v3, v1

    iget v1, p0, Lcom/bytedance/crash/upload/d$b;->f:I

    if-nez v1, :cond_a

    const-string v0, "uncertain"

    goto :goto_3

    :cond_a
    if-ne v1, v0, :cond_b

    goto :goto_2

    :cond_b
    const/4 v0, 0x0

    :goto_2
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    :goto_3
    const/4 v1, 0x5

    aput-object v0, v3, v1

    const-string v0, "alog_check"

    invoke-static {v0, v3}, Lcom/bytedance/crash/runtime/m;->reportCategories(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_c
    :goto_4
    return-void
.end method

.method public filterBody(Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/d$b;->l:Lcom/bytedance/crash/nativecrash/g$c;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/crash/nativecrash/g$c;->filterCrashBody(Lorg/json/JSONObject;)V

    return-void
.end method

.method public parseExternalFiles()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    const-string v1, "anr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/f;->onUpload(Ljava/io/File;)V

    return-void
.end method

.method public parseNativeFiles()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    const-string v1, "anr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/d$b;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$a;

    iget-object v1, v1, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/crash/nativecrash/g;->parseAll(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/nativecrash/g$c;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/d$b;->l:Lcom/bytedance/crash/nativecrash/g$c;

    iget v0, v0, Lcom/bytedance/crash/nativecrash/g$c;->mLeakThreadCount:I

    iput v0, p0, Lcom/bytedance/crash/upload/d$b;->e:I

    return-void
.end method
