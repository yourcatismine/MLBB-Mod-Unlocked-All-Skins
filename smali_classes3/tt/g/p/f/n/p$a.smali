.class Ltt/g/p/f/n/p$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltt/g/p/f/n/p;->a(II[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ltt/g/p/f/n/p;


# direct methods
.method constructor <init>(Ltt/g/p/f/n/p;)V
    .locals 0

    iput-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 4

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1}, Ltt/g/p/f/n/p;->a(Ltt/g/p/f/n/p;)I

    move-result p1

    iget-object v0, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {v0}, Ltt/g/p/f/n/p;->c(Ltt/g/p/f/n/p;)I

    move-result v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1, v1}, Ltt/g/p/f/n/p;->a(Ltt/g/p/f/n/p;Z)Z

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1, v1}, Ltt/g/p/f/n/p;->a(Ltt/g/p/f/n/p;I)I

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1}, Ltt/g/p/f/n/p;->d(Ltt/g/p/f/n/p;)Landroid/os/HandlerThread;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z

    return v1

    :cond_0
    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1}, Ltt/g/p/f/n/p;->e(Ltt/g/p/f/n/p;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1, v1}, Ltt/g/p/f/n/p;->a(Ltt/g/p/f/n/p;Z)Z

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1, v1}, Ltt/g/p/f/n/p;->a(Ltt/g/p/f/n/p;I)I

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1}, Ltt/g/p/f/n/p;->d(Ltt/g/p/f/n/p;)Landroid/os/HandlerThread;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quit()Z

    return v0

    :cond_1
    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1}, Ltt/g/p/f/n/p;->g(Ltt/g/p/f/n/p;)Landroid/os/Handler;

    move-result-object p1

    iget-object v2, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {v2}, Ltt/g/p/f/n/p;->f(Ltt/g/p/f/n/p;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x1

    int-to-long v2, v2

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    iget-object p1, p0, Ltt/g/p/f/n/p$a;->a:Ltt/g/p/f/n/p;

    invoke-static {p1}, Ltt/g/p/f/n/p;->b(Ltt/g/p/f/n/p;)I

    return v1
.end method
