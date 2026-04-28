.class public Lcom/benchmark/BTCHServiceManager;
.super Ljava/lang/Object;
.source "BTCHServiceManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BTCHServiceManager"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConfigurationByService()Lcom/benchmark/ByteBenchConfiguration;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getNetTag()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public static onEventReport(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public static onExceptionReport(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method
