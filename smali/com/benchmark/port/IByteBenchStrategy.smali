.class public interface abstract Lcom/benchmark/port/IByteBenchStrategy;
.super Ljava/lang/Object;
.source "IByteBenchStrategy.java"


# virtual methods
.method public abstract containsKey(Ljava/lang/String;)Z
.end method

.method public abstract getDeviceFeature([Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)Ljava/lang/Boolean;
.end method

.method public abstract getRepoName()I
.end method

.method public abstract getSettings()Lcom/benchmark/settings/StrategySettings;
.end method

.method public abstract init(Lcom/benchmark/settings/StrategySettings;)I
.end method

.method public abstract isInit()Z
.end method

.method public abstract obtain(Ljava/lang/Class;)Lcom/benchmark/port/IBTCStrategy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/benchmark/port/IBTCStrategy;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation
.end method

.method public abstract obtainBoolStrategy(Ljava/lang/String;Z)Z
.end method

.method public abstract obtainBoolStrategy(Ljava/lang/String;ZZ)Z
.end method

.method public abstract obtainBoolStrategy(Ljava/lang/String;Z[Lcom/benchmark/port/BXFeatureParam;Z)Z
.end method

.method public abstract obtainFloatStrategy(Ljava/lang/String;F)F
.end method

.method public abstract obtainFloatStrategy(Ljava/lang/String;FZ)F
.end method

.method public abstract obtainFloatStrategy(Ljava/lang/String;F[Lcom/benchmark/port/BXFeatureParam;Z)F
.end method

.method public abstract obtainInStrategy(Ljava/lang/String;IZ)I
.end method

.method public abstract obtainIntStrategy(Ljava/lang/String;I)I
.end method

.method public abstract obtainIntStrategy(Ljava/lang/String;I[Lcom/benchmark/port/BXFeatureParam;Z)I
.end method

.method public abstract obtainLongStrategy(Ljava/lang/String;J)J
.end method

.method public abstract obtainLongStrategy(Ljava/lang/String;JZ)J
.end method

.method public abstract obtainLongStrategy(Ljava/lang/String;J[Lcom/benchmark/port/BXFeatureParam;Z)J
.end method

.method public abstract obtainStaticBoolStrategy(Ljava/lang/String;Z)Z
.end method

.method public abstract obtainStaticFloatStrategy(Ljava/lang/String;F)F
.end method

.method public abstract obtainStaticIntStrategy(Ljava/lang/String;I)I
.end method

.method public abstract obtainStaticLongStrategy(Ljava/lang/String;J)J
.end method

.method public abstract obtainStaticStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
.end method

.method public abstract obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;[Lcom/benchmark/port/BXFeatureParam;Z)Ljava/lang/String;
.end method

.method public abstract registerBoolStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract registerFloatStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Float;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract registerIntStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract registerLongStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Long;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract registerStrStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation
.end method

.method public abstract release()V
.end method

.method public abstract unregisterStrategy(Ljava/lang/String;)V
.end method
