.class public Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;
.super Ljava/lang/Object;
.source "InAppUpdateProxy.java"

# interfaces
.implements Lcom/google/android/play/core/install/InstallStateUpdatedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/InAppUpdateProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppUpdateInstallStateUpdatedListener"
.end annotation


# instance fields
.field private mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;->mName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public onFailure(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onStateUpdate(Lcom/google/android/play/core/install/InstallState;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onStateUpdate(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/google/android/play/core/install/InstallState;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/InAppUpdateProxy$AppUpdateInstallStateUpdatedListener;->onStateUpdate(Lcom/google/android/play/core/install/InstallState;)V

    return-void
.end method
