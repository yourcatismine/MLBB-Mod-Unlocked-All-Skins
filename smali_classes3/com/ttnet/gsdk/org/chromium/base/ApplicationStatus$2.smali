.class Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;
.super Ljava/lang/Object;
.source "ApplicationStatus.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->initialize(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private checkCallback(Landroid/app/Activity;)V
    .locals 0

    sget-boolean p1, Lcom/ttnet/gsdk/org/chromium/base/BuildConfig;->DCHECK_IS_ON:Z

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->access$200(Landroid/app/Activity;I)V

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p2

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {p1, p2}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->createWindowCallbackProxy(Landroid/app/Activity;Landroid/view/Window$Callback;)Landroid/view/Window$Callback;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x6

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->access$200(Landroid/app/Activity;I)V

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;->checkCallback(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->access$200(Landroid/app/Activity;I)V

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;->checkCallback(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->access$200(Landroid/app/Activity;I)V

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;->checkCallback(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;->checkCallback(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->access$200(Landroid/app/Activity;I)V

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;->checkCallback(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus;->access$200(Landroid/app/Activity;I)V

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/base/ApplicationStatus$2;->checkCallback(Landroid/app/Activity;)V

    return-void
.end method
