.class Lcom/moba/unityplugin/SocialGooglePlayHelper$2;
.super Ljava/lang/Object;
.source "SocialGooglePlayHelper.java"

# interfaces
.implements Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;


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

    iput-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
    .locals 4

    const-string/jumbo v0, "signInSilently, onConnectionFailed, ErrorCode: "

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$002(Lcom/moba/unityplugin/SocialGooglePlayHelper;Z)Z

    iget-object v1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$100(Lcom/moba/unityplugin/SocialGooglePlayHelper;)I

    move-result v3

    add-int/2addr v3, v2

    invoke-static {v1, v3}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$102(Lcom/moba/unityplugin/SocialGooglePlayHelper;I)I

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    const-string v2, "SocialGooglePlayHelper"

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "signInSilently, onConnectionFailed, result: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/ConnectionResult;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_4

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/ConnectionResult;->getErrorCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/gms/common/ConnectionResult;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", ErrorMessage: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", hasResolution: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string/jumbo p1, "true"

    goto :goto_0

    :cond_2
    const-string p1, "false"

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    invoke-static {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$500(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string/jumbo v1, "signInSilently, onConnectionFailed, Throwable: "

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$500(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object p1, p0, Lcom/moba/unityplugin/SocialGooglePlayHelper$2;->this$0:Lcom/moba/unityplugin/SocialGooglePlayHelper;

    const-string/jumbo v0, "signInSilently, onConnectionFailed: result is null"

    invoke-static {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlayHelper;->access$500(Lcom/moba/unityplugin/SocialGooglePlayHelper;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
