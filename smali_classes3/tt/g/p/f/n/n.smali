.class public Ltt/g/p/f/n/n;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static volatile a:Ltt/g/p/f/n/n; = null

.field public static b:Landroid/content/Context; = null

.field public static c:J = 0x0L

.field public static d:Ljava/lang/String; = ""

.field public static e:Ljava/lang/String; = ""

.field public static f:Z

.field public static g:Z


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

.method public static a()Ltt/g/p/f/n/n;
    .locals 2

    sget-object v0, Ltt/g/p/f/n/n;->a:Ltt/g/p/f/n/n;

    if-nez v0, :cond_1

    const-class v0, Ltt/g/p/f/n/n;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ltt/g/p/f/n/n;->a:Ltt/g/p/f/n/n;

    if-nez v1, :cond_0

    new-instance v1, Ltt/g/p/f/n/n;

    invoke-direct {v1}, Ltt/g/p/f/n/n;-><init>()V

    sput-object v1, Ltt/g/p/f/n/n;->a:Ltt/g/p/f/n/n;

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
    sget-object v0, Ltt/g/p/f/n/n;->a:Ltt/g/p/f/n/n;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;J)V
    .locals 0

    if-eqz p1, :cond_0

    sput-object p1, Ltt/g/p/f/n/n;->b:Landroid/content/Context;

    :cond_0
    sput-wide p2, Ltt/g/p/f/n/n;->c:J

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    sput-object p1, Ltt/g/p/f/n/n;->e:Ljava/lang/String;

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    :cond_1
    return-void
.end method

.method public a([B)V
    .locals 3

    :try_start_0
    new-instance v0, Ltt/g/p/f/n/o;

    sget-object v1, Ltt/g/p/f/n/n;->b:Landroid/content/Context;

    sget-object v2, Ltt/g/p/f/n/n;->d:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ltt/g/p/f/n/o;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2, p1}, Ltt/g/p/f/n/p;->a(II[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "CZL_META"

    const-string v0, "[-] a little bird cut off"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
