.class public Lcom/bytedance/watson/assist/api/b;
.super Ljava/lang/Object;
.source "AssistStatFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Landroid/content/Context;)Lcom/bytedance/watson/assist/api/c;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/watson/assist/core/a;->getInstance(Landroid/content/Context;)Lcom/bytedance/watson/assist/core/a;

    move-result-object p0

    return-object p0
.end method
