.class public Lcom/moba/unityplugin/SocialShareManager;
.super Ljava/lang/Object;
.source "SocialShareManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SocialShareManager"

.field private static mContext:Landroid/content/Context;

.field private static mDebug:Z

.field private static mGameObjectName:Ljava/lang/String;

.field private static mSocialShare:Lcom/moba/unityplugin/SocialShare;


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

.method public static Init(Landroid/content/Context;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/SocialShareManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static SetCallback(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/SocialShareManager;->mGameObjectName:Ljava/lang/String;

    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    invoke-static {p0}, Lcom/moba/unityplugin/SocialShare;->SetDebug(Z)V

    return-void
.end method

.method public static Setup()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mContext:Landroid/content/Context;

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "SocialShareManager"

    const-string v1, "Setup, context is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    sget-object v1, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    if-nez v1, :cond_2

    invoke-static {v0}, Lcom/moba/unityplugin/SocialShare;->getInstance(Landroid/content/Context;)Lcom/moba/unityplugin/SocialShare;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    :cond_2
    return-void
.end method

.method public static ShareMultipleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    const-string v1, "SocialShareManager"

    if-nez v0, :cond_1

    sget-boolean p0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz p0, :cond_0

    const-string/jumbo p0, "shareMultipleImage, mSocialShare is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    if-eqz p3, :cond_4

    :try_start_0
    const-string v2, "ImagePaths"

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, ";"

    invoke-virtual {p3, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_4

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    :goto_0
    :try_start_1
    array-length v3, p3

    if-ge v0, v3, :cond_3

    aget-object v3, p3, v0

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move-object v0, v2

    goto :goto_2

    :catchall_0
    move-exception p3

    move-object v0, v2

    goto :goto_1

    :catchall_1
    move-exception p3

    :goto_1
    sget-boolean v2, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "shareMultipleImage, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    sget-object p3, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    invoke-virtual {p3, p0, p1, p2, v0}, Lcom/moba/unityplugin/SocialShare;->shareMultipleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public static ShareSingleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    if-nez v0, :cond_1

    sget-boolean p0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz p0, :cond_0

    const-string p0, "SocialShareManager"

    const-string p1, "ShareSingleImage, mSocialShare is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/moba/unityplugin/SocialShare;->shareSingleImage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ShareText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    if-nez v0, :cond_1

    sget-boolean p0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz p0, :cond_0

    const-string p0, "SocialShareManager"

    const-string/jumbo p1, "shareText, mSocialShare is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0, p0, p1, p2}, Lcom/moba/unityplugin/SocialShare;->shareText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ShareVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    if-nez v0, :cond_1

    sget-boolean p0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz p0, :cond_0

    const-string p0, "SocialShareManager"

    const-string p1, "ShareVideo, mSocialShare is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/moba/unityplugin/SocialShare;->shareVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    sget-boolean v0, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    const-string v1, "SocialShareManager"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onActivityResult, requestCode: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", resultCode: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", data: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mSocialShare:Lcom/moba/unityplugin/SocialShare;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0, p1, p2}, Lcom/moba/unityplugin/SocialShare;->onActivityResult(IILandroid/content/Intent;)V

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/SocialShareManager;->mGameObjectName:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v2, "requestCode"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo p0, "resultCode"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, ""

    const-string p1, "data"

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-boolean p2, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onActivityResult, error: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    sget-boolean p1, Lcom/moba/unityplugin/SocialShareManager;->mDebug:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onActivityResult, msg: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    sget-object p1, Lcom/moba/unityplugin/SocialShareManager;->mGameObjectName:Ljava/lang/String;

    const-string p2, "OnShareResult"

    invoke-static {p1, p2, p0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method
