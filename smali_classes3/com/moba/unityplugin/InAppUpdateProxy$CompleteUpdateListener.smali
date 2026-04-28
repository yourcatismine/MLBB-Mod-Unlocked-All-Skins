.class public interface abstract Lcom/moba/unityplugin/InAppUpdateProxy$CompleteUpdateListener;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/InAppUpdateProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CompleteUpdateListener"
.end annotation


# virtual methods
.method public abstract onComplete()V
.end method

.method public abstract onFailure(Ljava/lang/String;)V
.end method

.method public abstract onSuccess()V
.end method
