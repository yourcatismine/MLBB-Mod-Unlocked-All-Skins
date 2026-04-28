.class Lcom/moba/unityplugin/SocialGooglePlayHelper$7$1;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/ResultCallback<",
        "Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadPlayerScoreResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$7;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SocialGooglePlayHelper$7;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$7$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .locals 0

    check-cast p1, Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadPlayerScoreResult;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$7$1;->onResult(Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadPlayerScoreResult;)V

    return-void
.end method

.method public onResult(Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadPlayerScoreResult;)V
    .locals 4

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/google/android/gms/games/leaderboard/Leaderboards$LoadPlayerScoreResult;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->getStatusCode()I

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lcom/google/android/gms/games/Games;->Leaderboards:Lcom/google/android/gms/games/leaderboard/Leaderboards;

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$7$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$7;

    iget-object v0, v0, Lcom/moba/unityplugin/SocialGooglePlayHelper$7;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$7$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$7;

    iget-object v1, v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$7;->val$leaderboardID:Ljava/lang/String;

    iget-object v2, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$7$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$7;

    iget-object v2, v2, Lcom/moba/unityplugin/SocialGooglePlayHelper$7;->val$score:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/google/android/gms/games/leaderboard/Leaderboards;->submitScore(Lcom/google/android/gms/common/api/GoogleApiClient;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method
