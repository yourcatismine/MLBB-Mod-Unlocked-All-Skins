.class final Lcom/bytedance/apm/launch/g$1;
.super Ljava/lang/Object;
.source "LaunchModeTrigger.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IActivityLifeObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/launch/g;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/launch/g;->a(J)J

    const/4 p1, 0x1

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-static {p2}, Lcom/bytedance/apm/launch/g;->c(Z)Z

    invoke-static {p1}, Lcom/bytedance/apm/launch/g;->b(Z)Z

    return-void
.end method

.method public onActivityPause(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm/launch/g;->b(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onActivityResume(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/launch/g;->b(J)J

    return-void
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    const/4 p1, 0x1

    invoke-static {p1}, Lcom/bytedance/apm/launch/g;->a(Z)Z

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/bytedance/apm/launch/g;->b(Z)Z

    const-string p1, ""

    invoke-static {p1}, Lcom/bytedance/apm/launch/g;->a(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm/launch/g;->a(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
