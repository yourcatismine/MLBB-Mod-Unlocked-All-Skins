.class public abstract Lcom/bytedance/apm/config/a;
.super Ljava/lang/Object;
.source "AbstractWidgetConfig.java"


# instance fields
.field private a:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/a;->a:Z

    return-void
.end method


# virtual methods
.method public isSwitchOn()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/a;->a:Z

    return v0
.end method

.method public setSwitch(Z)Lcom/bytedance/apm/config/a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/a;->a:Z

    return-object p0
.end method
