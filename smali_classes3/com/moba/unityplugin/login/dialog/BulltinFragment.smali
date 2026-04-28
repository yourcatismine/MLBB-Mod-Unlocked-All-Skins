.class public Lcom/moba/unityplugin/login/dialog/BulltinFragment;
.super Lcom/moba/unityplugin/login/dialog/BasePopupFragment;
.source "BulltinFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "BulltinFragment"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;-><init>()V

    return-void
.end method

.method private addAnnouncementsToLayout(Lcom/moba/unityplugin/login/data/AnnouncementData;Landroid/widget/LinearLayout;)V
    .locals 10

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/moba/unityplugin/login/data/AnnouncementData;->getTitles()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/moba/unityplugin/login/data/AnnouncementData;->getContents()Ljava/util/List;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    sget v5, Lcom/moba/unityplugin/R$layout;->moba_login_bulltin_title:I

    invoke-virtual {v4, v5, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout;

    sget v5, Lcom/moba/unityplugin/R$id;->bulltin_content_title_text:I

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6, v0}, Lcom/moba/unityplugin/login/richtext/BBCodeParser;->parse(Ljava/lang/String;Landroid/content/Context;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6, v0}, Lcom/moba/unityplugin/login/richtext/BBCodeParser;->parse(Ljava/lang/String;Landroid/content/Context;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/moba/unityplugin/R$dimen;->moba_common_bulltin_content_size:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr v6, v7

    const/4 v7, 0x2

    invoke-virtual {v5, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->dpToPx(F)I

    move-result v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-virtual {p0, v8}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->dpToPx(F)I

    move-result v8

    invoke-virtual {p0, v6}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->dpToPx(F)I

    move-result v6

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-virtual {p0, v9}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->dpToPx(F)I

    move-result v9

    invoke-virtual {v5, v7, v8, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v6, 0x0

    const v7, 0x3f8ccccd    # 1.1f

    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public dpToPx(F)I
    .locals 1

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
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

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->llRealRect:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_1

    iget p3, p0, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->popup_type:I

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT_FORCE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v0

    if-ne p3, v0, :cond_0

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->txtContent:Ljava/lang/String;

    invoke-static {p3, p1}, Lcom/moba/unityplugin/login/richtext/BBCodeParser;->parse(Ljava/lang/String;Landroid/content/Context;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    sget p3, Lcom/moba/unityplugin/R$id;->tvContent:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->txtContent:Ljava/lang/String;

    invoke-static {p1}, Lcom/moba/unityplugin/login/data/AnnouncementData;->parseFromString(Ljava/lang/String;)Lcom/moba/unityplugin/login/data/AnnouncementData;

    move-result-object p1

    sget p3, Lcom/moba/unityplugin/R$id;->linear_layout:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2}, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->addAnnouncementsToLayout(Lcom/moba/unityplugin/login/data/AnnouncementData;Landroid/widget/LinearLayout;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onFragmentCreateView, AnnouncementData, Exception:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BulltinFragment"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public onGetFragmentLayoutRes(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)I
    .locals 0

    iget p1, p0, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->popup_type:I

    sget-object p2, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT_FORCE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {p2}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result p2

    if-ne p1, p2, :cond_0

    sget p1, Lcom/moba/unityplugin/R$layout;->moba_login_builltin_force:I

    return p1

    :cond_0
    sget p1, Lcom/moba/unityplugin/R$layout;->moba_login_builltin:I

    return p1
.end method

.method public onGetRectSizeType()I
    .locals 2

    iget v0, p0, Lcom/moba/unityplugin/login/dialog/BulltinFragment;->popup_type:I

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ANNOUNCEMENT_FORCE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x2

    return v0
.end method
