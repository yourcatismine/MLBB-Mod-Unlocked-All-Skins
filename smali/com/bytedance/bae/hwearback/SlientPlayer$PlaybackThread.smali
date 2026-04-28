.class Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;
.super Ljava/lang/Thread;
.source "SlientPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/hwearback/SlientPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PlaybackThread"
.end annotation


# instance fields
.field private isStop:Z

.field final synthetic this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;


# direct methods
.method constructor <init>(Lcom/bytedance/bae/hwearback/SlientPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->isStop:Z

    return-void
.end method


# virtual methods
.method public declared-synchronized closeThread()V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->isStop:Z

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->interrupt()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 8

    new-instance v7, Landroid/media/AudioTrack;

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-static {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->access$000(Lcom/bytedance/bae/hwearback/SlientPlayer;)I

    move-result v2

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-static {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->access$100(Lcom/bytedance/bae/hwearback/SlientPlayer;)I

    move-result v3

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-static {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->access$200(Lcom/bytedance/bae/hwearback/SlientPlayer;)I

    move-result v4

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-static {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->access$300(Lcom/bytedance/bae/hwearback/SlientPlayer;)I

    move-result v5

    const/4 v6, 0x1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    invoke-virtual {v7}, Landroid/media/AudioTrack;->play()V

    iget-object v0, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->this$0:Lcom/bytedance/bae/hwearback/SlientPlayer;

    invoke-static {v0}, Lcom/bytedance/bae/hwearback/SlientPlayer;->access$300(Lcom/bytedance/bae/hwearback/SlientPlayer;)I

    move-result v0

    new-array v1, v0, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    aput-byte v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-boolean v3, p0, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->isStop:Z

    if-nez v3, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/bae/hwearback/SlientPlayer$PlaybackThread;->isInterrupted()Z

    move-result v3

    if-nez v3, :cond_1

    :try_start_0
    invoke-virtual {v7, v1, v2, v0}, Landroid/media/AudioTrack;->write([BII)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    invoke-virtual {v7}, Landroid/media/AudioTrack;->stop()V

    invoke-virtual {v7}, Landroid/media/AudioTrack;->flush()V

    invoke-virtual {v7}, Landroid/media/AudioTrack;->release()V

    return-void
.end method
