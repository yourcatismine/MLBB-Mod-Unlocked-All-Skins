.class public Lcom/bytedance/gameprotect/o;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static varargs a(IJ[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/gameprotect/IlIlllIiI;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a([B)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/16 p0, 0x8

    const-wide/16 v1, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static a(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x4

    const-wide/16 v1, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(ILjava/lang/String;)V
    .locals 3

    int-to-long v0, p0

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, p0, v2

    const/4 p1, 0x7

    invoke-static {p1, v0, v1, p0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    int-to-long v0, p0

    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, p0, v2

    const/4 p1, 0x1

    aput-object p2, p0, p1

    const/16 p1, 0x9

    invoke-static {p1, v0, v1, p0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(J)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x5

    invoke-static {v1, p0, p1, v0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(JLjava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x2

    invoke-static {p2, p0, p1, v0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(JLjava/lang/String;[B)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-static {p2, p0, p1, v0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/Object;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/16 p0, 0xd

    const-wide/16 v1, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/bytedance/gameprotect/o;->a(IJ[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
