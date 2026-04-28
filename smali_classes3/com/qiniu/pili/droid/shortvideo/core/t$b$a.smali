.class Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;
.super Ljava/lang/Object;
.source "ViewRecorderCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/core/t$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/o/d;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/t$b;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/t$b;Lcom/qiniu/droid/shortvideo/o/d;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/t$b;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;->a:Lcom/qiniu/droid/shortvideo/o/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;->a:Lcom/qiniu/droid/shortvideo/o/d;

    invoke-virtual {v0}, Lcom/qiniu/droid/shortvideo/o/d;->a()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/t$b$a;->b:Lcom/qiniu/pili/droid/shortvideo/core/t$b;

    iget-object v0, v0, Lcom/qiniu/pili/droid/shortvideo/core/t$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/t;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/t;->b(Lcom/qiniu/pili/droid/shortvideo/core/t;)V

    return-void
.end method
