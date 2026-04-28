.class Ltt/g/p/f/n/k$b;
.super Landroid/content/BroadcastReceiver;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltt/g/p/f/n/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Ltt/g/p/f/n/k;


# direct methods
.method private constructor <init>(Ltt/g/p/f/n/k;)V
    .locals 0

    iput-object p1, p0, Ltt/g/p/f/n/k$b;->a:Ltt/g/p/f/n/k;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ltt/g/p/f/n/k;Ltt/g/p/f/n/k$a;)V
    .locals 0

    invoke-direct {p0, p1}, Ltt/g/p/f/n/k$b;-><init>(Ltt/g/p/f/n/k;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-static {p1}, Ltt/g/p/f/n/m;->a(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Ltt/g/p/f/n/k$b;->a:Ltt/g/p/f/n/k;

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ltt/g/p/f/n/k$b;->a:Ltt/g/p/f/n/k;

    const/4 p2, 0x0

    :goto_0
    invoke-static {p1, p2}, Ltt/g/p/f/n/k;->a(Ltt/g/p/f/n/k;Z)V

    return-void
.end method
