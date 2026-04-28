.class public Lcom/bytedance/crash/util/e;
.super Ljava/lang/Object;
.source "DateUtils.java"


# static fields
.field private static a:Ljava/text/DateFormat;

.field private static b:Ljava/text/DateFormat;

.field private static c:Ljava/text/DateFormat;

.field private static d:Ljava/text/DateFormat;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljava/text/DateFormat;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/util/e;->d:Ljava/text/DateFormat;

    if-nez v0, :cond_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd@HH-mm-ss.SSS"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/bytedance/crash/util/e;->d:Ljava/text/DateFormat;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/util/e;->d:Ljava/text/DateFormat;

    return-object v0
.end method

.method public static getDateInstance()Ljava/text/DateFormat;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/util/e;->a:Ljava/text/DateFormat;

    if-nez v0, :cond_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/bytedance/crash/util/e;->a:Ljava/text/DateFormat;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/util/e;->a:Ljava/text/DateFormat;

    return-object v0
.end method

.method public static getDateMsInstance()Ljava/text/DateFormat;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/util/e;->b:Ljava/text/DateFormat;

    if-nez v0, :cond_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/bytedance/crash/util/e;->b:Ljava/text/DateFormat;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/util/e;->b:Ljava/text/DateFormat;

    return-object v0
.end method

.method public static getFileDateInstance()Ljava/text/DateFormat;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/util/e;->c:Ljava/text/DateFormat;

    if-nez v0, :cond_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd@HH-mm-ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/bytedance/crash/util/e;->c:Ljava/text/DateFormat;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/util/e;->c:Ljava/text/DateFormat;

    return-object v0
.end method
