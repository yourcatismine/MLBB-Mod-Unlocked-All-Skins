.class Ltt/g/p/f/n/k$c;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltt/g/p/f/n/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Ltt/g/p/f/n/k;


# direct methods
.method private constructor <init>(Ltt/g/p/f/n/k;)V
    .locals 0

    iput-object p1, p0, Ltt/g/p/f/n/k$c;->a:Ltt/g/p/f/n/k;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ltt/g/p/f/n/k;Ltt/g/p/f/n/k$a;)V
    .locals 0

    invoke-direct {p0, p1}, Ltt/g/p/f/n/k$c;-><init>(Ltt/g/p/f/n/k;)V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 1

    iget-object p1, p0, Ltt/g/p/f/n/k$c;->a:Ltt/g/p/f/n/k;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ltt/g/p/f/n/k;->a(Ltt/g/p/f/n/k;Z)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 1

    iget-object p1, p0, Ltt/g/p/f/n/k$c;->a:Ltt/g/p/f/n/k;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ltt/g/p/f/n/k;->a(Ltt/g/p/f/n/k;Z)V

    return-void
.end method
