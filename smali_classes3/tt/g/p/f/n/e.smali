.class public Ltt/g/p/f/n/e;
.super Ljava/lang/Thread;
.source ""


# instance fields
.field a:Ltt/g/p/f/n/g;

.field b:Ltt/g/p/f/n/f;


# direct methods
.method public constructor <init>(Ltt/g/p/f/n/g;Ltt/g/p/f/n/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Ltt/g/p/f/n/e;->a:Ltt/g/p/f/n/g;

    iput-object p2, p0, Ltt/g/p/f/n/e;->b:Ltt/g/p/f/n/f;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Ltt/g/p/f/n/e;->a:Ltt/g/p/f/n/g;

    invoke-virtual {v0}, Ltt/g/p/f/n/g;->f()V

    iget-object v0, p0, Ltt/g/p/f/n/e;->b:Ltt/g/p/f/n/f;

    iget-object v1, p0, Ltt/g/p/f/n/e;->a:Ltt/g/p/f/n/g;

    invoke-virtual {v1}, Ltt/g/p/f/n/g;->c()Ltt/g/p/f/n/h;

    move-result-object v1

    invoke-interface {v0, v1}, Ltt/g/p/f/n/f;->a(Ltt/g/p/f/n/h;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Ltt/g/p/f/n/e;->b:Ltt/g/p/f/n/f;

    invoke-interface {v1, v0}, Ltt/g/p/f/n/f;->a(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method
