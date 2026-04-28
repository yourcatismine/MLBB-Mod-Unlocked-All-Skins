.class Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;
.super Ljava/lang/Object;
.source "VideoSinkAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->release()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;->this$0:Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;->this$0:Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-static {v0}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->access$000(Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;)Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;->this$0:Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-static {v0}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->access$000(Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;)Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    move-result-object v0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->onStop()V

    iget-object v0, p0, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter$1;->this$0:Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;

    invoke-static {v0}, Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;->access$000(Lcom/ss/bytertc/engine/adapter/VideoSinkAdapter;)Lcom/ss/bytertc/engine/mediaio/IVideoSink;

    move-result-object v0

    invoke-interface {v0}, Lcom/ss/bytertc/engine/mediaio/IVideoSink;->onDispose()V

    :cond_0
    return-void
.end method
