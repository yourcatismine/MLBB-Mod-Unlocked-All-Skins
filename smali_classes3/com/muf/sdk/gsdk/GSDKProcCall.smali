.class public Lcom/muf/sdk/gsdk/GSDKProcCall;
.super Ljava/lang/Object;
.source "GSDKProcCall.java"


# static fields
.field private static done:Z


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

.method public static onCreate()V
    .locals 3

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/gsdk/GSDKProcCall;->done:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->getApplication()Landroid/app/Application;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-class v1, Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/AndroidUtile;->initGPM(Landroid/app/Application;Ljava/lang/String;Z)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/muf/sdk/gsdk/GSDKProcCall;->done:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
