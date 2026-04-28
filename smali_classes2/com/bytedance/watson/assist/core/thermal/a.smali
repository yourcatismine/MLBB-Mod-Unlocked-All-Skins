.class public Lcom/bytedance/watson/assist/core/thermal/a;
.super Lcom/bytedance/watson/assist/core/b;
.source "ThermalInfoManager.java"


# instance fields
.field private c:Landroid/os/PowerManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/watson/assist/core/b;-><init>(Landroid/content/Context;Lcom/bytedance/watson/assist/api/c;)V

    iget-object p1, p0, Lcom/bytedance/watson/assist/core/thermal/a;->a:Landroid/content/Context;

    const-string p2, "power"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/bytedance/watson/assist/core/thermal/a;->c:Landroid/os/PowerManager;

    return-void
.end method


# virtual methods
.method public getCurrentThermalStatus()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/watson/assist/core/thermal/a;->c:Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
