.class public Lcom/moba/unityplugin/login/dialog/SystemTipFragment;
.super Lcom/moba/unityplugin/login/dialog/BasePopupFragment;
.source "SystemTipFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "SystemTipFragment"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;-><init>()V

    return-void
.end method

.method private showNetworkProblemUrl()V
    .locals 7

    const-string/jumbo v0, "showNetworkProblemUrl, can not open "

    iget-object v1, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->extraDataMap:Ljava/util/Map;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->extraDataMap:Ljava/util/Map;

    const-string v3, "extraUrl"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v3

    const-string v4, "SystemTipFragment"

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "showNetworkProblemUrl, "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    :cond_3
    iget-object v3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->extraDataMap:Ljava/util/Map;

    const-string v5, "extraReport"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "1"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/NativeLogin;->nativeOnNetworkProblemUrlOpen()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "showNetworkProblemUrl, report, Exception:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    const-string v5, "android.intent.action.VIEW"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-direct {v3, v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v5, "android.intent.category.DEFAULT"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "android.intent.category.BROWSABLE"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v5, 0x10000000

    invoke-virtual {v3, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v1, v3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_5
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "showNetworkProblemUrl, Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/moba/unityplugin/R$id;->tvNetworkProblem:I

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->showNetworkProblemUrl()V

    goto :goto_0

    :cond_0
    sget v1, Lcom/moba/unityplugin/R$id;->imgNetworkProblem:I

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->showNetworkProblemUrl()V

    :cond_1
    :goto_0
    invoke-super {p0, p1}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onClick(Landroid/view/View;)V

    return-void
.end method

.method public onFragmentCreate(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onFragmentCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
    .locals 1

    sget p1, Lcom/moba/unityplugin/R$id;->llRealRect:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->llRealRect:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->txtContent:Ljava/lang/String;

    invoke-static {p3, p1}, Lcom/moba/unityplugin/login/richtext/BBCodeParser;->parse(Ljava/lang/String;Landroid/content/Context;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    sget p3, Lcom/moba/unityplugin/R$id;->tvContent:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    sget p1, Lcom/moba/unityplugin/R$id;->tvNetworkProblem:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    sget p3, Lcom/moba/unityplugin/R$id;->imgNetworkProblem:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    iget p3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->popup_type:I

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->NETWORK_NOT_AVAILABLE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v0

    if-ne p3, v0, :cond_0

    iget p3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->popup_button_type:I

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CANCEL_CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result v0

    if-ne p3, v0, :cond_0

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->extraData:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_0

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->extraDataMap:Ljava/util/Map;

    if-eqz p3, :cond_0

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->extraDataMap:Ljava/util/Map;

    const-string v0, "extraNetcheck"

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p3, 0x18

    invoke-static {p3}, Lcom/moba/unityplugin/login/ScreenUtil;->getVerticalSize(I)I

    move-result p3

    invoke-static {p2, p3, p3}, Lcom/moba/unityplugin/login/ScreenUtil;->setViewSize(Landroid/view/View;II)V

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    :cond_0
    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onGetFragmentLayoutRes(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)I
    .locals 0

    iget p1, p0, Lcom/moba/unityplugin/login/dialog/SystemTipFragment;->popup_button_type:I

    sget-object p2, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CANCEL_CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {p2}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_0

    sget p1, Lcom/moba/unityplugin/R$layout;->moba_popup_systemtip_optional:I

    return p1

    :cond_0
    sget p1, Lcom/moba/unityplugin/R$layout;->moba_popup_systemtip:I

    return p1
.end method

.method public onGetRectSizeType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
