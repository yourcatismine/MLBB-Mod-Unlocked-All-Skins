.class public Lcom/bytedance/crash/runtime/assembly/a;
.super Ljava/lang/Object;
.source "ActivityDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/assembly/a$a;
    }
.end annotation


# static fields
.field public static final LAUNCH_COLD:I = 0x1

.field public static final LAUNCH_COLD_FIRST:I = 0x1

.field public static final LAUNCH_COLD_SECOND:I = 0x2

.field public static final LAUNCH_HOT:I = 0x3

.field public static final LAUNCH_WARM:I = 0x4

.field public static final NAME:Ljava/lang/String; = "name"

.field public static final TIME:Ljava/lang/String; = "time"

.field private static a:Z = true

.field private static b:Z = false

.field private static c:Z = false

.field private static d:I = 0x1

.field private static e:Z = false

.field private static f:J = -0x1L

.field private static volatile z:Lcom/bytedance/crash/runtime/assembly/a;


# instance fields
.field private A:I

.field private B:I

.field private C:Lcom/bytedance/crash/outer/a;

.field private final g:Landroid/app/Application;

.field private final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final l:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/crash/runtime/assembly/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;>;"
        }
    .end annotation
.end field

.field private n:Ljava/lang/String;

.field private o:J

.field private p:Ljava/lang/String;

.field private q:J

.field private r:Ljava/lang/String;

.field private s:J

.field private t:Ljava/lang/String;

.field private u:J

.field private v:Ljava/lang/String;

.field private w:J

.field private x:Z

.field private y:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/app/Application;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->h:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->i:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->j:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->k:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->l:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->m:Ljava/util/ArrayList;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->y:J

    const/16 v0, 0x32

    iput v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->A:I

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->g:Landroid/app/Application;

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/crash/runtime/assembly/a;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    new-instance p1, Lcom/bytedance/crash/runtime/assembly/a$1;

    invoke-direct {p1, p0}, Lcom/bytedance/crash/runtime/assembly/a$1;-><init>(Lcom/bytedance/crash/runtime/assembly/a;)V

    invoke-static {p1}, Lcom/bytedance/crash/util/a;->setActivityImpl(Ljava/util/concurrent/Callable;)V

    return-void
.end method

.method static synthetic a(I)I
    .locals 0

    sput p0, Lcom/bytedance/crash/runtime/assembly/a;->d:I

    return p0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->B:I

    return p1
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/runtime/assembly/a;->f:J

    return-wide p0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->o:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/outer/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->C:Lcom/bytedance/crash/outer/a;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;Ljava/lang/String;J)Lcom/bytedance/crash/runtime/assembly/a$a;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;Ljava/lang/String;J)Lcom/bytedance/crash/runtime/assembly/a$a;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;J)Lcom/bytedance/crash/runtime/assembly/a$a;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    iget v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->A:I

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->l:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/runtime/assembly/a$a;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->l:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    new-instance v0, Lcom/bytedance/crash/runtime/assembly/a$a;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/bytedance/crash/runtime/assembly/a$a;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    iget-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->l:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_2
    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->n:Ljava/lang/String;

    return-object p1
.end method

.method private a(Ljava/util/List;Ljava/util/List;)Lorg/json/JSONArray;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)",
            "Lorg/json/JSONArray;"
        }
    .end annotation

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->h:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    :try_start_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-direct {p0, v2, v3, v4}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    :goto_1
    return-object v0
.end method

.method private a(Ljava/lang/String;J)Lorg/json/JSONObject;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "name"

    invoke-static {v0, v1, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "time"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;JLjava/lang/String;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;JLjava/lang/String;I)V

    return-void
.end method

.method private a(Ljava/lang/String;JLjava/lang/String;I)V
    .locals 9

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v8, Lcom/bytedance/crash/runtime/assembly/a$2;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p4

    move-wide v5, p2

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/crash/runtime/assembly/a$2;-><init>(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;Ljava/lang/String;JI)V

    invoke-virtual {v0, v8}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/runtime/assembly/a;->a:Z

    return v0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/assembly/a;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->x:Z

    return p1
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/runtime/assembly/a;->b:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/crash/runtime/assembly/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->q:J

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->p:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic b()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/runtime/assembly/a;->c:Z

    return v0
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/runtime/assembly/a;->c:Z

    return p0
.end method

.method static synthetic c(Lcom/bytedance/crash/runtime/assembly/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->s:J

    return-wide p1
.end method

.method static synthetic c(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->r:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic c(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->h:Ljava/util/List;

    return-object p0
.end method

.method static synthetic c()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/runtime/assembly/a;->b:Z

    return v0
.end method

.method static synthetic c(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/runtime/assembly/a;->a:Z

    return p0
.end method

.method static synthetic d(Lcom/bytedance/crash/runtime/assembly/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->o:J

    return-wide v0
.end method

.method static synthetic d(Lcom/bytedance/crash/runtime/assembly/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->u:J

    return-wide p1
.end method

.method static synthetic d(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->t:Ljava/lang/String;

    return-object p1
.end method

.method private d()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->g:Landroid/app/Application;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/runtime/assembly/a$3;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/runtime/assembly/a$3;-><init>(Lcom/bytedance/crash/runtime/assembly/a;)V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->g:Landroid/app/Application;

    invoke-virtual {v1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method

.method static synthetic e(Lcom/bytedance/crash/runtime/assembly/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->y:J

    return-wide p1
.end method

.method static synthetic e(Lcom/bytedance/crash/runtime/assembly/a;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->v:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic e(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->i:Ljava/util/List;

    return-object p0
.end method

.method private e()Lorg/json/JSONArray;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->h:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->i:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/util/List;Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method static synthetic f(Lcom/bytedance/crash/runtime/assembly/a;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->w:J

    return-wide p1
.end method

.method static synthetic f(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->m:Ljava/util/ArrayList;

    return-object p0
.end method

.method private f()Lorg/json/JSONArray;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->j:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->k:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/util/List;Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method static synthetic g(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->p:Ljava/lang/String;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/crash/runtime/assembly/a;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/runtime/assembly/a;->z:Lcom/bytedance/crash/runtime/assembly/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/runtime/assembly/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/runtime/assembly/a;->z:Lcom/bytedance/crash/runtime/assembly/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bytedance/crash/runtime/assembly/a;-><init>(Landroid/app/Application;)V

    sput-object v1, Lcom/bytedance/crash/runtime/assembly/a;->z:Lcom/bytedance/crash/runtime/assembly/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/runtime/assembly/a;->z:Lcom/bytedance/crash/runtime/assembly/a;

    return-object v0
.end method

.method public static getLaunchMode()I
    .locals 2

    sget v0, Lcom/bytedance/crash/runtime/assembly/a;->d:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-boolean v0, Lcom/bytedance/crash/runtime/assembly/a;->e:Z

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    :cond_0
    return v1

    :cond_1
    return v0
.end method

.method public static getLaunchTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/runtime/assembly/a;->f:J

    return-wide v0
.end method

.method static synthetic h(Lcom/bytedance/crash/runtime/assembly/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->q:J

    return-wide v0
.end method

.method static synthetic i(Lcom/bytedance/crash/runtime/assembly/a;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->B:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->B:I

    return v0
.end method

.method static synthetic j(Lcom/bytedance/crash/runtime/assembly/a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->x:Z

    return p0
.end method

.method static synthetic k(Lcom/bytedance/crash/runtime/assembly/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->s:J

    return-wide v0
.end method

.method static synthetic l(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->t:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic m(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->r:Ljava/lang/String;

    return-object p0
.end method

.method public static markFirstLaunch()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/runtime/assembly/a;->e:Z

    return-void
.end method

.method static synthetic n(Lcom/bytedance/crash/runtime/assembly/a;)I
    .locals 2

    iget v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->B:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->B:I

    return v0
.end method

.method static synthetic o(Lcom/bytedance/crash/runtime/assembly/a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->B:I

    return p0
.end method

.method static synthetic p(Lcom/bytedance/crash/runtime/assembly/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->u:J

    return-wide v0
.end method

.method static synthetic q(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->v:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic r(Lcom/bytedance/crash/runtime/assembly/a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->w:J

    return-wide v0
.end method

.method static synthetic s(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->j:Ljava/util/List;

    return-object p0
.end method

.method static synthetic t(Lcom/bytedance/crash/runtime/assembly/a;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/runtime/assembly/a;->k:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public backgroundTime()J
    .locals 4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->y:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public getActivityLife()Lorg/json/JSONArray;
    .locals 3

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->l:Ljava/util/LinkedList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/runtime/assembly/a$a;

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/assembly/a$a;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getActivityTrace()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->n:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->o:J

    invoke-direct {p0, v1, v2, v3}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "last_create_activity"

    invoke-static {v0, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->p:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->q:J

    invoke-direct {p0, v1, v2, v3}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "last_start_activity"

    invoke-static {v0, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->r:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->s:J

    invoke-direct {p0, v1, v2, v3}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "last_resume_activity"

    invoke-static {v0, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->t:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->u:J

    invoke-direct {p0, v1, v2, v3}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "last_pause_activity"

    invoke-static {v0, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/a;->v:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/assembly/a;->w:J

    invoke-direct {p0, v1, v2, v3}, Lcom/bytedance/crash/runtime/assembly/a;->a(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "last_stop_activity"

    invoke-static {v0, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "alive_activities"

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/assembly/a;->e()Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "finish_activities"

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/assembly/a;->f()Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public getAllActivities()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->m:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getLastResumeActivity()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->r:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isForeground()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/assembly/a;->x:Z

    return v0
.end method

.method public setCustomActivity(Lcom/bytedance/crash/outer/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->C:Lcom/bytedance/crash/outer/a;

    return-void
.end method

.method public setMaxCount(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/crash/runtime/assembly/a;->A:I

    return-void
.end method
