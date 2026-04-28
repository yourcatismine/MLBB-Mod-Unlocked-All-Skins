.class public Lcom/benchmark/strategy/BXStrategyPublish;
.super Ljava/lang/Object;
.source "BXStrategyPublish.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private mCallback:Lcom/benchmark/port/IBXStrategyCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/benchmark/port/IBXStrategyCallback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mDefaultValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mKey:Ljava/lang/String;

.field private mUpdateInterval:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;JLcom/benchmark/port/IBXStrategyCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;J",
            "Lcom/benchmark/port/IBXStrategyCallback<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p5}, Lcom/benchmark/strategy/BXStrategyPublish;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/benchmark/port/IBXStrategyCallback;)V

    iput-wide p3, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mUpdateInterval:J

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;Lcom/benchmark/port/IBXStrategyCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;",
            "Lcom/benchmark/port/IBXStrategyCallback<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mUpdateInterval:J

    iput-object p1, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mKey:Ljava/lang/String;

    iput-object p2, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mDefaultValue:Ljava/lang/Object;

    iput-object p3, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mCallback:Lcom/benchmark/port/IBXStrategyCallback;

    return-void
.end method


# virtual methods
.method public getDefaultValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mDefaultValue:Ljava/lang/Object;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mKey:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mUpdateInterval:J

    return-wide v0
.end method

.method public update(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/benchmark/strategy/BXStrategyPublish;->mCallback:Lcom/benchmark/port/IBXStrategyCallback;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/benchmark/port/IBXStrategyCallback;->update(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
