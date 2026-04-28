.class Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;
.super Ljava/lang/Thread;
.source "WebRtcAudioRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioRecordThread"
.end annotation


# instance fields
.field private volatile keepAlive:Z

.field private volatile lastThreadPriority:I

.field final synthetic this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;


# direct methods
.method public constructor <init>(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->keepAlive:Z

    invoke-static {p1}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I

    move-result p1

    iput p1, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->lastThreadPriority:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->lastThreadPriority:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioRecordThread"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getThreadInfo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", priority: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->lastThreadPriority:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WebRtcAudioRecord"

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v0

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eq v0, v3, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "AudioRecord.run failed: incorrect state :"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->keepAlive:Z

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3, v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$200(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->keepAlive:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->lastThreadPriority:I

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I

    move-result v3

    if-eq v0, v3, :cond_2

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$000(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->lastThreadPriority:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioUtils;->getThreadInfo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", priority update: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->lastThreadPriority:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;

    move-result-object v0

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v5}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v5

    invoke-virtual {v0, v3, v5}, Landroid/media/AudioRecord;->read(Ljava/nio/ByteBuffer;I)I

    move-result v0

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    if-ne v0, v3, :cond_5

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$400()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v5, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v5}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$500(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)[B

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :cond_3
    iget-boolean v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->keepAlive:Z

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$600(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)J

    move-result-wide v5

    invoke-static {v3, v0, v5, v6}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$700(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;IJ)V

    :cond_4
    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$800()Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iget-object v3, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$300(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    invoke-static {}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$800()Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;

    move-result-object v3

    new-instance v5, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioSamples;

    iget-object v6, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v6}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v5, v6, v0, v7}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioSamples;-><init>(Landroid/media/AudioRecord;[BLcom/bytedance/bae/webrtc/WebRtcAudioRecord$1;)V

    invoke-interface {v3, v5}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$WebRtcAudioRecordSamplesReadyCallback;->onWebRtcAudioRecordSamplesReady(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioSamples;)V

    goto/16 :goto_0

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "AudioRecord.read failed: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, -0x3

    if-ne v0, v5, :cond_1

    iput-boolean v4, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->keepAlive:Z

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0, v3}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$200(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_6
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->this$0:Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;

    invoke-static {v0}, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;->access$100(Lcom/bytedance/bae/webrtc/WebRtcAudioRecord;)Landroid/media/AudioRecord;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "AudioRecord.stop failed: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method

.method public stopThread()V
    .locals 2

    const-string v0, "WebRtcAudioRecord"

    const-string v1, "stopThread"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/bae/webrtc/WebRtcAudioRecord$AudioRecordThread;->keepAlive:Z

    return-void
.end method
