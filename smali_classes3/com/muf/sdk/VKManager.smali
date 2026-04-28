.class public Lcom/muf/sdk/VKManager;
.super Ljava/lang/Object;
.source "VKManager.java"


# static fields
.field private static mDebug:Z = false

.field private static mTAG:Ljava/lang/String; = "VKManager"

.field private static staticVK:Lcom/muf/sdk/SDKVK;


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

.method public static GetFriendList()V
    .locals 4

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "VK GetFriendList"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "Need Init VK First"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/muf/sdk/SDKVK;->VKGetFriendList()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v1, :cond_3

    sget-object v1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VK GetFriendList, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static GetValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    :try_start_0
    sget-object v1, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    sget-boolean v1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VK GetValue, key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v1, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    invoke-virtual {v1, p0}, Lcom/muf/sdk/SDKVK;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    sget-boolean v1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VK GetValue, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v0
.end method

.method public static Init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "VK Init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_1

    new-instance v0, Lcom/muf/sdk/SDKVK;

    invoke-direct {v0, p0}, Lcom/muf/sdk/SDKVK;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    sget-boolean p0, Lcom/muf/sdk/VKManager;->mDebug:Z

    invoke-virtual {v0, p0}, Lcom/muf/sdk/SDKVK;->setDebug(Z)V

    sget-object p0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    invoke-virtual {p0, p1, p2, p3}, Lcom/muf/sdk/SDKVK;->configDeveloperInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-boolean p0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz p0, :cond_2

    sget-object p0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string p1, "VK Init Twice"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz p1, :cond_2

    sget-object p1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "VK Init, error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public static Login()V
    .locals 4

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "VK Login"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "Need Init VK First"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/muf/sdk/SDKVK;->login()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v1, :cond_3

    sget-object v1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VK Login, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static Logout()V
    .locals 4

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "VK Logout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "Need Init VK First"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/muf/sdk/SDKVK;->logout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v1, :cond_3

    sget-object v1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VK Logout, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static SendMessage(Ljava/util/HashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VK SendMessage, parameters: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/util/HashMap;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_2

    sget-boolean p0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz p0, :cond_1

    sget-object p0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v0, "Need Init VK First"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0, p0}, Lcom/muf/sdk/SDKVK;->SendMessage(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VK SendMessage, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static SetCallback(Ljava/lang/String;)V
    .locals 3

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VK SetCallback: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_2

    sget-boolean p0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz p0, :cond_1

    sget-object p0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v0, "Need Init VK First"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0, p0}, Lcom/muf/sdk/SDKVK;->setGameObjectName(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VK SetCallback, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/VKManager;->mDebug:Z

    return-void
.end method

.method public static Share(Ljava/util/HashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v1, "VK Share"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v0, :cond_2

    sget-boolean p0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz p0, :cond_1

    sget-object p0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v0, "Need Init VK First"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v0, p0}, Lcom/muf/sdk/SDKVK;->Share(Ljava/util/HashMap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean v0, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VK Share, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public static onActivityResult(IILandroid/content/Intent;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    if-nez v1, :cond_0

    return v0

    :cond_0
    sget-boolean v1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    const-string v2, "VK onActivityResult"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v1, Lcom/muf/sdk/VKManager;->staticVK:Lcom/muf/sdk/SDKVK;

    invoke-virtual {v1, p0, p1, p2}, Lcom/muf/sdk/SDKVK;->onActivityResult(IILandroid/content/Intent;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/VKManager;->mDebug:Z

    if-eqz p1, :cond_2

    sget-object p1, Lcom/muf/sdk/VKManager;->mTAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "VK onActivityResult, error: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return v0
.end method
