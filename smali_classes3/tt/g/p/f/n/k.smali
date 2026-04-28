.class public Ltt/g/p/f/n/k;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltt/g/p/f/n/k$b;,
        Ltt/g/p/f/n/k$c;
    }
.end annotation


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ltt/g/p/f/n/l$b;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ltt/g/p/f/n/k$c;

.field private c:Ltt/g/p/f/n/k$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltt/g/p/f/n/k;->a:Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Ltt/g/p/f/n/k;->b:Ltt/g/p/f/n/k$c;

    iput-object v0, p0, Ltt/g/p/f/n/k;->c:Ltt/g/p/f/n/k$b;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    invoke-direct {p0, p1}, Ltt/g/p/f/n/k;->b(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Ltt/g/p/f/n/k;->a(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .locals 3

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Ltt/g/p/f/n/k$b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ltt/g/p/f/n/k$b;-><init>(Ltt/g/p/f/n/k;Ltt/g/p/f/n/k$a;)V

    iput-object v1, p0, Ltt/g/p/f/n/k;->c:Ltt/g/p/f/n/k$b;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic a(Ltt/g/p/f/n/k;Z)V
    .locals 0

    invoke-direct {p0, p1}, Ltt/g/p/f/n/k;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .locals 2

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x3

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/gameprotect/o;->a(J)V

    iget-object v0, p0, Ltt/g/p/f/n/k;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltt/g/p/f/n/l$b;

    if-eqz p1, :cond_1

    invoke-interface {v1}, Ltt/g/p/f/n/l$b;->a()V

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Ltt/g/p/f/n/l$b;->b()V

    goto :goto_1

    :cond_2
    return-void
.end method

.method private b(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Ltt/g/p/f/n/k$c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ltt/g/p/f/n/k$c;-><init>(Ltt/g/p/f/n/k;Ltt/g/p/f/n/k$a;)V

    iput-object v0, p0, Ltt/g/p/f/n/k;->b:Ltt/g/p/f/n/k$c;

    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v1, p0, Ltt/g/p/f/n/k;->b:Ltt/g/p/f/n/k$c;

    invoke-virtual {p1, v0, v1}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
