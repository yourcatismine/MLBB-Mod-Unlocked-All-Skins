.class Lcom/moba/unityplugin/MobaGameUnityActivity$12;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->forceHideSplashScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameUnityActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmViewContainer(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/VideoView;->setVisibility(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmViewContainer(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/VideoView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/View;)V

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmViewContainer(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmSplashVideoImageView(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$12;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmSplashLogoView(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "forceHideSplashScreen, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MobaGameUnityActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method
