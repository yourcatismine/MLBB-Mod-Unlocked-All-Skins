.class Lcom/moba/unityplugin/MobaGameRestartActivity$1;
.super Ljava/util/TimerTask;
.source "MobaGameRestartActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/MobaGameRestartActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/MobaGameRestartActivity;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/MobaGameRestartActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/MobaGameRestartActivity$1;->this$0:Lcom/moba/unityplugin/MobaGameRestartActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/MobaGameRestartActivity$1$1;-><init>(Lcom/moba/unityplugin/MobaGameRestartActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
