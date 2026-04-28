.class Lcom/moba/unityplugin/MobaGameUnityActivity$3;
.super Ljava/lang/Object;
.source "MobaGameUnityActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameUnityActivity;->showExtractScreen()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v2

    add-int/lit8 v2, v2, 0x14

    invoke-static {v0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v0

    const/16 v2, 0x63

    if-lt v0, v2, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v2

    add-int/lit8 v2, v2, 0x5

    invoke-static {v0, v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v0

    if-le v0, v1, :cond_3

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;I)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractFakePercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v0, v0, v2

    float-to-int v0, v0

    iget-object v3, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v3}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRealPercent(Lcom/moba/unityplugin/MobaGameUnityActivity;)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v2

    float-to-int v2, v3

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractProgressBar(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/graphics/drawable/ClipDrawable;

    move-result-object v2

    mul-int/lit8 v3, v0, 0x64

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/ClipDrawable;->setLevel(I)Z

    iget-object v2, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v2}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractProgressBarLabel(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-lt v0, v1, :cond_5

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/Runnable;)V

    :cond_4
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fputmIsExtracting(Lcom/moba/unityplugin/MobaGameUnityActivity;Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mhideExtractScreen(Lcom/moba/unityplugin/MobaGameUnityActivity;)V

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    const-string v1, "onExtractFinished"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$mpreSetup(Lcom/moba/unityplugin/MobaGameUnityActivity;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractHandler(Lcom/moba/unityplugin/MobaGameUnityActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/MobaGameUnityActivity$3;->this$0:Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/MobaGameUnityActivity;->-$$Nest$fgetmExtractRunnable(Lcom/moba/unityplugin/MobaGameUnityActivity;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6
    :goto_1
    return-void
.end method
