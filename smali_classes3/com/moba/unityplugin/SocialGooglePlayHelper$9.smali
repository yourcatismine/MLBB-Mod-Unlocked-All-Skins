.class Lcom/moba/unityplugin/SocialGooglePlayHelper$9;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper;->showAchievements()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "SocialGooglePlayHelper"

    const-string/jumbo v1, "showAchievements, startActivityForResult, Throwable: "

    const-string/jumbo v2, "showAchievements, hasConnectedGames: "

    const-string/jumbo v3, "showAchievements, Throwable: "

    :try_start_0
    iget-object v4, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v4}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v4

    sget-object v5, Lcom/google/android/gms/games/Games;->API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v4, v5}, Lcom/google/android/gms/common/api/GoogleApiClient;->hasConnectedApi(Lcom/google/android/gms/common/api/Api;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz v4, :cond_2

    sget-object v2, Lcom/google/android/gms/games/Games;->Achievements:Lcom/google/android/gms/games/achievement/Achievements;

    iget-object v4, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v4}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/google/android/gms/games/achievement/Achievements;->getAchievementsIntent(Lcom/google/android/gms/common/api/GoogleApiClient;)Landroid/content/Intent;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object v4, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v4}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$600(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Landroid/app/Activity;

    move-result-object v4

    const/16 v5, 0x232b

    invoke-virtual {v4, v2, v5}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_3
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v1

    new-instance v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$9$1;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$9$1;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper$9;)V

    invoke-virtual {v1, v2}, Lcom/google/android/gms/common/api/GoogleApiClient;->registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v1

    new-instance v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$9$2;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$9$2;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper$9;)V

    invoke-virtual {v1, v2}, Lcom/google/android/gms/common/api/GoogleApiClient;->registerConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)V

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$9;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method
