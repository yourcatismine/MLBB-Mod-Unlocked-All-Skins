.class Lcom/ss/android/common/profile/a$2;
.super Ljava/lang/Object;
.source "ReportUserProfile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ss/android/common/profile/a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ss/android/common/profile/a;


# direct methods
.method constructor <init>(Lcom/ss/android/common/profile/a;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/profile/a$2;->a:Lcom/ss/android/common/profile/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/profile/a$2;->a:Lcom/ss/android/common/profile/a;

    invoke-static {v0}, Lcom/ss/android/common/profile/a;->a(Lcom/ss/android/common/profile/a;)Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/ss/android/common/applog/UserProfileHelper$UserProfileCallback;->onSuccess()V

    return-void
.end method
