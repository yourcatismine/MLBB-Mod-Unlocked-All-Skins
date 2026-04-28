.class public Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$AppStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PowerMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppStateReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$000()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-wide/16 v2, 0x2710

    if-nez p2, :cond_2

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$100()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$300()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$400()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_1
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$500()J

    move-result-wide p1

    sub-long p1, v0, p1

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$502(J)J

    cmp-long v0, p1, v2

    if-lez v0, :cond_3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object p1

    invoke-interface {p1}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onSuspend()V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$200()J

    move-result-wide p1

    sub-long p1, v0, p1

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->access$202(J)J

    cmp-long v0, p1, v2

    if-lez v0, :cond_3

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitorJni;->get()Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;

    move-result-object p1

    invoke-interface {p1}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor$Natives;->onResume()V

    :cond_3
    :goto_1
    return-void
.end method
