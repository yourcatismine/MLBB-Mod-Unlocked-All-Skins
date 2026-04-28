.class Lcom/moba/unityplugin/NativeVideoPlayer$3;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayer;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/NativeVideoPlayer;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$3;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
