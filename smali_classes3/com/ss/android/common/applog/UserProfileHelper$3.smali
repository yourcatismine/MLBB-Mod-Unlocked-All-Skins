.class final Lcom/ss/android/common/applog/UserProfileHelper$3;
.super Ljava/lang/Object;
.source "UserProfileHelper.java"

# interfaces
.implements Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCheckCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/applog/UserProfileHelper;->userProfileSetOnce(Ljava/lang/String;Ljava/lang/Object;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

.field final synthetic val$property:Ljava/lang/String;

.field final synthetic val$value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    iput-object p2, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$property:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$value:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckFail()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;->onFail(I)V

    :cond_0
    return-void
.end method

.method public onCheckSuccess(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$property:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/UserProfileHelper$3;->onCheckFail()V

    return-void

    :cond_0
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p3, v0, v1

    const/4 p3, 0x2

    const-string/jumbo v2, "setOnce"

    aput-object v2, v0, p3

    const-string p3, "/service/2/userprofile/app/%s/device/%s/%s"

    invoke-static {p3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object p3, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$property:Ljava/lang/String;

    iget-object p4, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$value:Ljava/lang/Object;

    invoke-static {p3, p4}, Lcom/ss/android/common/applog/UserProfileHelper;->access$000(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance p3, Lcom/ss/android/common/profile/a;

    new-instance v6, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;

    iget-object p4, p0, Lcom/ss/android/common/applog/UserProfileHelper$3;->val$callback:Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    const/4 v0, 0x0

    invoke-direct {v6, v1, p4, v0}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;-><init>(ZLcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;Lcom/ss/android/common/applog/UserProfileHelper$1;)V

    move-object v2, p3

    move-object v4, p1

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/ss/android/common/profile/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ss/android/common/applog/UserProfileHelper$UserProfileRetryCallback;Landroid/content/Context;)V

    invoke-static {p3}, Lcom/ss/android/common/applog/UserProfileHelper;->postRunnable(Ljava/lang/Runnable;)V

    return-void
.end method
