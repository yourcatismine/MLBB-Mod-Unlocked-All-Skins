.class public Lcom/moba/unityplugin/AppIconSwitcher$AppIconSwitcherTearDownBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AppIconSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/AppIconSwitcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppIconSwitcherTearDownBroadcastReceiver"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppIconTearDownReceiver"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "AppIconTearDownReceiver"

    const-string v0, "onReceive"

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p1}, Lcom/moba/unityplugin/AppIconSwitcher;->resetIconInternal(Landroid/content/Context;)V

    return-void
.end method
