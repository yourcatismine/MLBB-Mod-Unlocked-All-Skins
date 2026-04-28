.class public interface abstract Lcom/moba/unityplugin/SocialGooglePlayHelper$SignInListener;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SignInListener"
.end annotation


# virtual methods
.method public abstract onSignInFailed(Ljava/lang/String;)V
.end method

.method public abstract onSignInSilently()V
.end method

.method public abstract onSignInSucceeded(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method
