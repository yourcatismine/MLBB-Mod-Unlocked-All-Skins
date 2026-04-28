.class public Lcom/bytedance/apm/launch/g;
.super Ljava/lang/Object;
.source "LaunchModeTrigger.java"


# static fields
.field private static a:Z = false

.field private static b:Z = false

.field private static c:Z = false

.field private static d:Ljava/lang/String; = ""

.field private static e:Ljava/lang/String; = ""

.field private static f:Landroid/content/Intent;

.field private static g:J

.field private static h:J

.field private static i:Lcom/bytedance/apm/launch/a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/launch/g;->g:J

    return-wide p0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/launch/g;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/launch/g;->a:Z

    return p0
.end method

.method static synthetic b(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/launch/g;->h:J

    return-wide p0
.end method

.method static synthetic b(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/launch/g;->e:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/launch/g;->c:Z

    return p0
.end method

.method static synthetic c(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/launch/g;->b:Z

    return p0
.end method

.method public static getLaunchMode(Ljava/lang/String;)Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/bytedance/apm/launch/a;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    if-nez v0, :cond_3

    sget-object v0, Lcom/bytedance/apm/launch/g;->f:Landroid/content/Intent;

    if-eqz v0, :cond_0

    sget-object p0, Lcom/bytedance/apm/launch/a;->CLOD_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    invoke-static {}, Lcom/bytedance/apm/trace/b;->getTraceStartTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_0
    sget-object v0, Lcom/bytedance/apm/launch/g;->e:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object p0, Lcom/bytedance/apm/launch/a;->UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_1
    sget-object v0, Lcom/bytedance/apm/launch/g;->d:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lcom/bytedance/apm/launch/a;->UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_2
    sget-object p0, Lcom/bytedance/apm/launch/a;->WARM_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    sget-wide v1, Lcom/bytedance/apm/launch/g;->g:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_3
    sget-boolean v0, Lcom/bytedance/apm/launch/g;->a:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/launch/g;->a:Z

    sget-object v0, Lcom/bytedance/apm/launch/g;->e:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object p0, Lcom/bytedance/apm/launch/a;->UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_4
    sget-object v0, Lcom/bytedance/apm/launch/g;->d:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    sget-object p0, Lcom/bytedance/apm/launch/a;->UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_5
    sget-boolean p0, Lcom/bytedance/apm/launch/g;->c:Z

    if-eqz p0, :cond_6

    sget-boolean v0, Lcom/bytedance/apm/launch/g;->b:Z

    if-nez v0, :cond_6

    sget-object p0, Lcom/bytedance/apm/launch/a;->WARM_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    sget-wide v1, Lcom/bytedance/apm/launch/g;->g:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_6
    if-nez p0, :cond_7

    sget-object p0, Lcom/bytedance/apm/launch/a;->HOT_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    sget-wide v1, Lcom/bytedance/apm/launch/g;->h:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_7
    sget-object p0, Lcom/bytedance/apm/launch/a;->UNKNOWN_LAUNCH:Lcom/bytedance/apm/launch/a;

    sput-object p0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    new-instance p0, Landroid/util/Pair;

    sget-object v0, Lcom/bytedance/apm/launch/g;->i:Lcom/bytedance/apm/launch/a;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static init()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/launch/i;->getFirstActivityIntent()Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/launch/g;->f:Landroid/content/Intent;

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/launch/g$1;

    invoke-direct {v1}, Lcom/bytedance/apm/launch/g$1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    return-void
.end method
