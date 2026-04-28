.class Lcom/qiniu/droid/shortvideo/m/a$b;
.super Ljava/lang/Object;
.source "GLContextWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/m/a;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[F

.field final synthetic b:[J

.field final synthetic c:J

.field final synthetic d:Lcom/qiniu/droid/shortvideo/m/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/m/a;[F[JJ)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/m/a$b;->a:[F

    iput-object p3, p0, Lcom/qiniu/droid/shortvideo/m/a$b;->b:[J

    iput-wide p4, p0, Lcom/qiniu/droid/shortvideo/m/a$b;->c:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/m/a$b;->d:Lcom/qiniu/droid/shortvideo/m/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/m/a;->h(Lcom/qiniu/droid/shortvideo/m/a;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/qiniu/droid/shortvideo/m/a$b$a;

    invoke-direct {v1, p0}, Lcom/qiniu/droid/shortvideo/m/a$b$a;-><init>(Lcom/qiniu/droid/shortvideo/m/a$b;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :goto_0
    return-void
.end method
