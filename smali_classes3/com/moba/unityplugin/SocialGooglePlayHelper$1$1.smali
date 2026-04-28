.class Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/api/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->onConnected(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/common/api/ResultCallback<",
        "Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/SocialGooglePlayHelper$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SocialGooglePlayHelper"

    const-string/jumbo v1, "signInSilently, onResult"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$1;

    iget-object v0, v0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {p1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;->getSignInAccount()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$400(Lcom/moba/unityplugin/SocialGooglePlayHelper;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;->this$1:Lcom/moba/unityplugin/SocialGooglePlayHelper$1;

    iget-object p1, p1, Lcom/moba/unityplugin/SocialGooglePlayHelper$1;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-virtual {p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->signIn()V

    :goto_0
    return-void
.end method

.method public bridge synthetic onResult(Lcom/google/android/gms/common/api/Result;)V
    .locals 0

    check-cast p1, Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper$1$1;->onResult(Lcom/google/android/gms/auth/api/signin/GoogleSignInResult;)V

    return-void
.end method
