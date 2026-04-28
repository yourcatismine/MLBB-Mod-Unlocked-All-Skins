.class public interface abstract Lcom/moba/sdk/captcha/ICaptchaInterface;
.super Ljava/lang/Object;
.source "ICaptchaInterface.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/sdk/captcha/ICaptchaInterface$Default;,
        Lcom/moba/sdk/captcha/ICaptchaInterface$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.moba.sdk.captcha.ICaptchaInterface"


# virtual methods
.method public abstract setCallbackInterface(Lcom/moba/sdk/captcha/ICallbackInterface;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
