.class Lcom/qiniu/droid/shortvideo/s/a$e;
.super Ljava/lang/Object;
.source "MultiItemComposer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/a;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/a;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/a$e;->b:Lcom/qiniu/droid/shortvideo/s/a;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/a$e;->b:Lcom/qiniu/droid/shortvideo/s/a;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/a$e;->a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/a;->a(Lcom/qiniu/droid/shortvideo/s/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    return-void
.end method
