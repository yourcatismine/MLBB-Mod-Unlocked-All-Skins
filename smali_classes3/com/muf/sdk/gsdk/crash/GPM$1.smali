.class Lcom/muf/sdk/gsdk/crash/GPM$1;
.super Ljava/lang/Object;
.source "GPM.java"

# interfaces
.implements Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/gsdk/crash/GPM;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpdate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/muf/sdk/gsdk/crash/GPM;->access$0()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string v1, "onDeviceConfigReadyListener, onUpdate, deviceId:%s,installId:%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "GPM"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p1}, Lcom/muf/sdk/gsdk/crash/GPM;->access$1(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/muf/sdk/gsdk/crash/GPM;->access$2(Ljava/lang/String;)V

    return-void
.end method
