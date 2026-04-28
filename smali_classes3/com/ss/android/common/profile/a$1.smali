.class Lcom/ss/android/common/profile/a$1;
.super Ljava/lang/Object;
.source "ReportUserProfile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/profile/a;->a(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/ss/android/common/profile/a;


# direct methods
.method constructor <init>(Lcom/ss/android/common/profile/a;I)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/profile/a$1;->b:Lcom/ss/android/common/profile/a;

    iput p2, p0, Lcom/ss/android/common/profile/a$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/ss/android/common/profile/a$1;->b:Lcom/ss/android/common/profile/a;

    invoke-static {v0}, Lcom/ss/android/common/profile/a;->a(Lcom/ss/android/common/profile/a;)Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ss/android/common/profile/a$1;->b:Lcom/ss/android/common/profile/a;

    invoke-static {v0}, Lcom/ss/android/common/profile/a;->a(Lcom/ss/android/common/profile/a;)Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    move-result-object v0

    iget v1, p0, Lcom/ss/android/common/profile/a$1;->a:I

    invoke-interface {v0, v1}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;->onFail(I)V

    :cond_0
    return-void
.end method
