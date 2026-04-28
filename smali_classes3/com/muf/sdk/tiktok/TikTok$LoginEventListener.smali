.class public interface abstract Lcom/muf/sdk/tiktok/TikTok$LoginEventListener;
.super Ljava/lang/Object;
.source "TikTok.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/tiktok/TikTok;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LoginEventListener"
.end annotation


# virtual methods
.method public abstract onFailed(ILjava/lang/String;)V
.end method

.method public abstract onSucceeded(Ljava/lang/String;)V
.end method
