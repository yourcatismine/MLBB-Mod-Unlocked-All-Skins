.class Lcom/moba/unityplugin/SocialGooglePlay$2;
.super Ljava/lang/Object;
.source "SocialGooglePlay.java"

# interfaces
.implements Lcom/moba/unityplugin/SocialGooglePlayHelper$ChooseAccountCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/SocialGooglePlay;->ChooseAccount()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 2

    const/4 v0, 0x0

    const-string v1, "USER CANCEL"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/SocialGooglePlay;->access$200(ZLjava/lang/String;)V

    return-void
.end method

.method public onChoose(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    const-string v0, ""

    goto :goto_1

    :cond_1
    const-string v0, "ERROR_NO_ACCOUNT"

    :goto_1
    invoke-static {p1, v0}, Lcom/moba/unityplugin/SocialGooglePlay;->access$200(ZLjava/lang/String;)V

    return-void
.end method
