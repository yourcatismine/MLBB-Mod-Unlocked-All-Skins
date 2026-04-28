.class Lcom/bytedance/apm/alog/c$a;
.super Ljava/lang/Object;
.source "DefaultAlogUploadStrategy.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/alog/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/bytedance/apm/alog/c$a;",
        ">;"
    }
.end annotation


# static fields
.field private static final d:J = -0x1L

.field private static final e:Ljava/lang/String; = "INVALID_FORMAT"


# instance fields
.field private a:Ljava/lang/String;

.field private b:J

.field private c:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/alog/c$a;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedance/apm/alog/c$a;->b:J

    iput-object p4, p0, Lcom/bytedance/apm/alog/c$a;->c:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/alog/c$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/alog/c$a;->b:J

    return-wide v0
.end method

.method static synthetic b(Lcom/bytedance/apm/alog/c$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/alog/c$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/alog/c$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/alog/c$a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static isValid(Lcom/bytedance/apm/alog/c$a;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/alog/c$a;->a:Ljava/lang/String;

    const-string v1, ".hot"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/bytedance/apm/alog/c$a;->a:Ljava/lang/String;

    const-string v0, "INVALID_FORMAT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static parseLogFile(Ljava/io/File;)Lcom/bytedance/apm/alog/c$a;
    .locals 8

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-wide/16 v2, -0x1

    :try_start_0
    array-length v4, v0

    const/4 v5, 0x4

    if-lt v4, v5, :cond_0

    const/4 v4, 0x3

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const/4 v6, 0x5

    aget-object v1, v0, v6

    goto :goto_0

    :cond_0
    array-length v4, v0

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    const/4 v4, 0x0

    aget-object v4, v0, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    aget-object v1, v0, v5

    move-wide v4, v6

    goto :goto_0

    :cond_1
    move-wide v4, v2

    :goto_0
    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_2

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v0, Lcom/bytedance/apm/alog/c$a;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, v4, v5, v1}, Lcom/bytedance/apm/alog/c$a;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    return-object v0

    :cond_2
    :try_start_1
    new-instance p0, Ljava/lang/NumberFormatException;

    invoke-direct {p0}, Ljava/lang/NumberFormatException;-><init>()V

    throw p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    new-instance p0, Lcom/bytedance/apm/alog/c$a;

    const-string v0, "INVALID_FORMAT"

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/bytedance/apm/alog/c$a;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public compareTo(Lcom/bytedance/apm/alog/c$a;)I
    .locals 4

    iget-wide v0, p1, Lcom/bytedance/apm/alog/c$a;->b:J

    iget-wide v2, p0, Lcom/bytedance/apm/alog/c$a;->b:J

    sub-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/bytedance/apm/alog/c$a;

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/alog/c$a;->compareTo(Lcom/bytedance/apm/alog/c$a;)I

    move-result p1

    return p1
.end method
