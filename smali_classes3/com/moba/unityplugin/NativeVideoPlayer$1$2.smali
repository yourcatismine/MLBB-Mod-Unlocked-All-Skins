.class Lcom/moba/unityplugin/NativeVideoPlayer$1$2;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$2;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    iget-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$2;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object p1, p1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {p1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$monFinished(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    const/4 p1, 0x0

    return p1
.end method
