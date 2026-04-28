.class Lcom/qiniu/droid/shortvideo/s/a$a;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"

# interfaces
.implements Lcom/qiniu/droid/shortvideo/o/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/a;->b(IIIILjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/s/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$a;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$a;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$a;->a:Lcom/qiniu/droid/shortvideo/s/a;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/a;->b(Lcom/qiniu/droid/shortvideo/s/a;)V

    :cond_0
    return-void
.end method
