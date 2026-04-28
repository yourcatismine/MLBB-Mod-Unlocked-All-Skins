.class public Lcom/moba/unityplugin/AppIconSwitcher$AppIconSwitcherBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AppIconSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/AppIconSwitcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppIconSwitcherBroadcastReceiver"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppIconReceiver"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "AppIconReceiver"

    const-string v1, "onReceive"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p1, p2}, Lcom/moba/unityplugin/AppIconSwitcher;->-$$Nest$smhandleIconUpdate(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
