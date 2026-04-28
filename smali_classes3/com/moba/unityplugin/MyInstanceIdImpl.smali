.class public Lcom/moba/unityplugin/MyInstanceIdImpl;
.super Ljava/lang/Object;
.source "MyInstanceIdImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MyInstanceIdImpl"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getToken()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->getToken()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static setToken(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/MyFirebaseInstanceIdService;->setToken(Ljava/lang/String;)V

    return-void
.end method
