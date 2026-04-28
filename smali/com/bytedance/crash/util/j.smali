.class public Lcom/bytedance/crash/util/j;
.super Ljava/lang/Object;
.source "EncryptUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static encrypt([B)[B
    .locals 1

    array-length v0, p0

    invoke-static {p0, v0}, Lcom/bytedance/frameworks/core/encrypt/c;->encrypt([BI)[B

    move-result-object p0

    return-object p0
.end method
