.class public Lcom/moba/unityplugin/login/LoginMgr;
.super Ljava/lang/Object;
.source "LoginMgr.java"


# static fields
.field private static TAG:Ljava/lang/String; = "LoginMgr"

.field private static logic:Lcom/moba/unityplugin/login/LoginLogic;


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

.method public static getLogic()Lcom/moba/unityplugin/login/LoginLogic;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/login/LoginMgr;->logic:Lcom/moba/unityplugin/login/LoginLogic;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    const-string v0, "com.moba.unityplugin.login.LoginLogicImpl"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moba/unityplugin/login/LoginLogic;

    sput-object v0, Lcom/moba/unityplugin/login/LoginMgr;->logic:Lcom/moba/unityplugin/login/LoginLogic;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moba/unityplugin/login/LoginMgr;->TAG:Ljava/lang/String;

    const-string v1, "cannot find LoginLogicIml"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/login/LoginMgr;->logic:Lcom/moba/unityplugin/login/LoginLogic;

    return-object v0
.end method
