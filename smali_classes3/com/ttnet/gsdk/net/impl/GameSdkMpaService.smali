.class public abstract Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;
.super Ljava/lang/Object;
.source "GameSdkMpaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;,
        Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract command(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract init()V
.end method

.method public abstract registerCallbacks(Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;)V
.end method

.method public abstract setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation
.end method

.method public abstract start(Ljava/lang/String;)V
.end method

.method public abstract stop(Ljava/lang/String;)V
.end method
