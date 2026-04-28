.class public Lcom/moba/unityplugin/AdjustHelper;
.super Ljava/lang/Object;
.source "AdjustHelper.java"


# static fields
.field private static TAG:Ljava/lang/String; = "AdjustHelper"

.field private static mDebug:Z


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

.method public static AppWillOpenUrl()V
    .locals 4

    invoke-static {}, Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;->GetDeepLinkUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/MobaGameUnityActivity;->GetDeepLinkUrl()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sget-boolean v1, Lcom/moba/unityplugin/AdjustHelper;->mDebug:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/moba/unityplugin/AdjustHelper;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AppWillOpenUrl, url: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {v0}, Lcom/adjust/sdk/Adjust;->appWillOpenUrl(Landroid/net/Uri;)V

    goto :goto_0

    :cond_3
    sget-boolean v0, Lcom/moba/unityplugin/AdjustHelper;->mDebug:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/moba/unityplugin/AdjustHelper;->TAG:Ljava/lang/String;

    const-string v1, "AppWillOpenUrl, url is null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    const-string v0, ""

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameMainActivityWithExtractor;->SetDeepLinkUrl(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/moba/unityplugin/MobaGameUnityActivity;->SetDeepLinkUrl(Ljava/lang/String;)V

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 2

    sput-boolean p0, Lcom/moba/unityplugin/AdjustHelper;->mDebug:Z

    sget-object p0, Lcom/moba/unityplugin/AdjustHelper;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SetDebug, mDebug: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/moba/unityplugin/AdjustHelper;->mDebug:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
