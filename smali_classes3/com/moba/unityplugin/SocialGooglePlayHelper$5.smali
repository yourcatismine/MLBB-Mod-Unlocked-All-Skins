.class Lcom/moba/unityplugin/SocialGooglePlayHelper$5;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper;->signOut(Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/ResultCallback<",
        "Lcom/google/android/gms/common/api/Status;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SocialGooglePlayHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .locals 0

    check-cast p1, Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->onResult(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

.method public onResult(Lcom/google/android/gms/common/api/Status;)V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "SocialGooglePlayHelper"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "signOut, onResult, status: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/Status;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$700(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/GoogleApiClient;->clearDefaultAccountAndReconnect()Lcom/google/android/gms/common/api/PendingResult;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "signOut, clearDefaultAccountAndReconnect, Throwable: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$802(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$902(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$1000(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$1000(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;->onNofity(Z)V

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$5;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$1002(Lcom/moba/unityplugin/SocialGooglePlayHelper;Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;)Lcom/moba/unityplugin/SocialGooglePlayHelper$OnCompletedCallback;

    :cond_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string/jumbo p1, "signOut, onResult, completed"

    invoke-static {v1, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method
