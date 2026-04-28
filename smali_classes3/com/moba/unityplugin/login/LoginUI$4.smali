.class Lcom/moba/unityplugin/login/LoginUI$4;
.super Ljava/lang/Object;
.source "LoginUI.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/LoginUI;->onFinish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/login/LoginUI;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/login/LoginUI;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$4;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$4;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    invoke-static {p1}, Lcom/moba/unityplugin/login/LoginUI;->-$$Nest$fgetuiVisiable(Lcom/moba/unityplugin/login/LoginUI;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$4;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/moba/unityplugin/login/LoginUI;->-$$Nest$fput_dismiss(Lcom/moba/unityplugin/login/LoginUI;Z)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$4;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    invoke-static {p1}, Lcom/moba/unityplugin/login/LoginUI;->-$$Nest$fgetactivity(Lcom/moba/unityplugin/login/LoginUI;)Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const-string p1, "LoginUI"

    const-string v0, "onFinish, onAnimationEnd.."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$4;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    invoke-static {p1}, Lcom/moba/unityplugin/login/LoginUI;->-$$Nest$fgetactivity(Lcom/moba/unityplugin/login/LoginUI;)Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/moba/unityplugin/login/LoginUI$4$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/login/LoginUI$4$1;-><init>(Lcom/moba/unityplugin/login/LoginUI$4;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$4;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/moba/unityplugin/login/LoginUI;->-$$Nest$fput_dismiss(Lcom/moba/unityplugin/login/LoginUI;Z)V

    return-void
.end method
