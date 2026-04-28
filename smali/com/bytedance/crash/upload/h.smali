.class Lcom/bytedance/crash/upload/h;
.super Ljava/io/DataOutputStream;
.source "DataWithoutCloseStream.java"


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    invoke-direct {p0, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method public realClose()V
    .locals 0

    invoke-super {p0}, Ljava/io/DataOutputStream;->close()V

    return-void
.end method
