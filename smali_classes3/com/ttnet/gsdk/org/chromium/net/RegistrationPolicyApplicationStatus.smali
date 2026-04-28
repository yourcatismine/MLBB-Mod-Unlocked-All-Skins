.class public Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;
.super Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;
.source "RegistrationPolicyApplicationStatus.java"

# interfaces
.implements Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$ApplicationStateListener;


# instance fields
.field private mDestroyed:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;-><init>()V

    return-void
.end method


# virtual methods
.method protected destroy()V
    .locals 1

    iget-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;->mDestroyed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->unregisterApplicationStateListener(Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;->mDestroyed:Z

    return-void
.end method

.method protected init(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;->init(Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifierAutoDetect;)V

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->registerApplicationStateListener(Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;->onApplicationStateChange(I)V

    return-void
.end method

.method public onApplicationStateChange(I)V
    .locals 0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->hasVisibleActivities()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;->register()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/ttnet/gsdk/org/chromium/net/RegistrationPolicyApplicationStatus;->unregister()V

    :goto_0
    return-void
.end method
