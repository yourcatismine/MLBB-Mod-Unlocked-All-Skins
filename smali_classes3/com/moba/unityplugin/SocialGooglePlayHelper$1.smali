.class Lcom/moba/unityplugin/SocialGooglePlayHelper$1;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper;->signInSilently()V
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

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected(Landroid/os/Bundle;)V
    .locals 3

    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$000(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Z

    move-result p1

    const/4 v0, 0x1

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$100(Lcom/moba/unityplugin/SocialGooglePlayHelper;)I

    move-result p1

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$200(Lcom/moba/unityplugin/SocialGooglePlayHelper;)I

    move-result v0

    if-lt p1, v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    const-string v0, "SocialGooglePlayHelper"

    if-eqz p1, :cond_2

    const-string/jumbo p1, "signInSilently, onConnected"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :try_start_0
    sget-object p1, Lcom/google/android/gms/auth/api/Auth;->GoogleSignInApi:Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$300(Lcom/moba/unityplugin/SocialGooglePlayHelper;)Lcom/google/android/gms/common/api/GoogleApiClient;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInApi;->silentSignIn(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/api/OptionalPendingResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/OptionalPendingResult;->isDone()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Lcom/google/android/gms/common/api/OptionalPendingResult;->get()Lcom/google/android/gms/common/api/Result;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->getSignInAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$400(Lcom/moba/unityplugin/SocialGooglePlayHelper;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->signIn()V

    goto :goto_0

    :cond_4
    new-instance v1, Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;-><init>(Lcom/moba/unityplugin/SocialGooglePlayHelper$1;)V

    invoke-virtual {p1, v1}, Lcom/google/android/gms/common/api/OptionalPendingResult;->setResultCallback(Lcom/google/android/gms/common/api/ResultCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "signInSilently, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "signInSilently, onConnected, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$500(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onConnectionSuspended(I)V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$002(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$100(Lcom/moba/unityplugin/SocialGooglePlayHelper;)I

    move-result v2

    add-int/2addr v2, v1

    invoke-static {v0, v2}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$102(Lcom/moba/unityplugin/SocialGooglePlayHelper;I)I

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string/jumbo v1, "signInSilently, onConnectionSuspended, cause: "

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "SocialGooglePlayHelper"

    invoke-static {v2, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$500(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V

    return-void
.end method
