.class Lcom/qiniu/pili/droid/shortvideo/core/s$a;
.super Ljava/lang/Object;
.source "TransitionMakerCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/s;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/s;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/s;J)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/s;

    iput-wide p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$a;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->a(Lcom/qiniu/pili/droid/shortvideo/core/s;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/s;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/s;->b(Lcom/qiniu/pili/droid/shortvideo/core/s;)Landroid/os/Handler;

    move-result-object v0

    iget-wide v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/s$a;->a:J

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
