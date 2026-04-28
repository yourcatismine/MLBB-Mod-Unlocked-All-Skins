.class public Lcom/ss/android/c;
.super Ljava/lang/Object;
.source "CountryCommomParams.java"


# static fields
.field private static a:Ljava/lang/String;

.field private static b:Ljava/lang/String;

.field private static c:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAppLanguage()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/c;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppRegion()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ss/android/c;->c:Ljava/lang/String;

    return-object v0
.end method

.method public static setAppLanguage(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/ss/android/c;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sput-object p0, Lcom/ss/android/c;->b:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public static setAppRegion(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/ss/android/c;->c:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sput-object p0, Lcom/ss/android/c;->c:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public static setGoogleAID(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/bytedance/common/utility/o;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/ss/android/c;->a:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sput-object p0, Lcom/ss/android/c;->a:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method
