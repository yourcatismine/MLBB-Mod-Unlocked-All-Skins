.class Lcom/moba/unityplugin/SocialGooglePlayHelper$8$1;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$8;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SocialGooglePlayHelper$8;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$8$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected(Landroid/os/Bundle;)V
    .locals 3

    const-string p1, "SocialGooglePlayHelper"

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$8$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$8;

    iget-object v0, v0, Lcom/moba/unityplugin/SocialGooglePlayHelper$8;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/games/Games;->API:Lcom/google/android/gms/common/api/Api;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->hasConnectedApi(Lcom/google/android/gms/common/api/Api;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "showLeaderboard, onConnected, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "showLeaderboard, onConnected, hasConnectedGames: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$8$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$8;

    iget-object p1, p1, Lcom/moba/unityplugin/SocialGooglePlayHelper$8;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$8$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$8;

    iget-object v0, v0, Lcom/moba/unityplugin/SocialGooglePlayHelper$8;->val$leaderboardID:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->showLeaderboard(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onConnectionSuspended(I)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "showLeaderboard, onConnectionSuspended, cause: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SocialGooglePlayHelper"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
