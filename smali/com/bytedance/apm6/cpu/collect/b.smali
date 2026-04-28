.class public Lcom/bytedance/apm6/cpu/collect/b;
.super Ljava/lang/Object;
.source "CpuCollectManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/collect/b$a;
    }
.end annotation


# static fields
.field private static final a:J = 0x493e0L

.field private static final b:Ljava/lang/String; = "true"

.field private static final c:Ljava/lang/String; = ","

.field private static final d:Ljava/lang/String; = "apm_cpu_front"

.field public static l:Z


# instance fields
.field private e:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private f:Lcom/bytedance/apm6/cpu/collect/d;

.field private g:Lcom/bytedance/apm6/cpu/collect/c;

.field private h:Landroid/content/SharedPreferences;

.field private i:Lcom/bytedance/apm6/service/lifecycle/a;

.field private j:Lcom/bytedance/apm6/cpu/a$a;

.field private k:Lcom/bytedance/watson/assist/api/c;


# direct methods
.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/watson/assist/api/b;->create(Landroid/content/Context;)Lcom/bytedance/watson/assist/api/c;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->k:Lcom/bytedance/watson/assist/api/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    new-instance v0, Lcom/bytedance/apm6/cpu/collect/c;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/b;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/cpu/collect/c;-><init>(Lcom/bytedance/watson/assist/api/c;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->g:Lcom/bytedance/apm6/cpu/collect/c;

    new-instance v0, Lcom/bytedance/apm6/cpu/collect/d;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/b;->g:Lcom/bytedance/apm6/cpu/collect/c;

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/b;->k:Lcom/bytedance/watson/assist/api/c;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm6/cpu/collect/d;-><init>(Lcom/bytedance/apm6/cpu/collect/c;Lcom/bytedance/watson/assist/api/c;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->f:Lcom/bytedance/apm6/cpu/collect/d;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/cpu/collect/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/collect/b;-><init>()V

    return-void
.end method

.method private a()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    :try_start_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    aget-object v1, v1, v3

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/proc/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/stat"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v4, 0x0

    :try_start_1
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/FileReader;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x64

    invoke-direct {v5, v6, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    goto :goto_1

    :catchall_0
    move-object v4, v5

    :catchall_1
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_2
    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto/16 :goto_0

    :catchall_2
    nop

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/cpu/collect/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/collect/b;->a()V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/cpu/collect/b;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm6/cpu/collect/b;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b$a;->a()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getDataListener()Lcom/bytedance/apm6/cpu/a$a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->j:Lcom/bytedance/apm6/cpu/a$a;

    return-object v0
.end method

.method public init()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-class v0, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/service/lifecycle/a;

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->i:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "apm_cpu_front"

    invoke-static {v0, v1}, Lcom/bytedance/apm/core/e;->getSharedPreferences(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/collect/b;->a()V

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v7, Lcom/bytedance/apm6/cpu/collect/b$1;

    const-wide/32 v3, 0x493e0

    const-wide/32 v5, 0x493e0

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/apm6/cpu/collect/b$1;-><init>(Lcom/bytedance/apm6/cpu/collect/b;JJ)V

    invoke-virtual {v0, v7}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/collect/b;->i:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v3}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->i:Lcom/bytedance/apm6/service/lifecycle/a;

    new-instance v1, Lcom/bytedance/apm6/cpu/collect/b$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/cpu/collect/b$2;-><init>(Lcom/bytedance/apm6/cpu/collect/b;)V

    invoke-interface {v0, v1}, Lcom/bytedance/apm6/service/lifecycle/a;->register(Lcom/bytedance/apm6/service/lifecycle/c;)V

    const-class v0, Lcom/bytedance/apm6/cpu/config/b;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    return-void
.end method

.method public isFront()Z
    .locals 6

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->i:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v0}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v0

    const-string v1, ","

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/b;->i:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v1}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->h:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    :try_start_0
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v2

    const-string v5, "true"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :catchall_0
    nop

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-static {}, Lcom/bytedance/apm6/cpu/c;->getGroupLevel()Lcom/bytedance/apm6/cpu/c$a;

    move-result-object v1

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->i:Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-interface {v0}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->TOP_APP:Lcom/bytedance/apm6/cpu/c$a;

    if-eq v1, v0, :cond_4

    sget-object v0, Lcom/bytedance/apm6/cpu/c$a;->FOREGROUND:Lcom/bytedance/apm6/cpu/c$a;

    if-ne v1, v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :cond_4
    :goto_2
    return v2
.end method

.method public setDataListener(Lcom/bytedance/apm6/cpu/a$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/b;->j:Lcom/bytedance/apm6/cpu/a$a;

    return-void
.end method

.method public updateConfig(Lcom/bytedance/apm6/cpu/config/a;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/f;->onConfigReady()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "config: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/bytedance/apm6/cpu/config/a;->isEnableUpload()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/bytedance/apm6/cpu/collect/b;->l:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->f:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/cpu/collect/d;->a(Lcom/bytedance/apm6/cpu/config/a;)V

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/b;->g:Lcom/bytedance/apm6/cpu/collect/c;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/cpu/collect/c;->a(Lcom/bytedance/apm6/cpu/config/a;)V

    :cond_1
    return-void
.end method
