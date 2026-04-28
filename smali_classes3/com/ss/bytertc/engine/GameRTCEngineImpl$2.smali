.class Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;
.super Ljava/lang/Object;
.source "GameRTCEngineImpl.java"

# interfaces
.implements Lcom/ss/bytertc/engine/AudioFocusManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/GameRTCEngineImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;


# direct methods
.method constructor <init>(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public higherVolume()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v2, "native engine is invalid, lowerVolume failed."

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v3}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$300(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetPlaybackVolume(JI)I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public lowerVolume()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v2, "native engine is invalid, lowerVolume failed."

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const/16 v3, 0xa

    invoke-static {v1, v2, v3}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeSetPlaybackVolume(JI)I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public startMicrophone()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v2, "native engine is invalid, enableMicrophone failed."

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$200(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v3}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v3

    iget-object v5, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v5}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$200(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-static {v3, v4, v2, v5}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableMicrophone(JLjava/lang/String;Z)I

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public startSpeakerphone()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v2, "native engine is invalid, enableMicrophone failed."

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$100(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v3}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v3

    iget-object v5, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v5}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$100(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-static {v3, v4, v2, v5}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableSpeakerphone(JLjava/lang/String;Z)I

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public stopMicrophone()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v2, "native engine is invalid, enableMicrophone failed."

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$200(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v3}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v3

    const/4 v5, 0x0

    invoke-static {v3, v4, v2, v5}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableMicrophone(JLjava/lang/String;Z)I

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public stopSpeakerphone()V
    .locals 6

    iget-object v0, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-string v1, "GameRTCEngineImpl"

    const-string v2, "native engine is invalid, enableMicrophone failed."

    invoke-static {v1, v2}, Lcom/ss/bytertc/engine/utils/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v1}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$100(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/ss/bytertc/engine/GameRTCEngineImpl$2;->this$0:Lcom/ss/bytertc/engine/GameRTCEngineImpl;

    invoke-static {v3}, Lcom/ss/bytertc/engine/GameRTCEngineImpl;->access$000(Lcom/ss/bytertc/engine/GameRTCEngineImpl;)J

    move-result-wide v3

    const/4 v5, 0x0

    invoke-static {v3, v4, v2, v5}, Lcom/ss/bytertc/engine/NativeGameFunctions;->nativeEnableSpeakerphone(JLjava/lang/String;Z)I

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method
