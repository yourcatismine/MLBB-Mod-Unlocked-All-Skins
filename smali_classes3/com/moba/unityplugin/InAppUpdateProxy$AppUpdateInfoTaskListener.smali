.class public interface abstract Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInfoTaskListener;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/InAppUpdateProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AppUpdateInfoTaskListener"
.end annotation


# virtual methods
.method public abstract onComplete(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
.end method

.method public abstract onFailure(Ljava/lang/String;)V
.end method

.method public abstract onSuccess(Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V
.end method
