.class public Lcom/muf/sdk/oaidutil/Util;
.super Ljava/lang/Object;
.source "Util.java"


# static fields
.field private static iLogger:Lcom/adjust/sdk/ILogger;

.field private static oaid:Ljava/lang/String;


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

.method public static GetOAID(Landroid/app/Activity;)Ljava/lang/String;
    .locals 4

    sget-object v0, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    return-object p0

    :cond_0
    const-string v0, "__muf_oaid_util__"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "oaid"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    sget-object p0, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    return-object p0

    :cond_1
    sget-object v3, Lcom/muf/sdk/oaidutil/Util;->iLogger:Lcom/adjust/sdk/ILogger;

    if-eqz v3, :cond_2

    return-object v2

    :cond_2
    new-instance v3, Lcom/muf/sdk/oaidutil/Util$1;

    invoke-direct {v3}, Lcom/muf/sdk/oaidutil/Util$1;-><init>()V

    sput-object v3, Lcom/muf/sdk/oaidutil/Util;->iLogger:Lcom/adjust/sdk/ILogger;

    invoke-static {p0, v3}, Lcom/adjust/sdk/oaid/Util;->getOaidParameters(Landroid/content/Context;Lcom/adjust/sdk/ILogger;)Ljava/util/Map;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    sput-object p0, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v0, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object p0, Lcom/muf/sdk/oaidutil/Util;->oaid:Ljava/lang/String;

    return-object p0

    :cond_3
    return-object v2
.end method
