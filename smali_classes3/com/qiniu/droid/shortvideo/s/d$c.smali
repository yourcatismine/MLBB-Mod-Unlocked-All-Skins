.class Lcom/qiniu/droid/shortvideo/s/d$c;
.super Ljava/lang/Object;
.source "VideoFilterManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

.field final synthetic b:Lcom/qiniu/droid/shortvideo/s/d;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->b:Lcom/qiniu/droid/shortvideo/s/d;

    iput-object p2, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/s/d;->c(Lcom/qiniu/droid/shortvideo/s/d;)V

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->b:Lcom/qiniu/droid/shortvideo/s/d;

    invoke-static {v1, v0}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    iget-object v0, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->b:Lcom/qiniu/droid/shortvideo/s/d;

    iget-object v1, p0, Lcom/qiniu/droid/shortvideo/s/d$c;->a:Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->b(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/pili/droid/shortvideo/PLWatermarkSetting;)Lcom/qiniu/droid/shortvideo/p/d;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/qiniu/droid/shortvideo/s/d;->a(Lcom/qiniu/droid/shortvideo/s/d;Lcom/qiniu/droid/shortvideo/p/d;)Lcom/qiniu/droid/shortvideo/p/d;

    :cond_0
    return-void
.end method
