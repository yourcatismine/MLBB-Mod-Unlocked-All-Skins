.class public Lcom/moba/unityplugin/QiniuManager;
.super Ljava/lang/Object;
.source "QiniuManager.java"


# static fields
.field static final TAG:Ljava/lang/String; = "QiniuManager"

.field private static instance:Lcom/moba/unityplugin/ShareQiniu;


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

.method public static Init(Landroid/app/Activity;Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "QiniuManager"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Init"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/QiniuManager;->instance:Lcom/moba/unityplugin/ShareQiniu;

    if-nez v1, :cond_1

    new-instance v1, Lcom/moba/unityplugin/ShareQiniu;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ShareQiniu;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/moba/unityplugin/QiniuManager;->instance:Lcom/moba/unityplugin/ShareQiniu;

    invoke-virtual {v1, p1}, Lcom/moba/unityplugin/ShareQiniu;->configDeveloperInfo(Ljava/util/HashMap;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Init, Twice"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Init, Exception: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static RegisterCallback(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "QiniuManager"

    const-string v1, "RegisterCallback, gameObjectName: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/QiniuManager;->instance:Lcom/moba/unityplugin/ShareQiniu;

    if-nez v1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "RegisterCallback, Need Init ShareQiniu First"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v1, p0, p1}, Lcom/moba/unityplugin/ShareQiniu;->registerCallback(Ljava/lang/String;Ljava/util/HashMap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "RegisterCallback, Exception: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static SetCancelled(Z)V
    .locals 3

    const-string v0, "QiniuManager"

    const-string v1, "SetCancelled: "

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/QiniuManager;->instance:Lcom/moba/unityplugin/ShareQiniu;

    if-nez v1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "SetCancelled, Need Init ShareQiniu First"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v1, p0}, Lcom/moba/unityplugin/ShareQiniu;->setCancelled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SetCancelled, Exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static Upload(Ljava/util/HashMap;)V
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

    const-string v0, "QiniuManager"

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Upload"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/QiniuManager;->instance:Lcom/moba/unityplugin/ShareQiniu;

    if-nez v1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Upload, Need Init ShareQiniu First"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    invoke-virtual {v1, p0}, Lcom/moba/unityplugin/ShareQiniu;->upload(Ljava/util/HashMap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Upload, Exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method
