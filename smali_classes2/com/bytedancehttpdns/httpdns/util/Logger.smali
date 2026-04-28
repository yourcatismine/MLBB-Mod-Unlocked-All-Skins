.class public Lcom/bytedancehttpdns/httpdns/util/Logger;
.super Ljava/lang/Object;
.source "Logger.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "veHttpDns"

.field static mLevel:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .locals 1

    const-string v0, "veHttpDns"

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method

.method public static debug()Z
    .locals 2

    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static e(Ljava/lang/String;)V
    .locals 1

    const-string v0, "veHttpDns"

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x6

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x6

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method

.method public static getLogLevel()I
    .locals 1

    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    return v0
.end method

.method public static i(Ljava/lang/String;)V
    .locals 1

    const-string v0, "veHttpDns"

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x4

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x4

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method

.method public static setLogLevel(I)V
    .locals 0

    sput p0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    return-void
.end method

.method public static v(Ljava/lang/String;)V
    .locals 1

    const-string v0, "veHttpDns"

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .locals 1

    const-string v0, "veHttpDns"

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x5

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/bytedancehttpdns/httpdns/util/Logger;->mLevel:I

    const/4 v1, 0x5

    if-gt v0, v1, :cond_1

    invoke-static {p0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-void
.end method
