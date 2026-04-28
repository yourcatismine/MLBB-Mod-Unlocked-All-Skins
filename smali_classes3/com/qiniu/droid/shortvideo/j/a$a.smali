.class Lcom/qiniu/droid/shortvideo/j/a$a;
.super Ljava/lang/Object;
.source "GLThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/j/a;->a(Ljava/lang/Object;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Z

.field final synthetic c:Lcom/qiniu/droid/shortvideo/j/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/j/a;Ljava/lang/Object;Z)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->c:Lcom/qiniu/droid/shortvideo/j/a;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->a:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->c:Lcom/qiniu/droid/shortvideo/j/a;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;J)J

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->c:Lcom/qiniu/droid/shortvideo/j/a;

    new-instance v1, Lcom/qiniu/droid/shortvideo/n/d;

    iget-object v2, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->a:Ljava/lang/Object;

    iget-boolean v3, p0, Lcom/qiniu/droid/shortvideo/j/a$a;->b:Z

    invoke-direct {v1, v2, v3}, Lcom/qiniu/droid/shortvideo/n/d;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/j/a;->a(Lcom/qiniu/droid/shortvideo/j/a;Lcom/qiniu/droid/shortvideo/n/d;)Lcom/qiniu/droid/shortvideo/n/d;

    return-void
.end method
