.class public Lcom/bytedance/monitor/util/a;
.super Ljava/lang/Object;
.source "ActivityThreadUtils.java"


# static fields
.field public static final BIND_SERVICE:I = 0x79

.field public static final CREATE_SERVICE:I = 0x72

.field public static final DUMP_SERVICE:I = 0x7b

.field public static final EXECUTE_TRANSACTION:I = 0x9f

.field public static final LAUNCH_ACTIVITY:I = 0x64

.field public static final PAUSE_ACTIVITY:I = 0x65

.field public static final RECEIVER:I = 0x71

.field public static final SERVICE_ARGS:I = 0x73

.field public static final STOP_SERVICE:I = 0x74

.field public static final UNBIND_SERVICE:I = 0x7a

.field private static a:Ljava/lang/Class; = null

.field private static b:Ljava/lang/Class; = null

.field private static c:Ljava/lang/reflect/Field; = null

.field private static d:Ljava/lang/reflect/Field; = null

.field private static e:Ljava/lang/reflect/Field; = null

.field private static f:Ljava/lang/Object; = null

.field private static g:Ljava/lang/Object; = null

.field private static h:Ljava/lang/Object; = null

.field private static i:Ljava/lang/Object; = null

.field private static j:Ljava/util/Set; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final k:J = 0x1388L

.field private static l:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x71

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x72

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x73

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x74

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x79

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x7a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x9f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    const/16 v1, 0x7b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Ljava/lang/Class;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/a;->l:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    sput-object p0, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    return-object p0
.end method

.method public static currentActivityThread()Ljava/lang/Object;
    .locals 4

    sget-object v0, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    if-nez v0, :cond_3

    :try_start_0
    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    sget-object v1, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    if-nez v1, :cond_1

    sget-object v1, Lcom/bytedance/monitor/util/a;->l:Ljava/lang/Class;

    if-nez v1, :cond_0

    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->l:Ljava/lang/Class;

    :cond_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->l:Ljava/lang/Class;

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/bytedance/monitor/util/e;->invokeStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    :cond_1
    sget-object v1, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    if-nez v1, :cond_2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_2

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/bytedance/monitor/util/a$1;

    invoke-direct {v3, v1}, Lcom/bytedance/monitor/util/a$1;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object v2, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    if-nez v2, :cond_2

    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-wide/16 v2, 0x1388

    :try_start_2
    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    goto :goto_1

    :catch_0
    :goto_0
    :try_start_3
    monitor-exit v1

    goto :goto_2

    :goto_1
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2

    :cond_2
    :goto_2
    monitor-exit v0

    goto :goto_3

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_3
    sget-object v0, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public static declared-synchronized getActivityThread$HClass()Ljava/lang/Class;
    .locals 2

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->a:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    const-string v1, "android.app.ActivityThread$H"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->a:Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->a:Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getActivityThreadClass()Ljava/lang/Class;
    .locals 2

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->b:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->b:Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->b:Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getAppThread()Ljava/lang/Object;
    .locals 3

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->g:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/util/a;->getAppThreadField()Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getsActivityThread()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->g:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->g:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getAppThreadField()Ljava/lang/reflect/Field;
    .locals 3

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->e:Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getActivityThreadClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mAppThread"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/util/b;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->e:Ljava/lang/reflect/Field;

    :cond_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->e:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getHField()Ljava/lang/reflect/Field;
    .locals 3

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->c:Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getActivityThreadClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mH"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/util/b;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->c:Ljava/lang/reflect/Field;

    :cond_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->c:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getHInActivityThread()Ljava/lang/Object;
    .locals 3

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->i:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/util/a;->getHField()Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getsActivityThread()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->i:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->i:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getInstrumentation()Ljava/lang/Object;
    .locals 3

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->f:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/util/a;->getInstrumentationField()Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getsActivityThread()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->f:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_0
    :goto_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->f:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getInstrumentationField()Ljava/lang/reflect/Field;
    .locals 3

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->d:Ljava/lang/reflect/Field;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getActivityThreadClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mInstrumentation"

    invoke-static {v1, v2}, Lcom/bytedance/monitor/util/b;->getField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->d:Ljava/lang/reflect/Field;

    :cond_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->d:Ljava/lang/reflect/Field;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getsActivityThread()Ljava/lang/Object;
    .locals 4

    const-class v0, Lcom/bytedance/monitor/util/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/util/a;->getActivityThreadClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/bytedance/monitor/util/e;->invokeStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sput-object v1, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;

    :cond_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->h:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :catch_0
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0
.end method

.method public static isMessageNeedInterrupt(Landroid/os/Message;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lcom/bytedance/monitor/util/a;->j:Ljava/util/Set;

    iget p0, p0, Landroid/os/Message;->what:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method
