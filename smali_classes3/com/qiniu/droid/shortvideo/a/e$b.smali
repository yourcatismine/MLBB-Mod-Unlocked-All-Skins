.class Lcom/qiniu/droid/shortvideo/a/e$b;
.super Ljava/lang/Object;
.source "FocusManager.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusMoveCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/a/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/qiniu/droid/shortvideo/a/e;


# direct methods
.method constructor <init>(Lcom/qiniu/droid/shortvideo/a/e;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/droid/shortvideo/a/e$b;->a:Lcom/qiniu/droid/shortvideo/a/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoFocusMoving(ZLandroid/hardware/Camera;)V
    .locals 2

    sget-object p2, Lcom/qiniu/droid/shortvideo/u/e;->i:Lcom/qiniu/droid/shortvideo/u/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "auto focus move: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FocusManager"

    invoke-virtual {p2, v1, v0}, Lcom/qiniu/droid/shortvideo/u/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/qiniu/droid/shortvideo/a/e$b;->a:Lcom/qiniu/droid/shortvideo/a/e;

    invoke-static {p2}, Lcom/qiniu/droid/shortvideo/a/e;->b(Lcom/qiniu/droid/shortvideo/a/e;)Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;

    move-result-object p2

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/a/e$b;->a:Lcom/qiniu/droid/shortvideo/a/e;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/a/e;->b(Lcom/qiniu/droid/shortvideo/a/e;)Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;->onAutoFocusStart()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/qiniu/droid/shortvideo/a/e$b;->a:Lcom/qiniu/droid/shortvideo/a/e;

    invoke-static {p1}, Lcom/qiniu/droid/shortvideo/a/e;->b(Lcom/qiniu/droid/shortvideo/a/e;)Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/qiniu/pili/droid/shortvideo/PLFocusListener;->onAutoFocusStop()V

    :cond_1
    :goto_0
    return-void
.end method
