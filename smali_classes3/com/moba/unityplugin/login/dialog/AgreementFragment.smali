.class public Lcom/moba/unityplugin/login/dialog/AgreementFragment;
.super Lcom/moba/unityplugin/login/dialog/BasePopupFragment;
.source "AgreementFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AgreementFragment"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentCreate(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onFragmentCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .locals 0

    sget p1, Lcom/moba/unityplugin/R$id;->llRealRect:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/AgreementFragment;->llRealRect:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/AgreementFragment;->txtContent:Ljava/lang/String;

    invoke-static {p1}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget p1, Lcom/moba/unityplugin/R$id;->webviewPopup:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    new-instance p2, Lcom/moba/unityplugin/login/dialog/AgreementFragment$1;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/login/dialog/AgreementFragment$1;-><init>(Lcom/moba/unityplugin/login/dialog/AgreementFragment;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {p2, p3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    new-instance p2, Lcom/moba/unityplugin/login/dialog/AgreementFragment$2;

    invoke-direct {p2, p0}, Lcom/moba/unityplugin/login/dialog/AgreementFragment$2;-><init>(Lcom/moba/unityplugin/login/dialog/AgreementFragment;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object p2, p0, Lcom/moba/unityplugin/login/dialog/AgreementFragment;->txtContent:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "AgreementFragment"

    const-string p2, "content must be url"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public onGetFragmentLayoutRes(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)I
    .locals 0

    sget p1, Lcom/moba/unityplugin/R$layout;->moba_popup_agreement:I

    return p1
.end method

.method public onGetRectSizeType()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method
