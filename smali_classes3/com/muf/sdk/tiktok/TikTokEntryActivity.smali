.class public Lcom/muf/sdk/tiktok/TikTokEntryActivity;
.super Landroid/app/Activity;
.source "TikTokEntryActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private onAuthReponse(Landroid/content/Intent;)V
    .locals 1

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/tiktok/TikTok;->handleAuthResponse(Landroid/content/Intent;)V

    invoke-static {}, Lcom/muf/sdk/tiktok/TikTok;->getInstance()Lcom/muf/sdk/tiktok/TikTok;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/muf/sdk/tiktok/TikTok;->handleShare(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/muf/sdk/tiktok/TikTokEntryActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/muf/sdk/tiktok/TikTokEntryActivity;->finish()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/muf/sdk/tiktok/TikTokEntryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/muf/sdk/tiktok/TikTokEntryActivity;->onAuthReponse(Landroid/content/Intent;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-direct {p0, p1}, Lcom/muf/sdk/tiktok/TikTokEntryActivity;->onAuthReponse(Landroid/content/Intent;)V

    return-void
.end method
