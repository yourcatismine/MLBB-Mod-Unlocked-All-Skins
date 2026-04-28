.class Lorg/webrtc/RXPerformanceMonitorAndroid$3;
.super Landroid/content/BroadcastReceiver;
.source "RXPerformanceMonitorAndroid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/webrtc/RXPerformanceMonitorAndroid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string/jumbo p1, "status"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lorg/webrtc/RXPerformanceMonitorAndroid;->access$002(I)I

    invoke-static {}, Lorg/webrtc/RXPerformanceMonitorAndroid;->access$200()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo p2, "temperature"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lorg/webrtc/RXPerformanceMonitorAndroid;->access$102(I)I

    return-void
.end method
