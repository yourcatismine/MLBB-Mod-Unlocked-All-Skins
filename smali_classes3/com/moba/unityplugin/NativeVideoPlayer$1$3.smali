.class Lcom/moba/unityplugin/NativeVideoPlayer$1$3;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayer$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayer$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object p1, p1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {p1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$1$3;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
