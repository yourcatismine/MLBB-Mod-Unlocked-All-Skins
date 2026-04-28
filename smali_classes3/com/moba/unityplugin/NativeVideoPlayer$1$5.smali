.class Lcom/moba/unityplugin/NativeVideoPlayer$1$5;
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

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$5;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$5;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object p1, p1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {p1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$5;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object p1, p1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {p1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$monClosed(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    return-void
.end method
