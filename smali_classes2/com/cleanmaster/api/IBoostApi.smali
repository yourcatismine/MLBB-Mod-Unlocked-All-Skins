.class public interface abstract Lcom/cleanmaster/api/IBoostApi;
.super Ljava/lang/Object;
.source "IBoostApi.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cleanmaster/api/IBoostApi$Default;,
        Lcom/cleanmaster/api/IBoostApi$Stub;
    }
.end annotation


# virtual methods
.method public abstract setBoostListener(Lcom/cleanmaster/api/IBoostListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract startBoost(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
