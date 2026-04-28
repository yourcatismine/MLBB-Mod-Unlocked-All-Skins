.class final Lcom/ss/android/common/applog/UserProfileHelper$4;
.super Ljava/lang/Object;
.source "UserProfileHelper.java"

# interfaces
.implements Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/UserProfileHelper;->userProfileSync(Lorg/json/JSONObject;ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

.field final synthetic val$jsonObject:Lorg/json/JSONObject;

.field final synthetic val$retry:Z


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Lorg/json/JSONObject;Z)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    iput-object p2, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$jsonObject:Lorg/json/JSONObject;

    iput-boolean p3, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$retry:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckFail()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;->onFail(I)V

    :cond_0
    return-void
.end method

.method public onCheckSuccess(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$jsonObject:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p3, v0, v1

    const/4 p3, 0x2

    const-string/jumbo v1, "synchronize"

    aput-object v1, v0, p3

    const-string p3, "/service/2/userprofile/app/%s/device/%s/%s"

    invoke-static {p3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object p3, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$jsonObject:Lorg/json/JSONObject;

    invoke-static {p3}, Lcom/ss/android/common/applog/UserProfileHelper;->access$200(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    new-instance p3, Lcom/ss/android/common/profile/a;

    new-instance v5, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;

    iget-boolean p4, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$retry:Z

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$4;->val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    const/4 v1, 0x0

    invoke-direct {v5, p4, v0, v1}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;-><init>(ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Lcom/ss/android/common/applog/UserProfileHelper$1;)V

    move-object v1, p3

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/ss/android/common/profile/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;Landroid/content/Context;)V

    invoke-static {p3}, Lcom/ss/android/common/applog/UserProfileHelper;->postRunnable(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/ss/android/common/applog/UserProfileHelper$4;->onCheckFail()V

    return-void
.end method
