.class public interface abstract Lcom/moba/unityplugin/CleanMaster$ICleanListener;
.super Ljava/lang/Object;
.source "CleanMaster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/CleanMaster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ICleanListener"
.end annotation


# virtual methods
.method public abstract onCleanFinished(Lcom/moba/unityplugin/CleanMaster;I)V
.end method

.method public abstract onCleanInProgress(Lcom/moba/unityplugin/CleanMaster;Ljava/lang/String;)V
.end method

.method public abstract onCleanStarted(Lcom/moba/unityplugin/CleanMaster;)V
.end method
