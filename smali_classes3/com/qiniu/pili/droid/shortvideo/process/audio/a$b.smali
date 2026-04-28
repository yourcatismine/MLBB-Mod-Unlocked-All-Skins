.class Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;
.super Ljava/lang/Object;
.source "MultiAudioComposer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->a(Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->z(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->b(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->b:Lcom/qiniu/pili/droid/shortvideo/process/audio/a;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/process/audio/a$b;->a:Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/process/audio/a;->c(Lcom/qiniu/pili/droid/shortvideo/process/audio/a;Lcom/qiniu/pili/droid/shortvideo/PLComposeItem;)V

    :goto_0
    return-void
.end method
