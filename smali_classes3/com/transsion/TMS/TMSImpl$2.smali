.class Lcom/transsion/TMS/TMSImpl$2;
.super Ljava/lang/Object;
.source "TMSImpl.java"

# interfaces
.implements Lcom/transsion/tms/sdk/TMSConnectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/transsion/TMS/TMSImpl;->Init(Landroid/app/Activity;)I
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
.method public onConnected()V
    .locals 2

    invoke-static {}, Lcom/transsion/TMS/TMSImpl;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, "Init onConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onDisconnected()V
    .locals 2

    invoke-static {}, Lcom/transsion/TMS/TMSImpl;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, "Init onDisconnected"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onServerBindFail()V
    .locals 2

    invoke-static {}, Lcom/transsion/TMS/TMSImpl;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, "Init onServerBindFail"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
