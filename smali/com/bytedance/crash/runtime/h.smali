.class public Lcom/bytedance/crash/runtime/h;
.super Ljava/lang/Object;
.source "DefaultCommonParams.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultParams(Landroid/content/Context;)Lcom/bytedance/crash/runtime/d;
    .locals 2

    new-instance v0, Lcom/bytedance/crash/runtime/d;

    new-instance v1, Lcom/bytedance/crash/runtime/h$1;

    invoke-direct {v1}, Lcom/bytedance/crash/runtime/h$1;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/bytedance/crash/runtime/d;-><init>(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;)V

    return-object v0
.end method
