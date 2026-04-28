.class public Lcom/ss/android/common/applog/task/b;
.super Ljava/lang/Object;
.source "TaskModel.java"


# static fields
.field private static final b:Ljava/lang/String; = "key_task_session"


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Lcom/ss/android/common/applog/task/b;->init(Landroid/content/Context;)V

    return-void
.end method

.method private a()Lcom/ss/android/common/applog/task/d;
    .locals 3

    iget-object v0, p0, Lcom/ss/android/common/applog/task/b;->a:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_task_session"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/task/d;->fromString(Ljava/lang/String;)Lcom/ss/android/common/applog/task/d;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/ss/android/common/applog/task/b;)Lcom/ss/android/common/applog/task/d;
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/b;->a()Lcom/ss/android/common/applog/task/d;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/b;->a:Landroid/content/Context;

    invoke-static {}, Lcom/ss/android/deviceregister/base/a;->getSPName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_task_session"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public clearSessionSp()V
    .locals 1

    const-string v0, "clear task session sp"

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/ss/android/common/applog/task/b;->a(Ljava/lang/String;)V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/task/b;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/ss/android/common/applog/TaskSessionDao;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/TaskSessionDao;

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object p1

    new-instance v0, Lcom/ss/android/common/applog/task/b$1;

    invoke-direct {v0, p0}, Lcom/ss/android/common/applog/task/b$1;-><init>(Lcom/ss/android/common/applog/task/b;)V

    invoke-virtual {p1, v0}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThreadLite(Ljava/lang/Runnable;)V

    return-void
.end method

.method public saveTaskSessionToDb(Lcom/ss/android/common/applog/task/d;)V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/ss/android/common/applog/TaskSessionDao;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/TaskSessionDao;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ss/android/common/applog/TaskSessionDao;->saveTaskSession(Lcom/ss/android/common/applog/task/d;)V

    return-void
.end method

.method public saveTaskSessionToSp(Lcom/ss/android/common/applog/task/d;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "saveTaskSessionToSp : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/util/c$a;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ss/android/common/applog/task/d;->toJsonString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/task/b;->a(Ljava/lang/String;)V

    return-void
.end method
