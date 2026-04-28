.class public abstract Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;
.super Ljava/lang/Object;
.source "GameSdkMnaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract isEnabled()Z
.end method

.method public abstract start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JI",
            "Ljava/lang/String;",
            "Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;",
            ")V"
        }
    .end annotation
.end method

.method public abstract stop(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
.end method
