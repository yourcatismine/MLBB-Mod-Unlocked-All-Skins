.class public Lcom/bytedance/common/utility/d;
.super Ljava/lang/Exception;
.source "CommonHttpException.java"


# instance fields
.field private a:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lcom/bytedance/common/utility/d;->a:I

    return-void
.end method


# virtual methods
.method public getResponseCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/common/utility/d;->a:I

    return v0
.end method
