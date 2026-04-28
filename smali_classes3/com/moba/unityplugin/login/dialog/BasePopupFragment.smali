.class public abstract Lcom/moba/unityplugin/login/dialog/BasePopupFragment;
.super Landroid/app/Fragment;
.source "BasePopupFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/moba/unityplugin/IMobaFragment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/login/dialog/BasePopupFragment$RectSizeType;
    }
.end annotation


# static fields
.field public static final Extra_Button_Type:Ljava/lang/String; = "extra_button_type"

.field public static final Extra_Cancel:Ljava/lang/String; = "extra_cancel"

.field public static final Extra_Confirm:Ljava/lang/String; = "extra_confirm"

.field public static final Extra_Content:Ljava/lang/String; = "extra_content"

.field public static final Extra_Data:Ljava/lang/String; = "extra_data"

.field public static final Extra_Dialog_id:Ljava/lang/String; = "extra_dialog_id"

.field public static final Extra_Popup_Type:Ljava/lang/String; = "extra_popup_type"

.field public static final Extra_Title:Ljava/lang/String; = "extra_title"

.field private static final TAG:Ljava/lang/String; = "SystemTipCommonFragment"

.field protected static final rectSizeType_Large:I = 0x2

.field protected static final rectSizeType_middle:I = 0x1

.field protected static final rectSizeType_small:I


# instance fields
.field private _dismiss:Z

.field private btnForce:Landroid/widget/Button;

.field private btnLeft:Landroid/widget/Button;

.field private btnRight:Landroid/widget/Button;

.field protected containerView:Landroid/view/ViewGroup;

.field private dialogId:I

.field protected extraData:Ljava/lang/String;

.field protected extraDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private h:Landroid/os/Handler;

.field protected llRealRect:Landroid/widget/LinearLayout;

.field private onInstanceSaveState:Z

.field protected popup_button_type:I

.field protected popup_type:I

.field private r:Ljava/lang/Runnable;

.field private rectSizeType:I

.field private sh:I

.field private sw:I

.field protected txtCancel:Ljava/lang/String;

.field protected txtConfirm:Ljava/lang/String;

.field protected txtContent:Ljava/lang/String;

.field protected txtTitle:Ljava/lang/String;

.field private uiVisiable:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetonInstanceSaveState(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onInstanceSaveState:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mfindCustomerServiceIcon(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->findCustomerServiceIcon()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monLayoutChange(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onLayoutChange()V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->rectSizeType:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->extraDataMap:Ljava/util/Map;

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->uiVisiable:Z

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->_dismiss:Z

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->h:Landroid/os/Handler;

    new-instance v1, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$3;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$3;-><init>(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V

    iput-object v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->r:Ljava/lang/Runnable;

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onInstanceSaveState:Z

    return-void
.end method

.method public static DismissPopup(Landroid/app/Activity;I)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DismissPopup, dialogId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemTipCommonFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance v0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$4;

    invoke-direct {v0, p0, p1}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$4;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private exit()V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "SystemTipCommonFragment"

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "exit, 0"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "exit, 1"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    new-instance v1, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$2;

    invoke-direct {v1, p0, v0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$2;-><init>(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private findCustomerServiceIcon()V
    .locals 6

    const-string v0, "SystemTipCommonFragment"

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->isShowCustomerService()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    :try_start_0
    sget v2, Lcom/moba/unityplugin/R$id;->loginUI:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    sget v2, Lcom/moba/unityplugin/R$id;->customerService:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "findCustomerServiceIcon, customer service icon not found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void

    :cond_4
    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v5

    invoke-virtual {v5, v2, v3, v4, v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheCustomerServiceIconPosition(FFII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "findCustomerServiceIcon, get customer service icon positon Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_0
    return-void
.end method

.method private onLayoutChange()V
    .locals 10

    const-string v0, "onLayoutChange, root, lp, FrameLayout container View:"

    const-string v1, "onLayoutChange, root, lp: "

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    const-string v3, "SystemTipCommonFragment"

    if-eqz v2, :cond_0

    const-string v2, "onLayoutChange"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    iget-object v4, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->containerView:Landroid/view/ViewGroup;

    if-nez v4, :cond_2

    return-void

    :cond_2
    invoke-static {v2}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth(Landroid/app/Activity;)I

    move-result v4

    invoke-static {v2}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight(Landroid/app/Activity;)I

    move-result v2

    :try_start_0
    iget-object v5, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->containerView:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v6, v5, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v6, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->containerView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x11

    iput v0, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v4, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v2, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->containerView:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\t container View:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->containerView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "onLayoutChange, set dialog root getLayoutParams Exception: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->llRealRect:Landroid/widget/LinearLayout;

    if-nez v0, :cond_6

    return-void

    :cond_6
    iget v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->rectSizeType:I

    const/4 v3, 0x2

    const v5, 0x3f4ccccd    # 0.8f

    if-eq v1, v3, :cond_8

    const/4 v3, 0x1

    if-ne v1, v3, :cond_7

    goto :goto_1

    :cond_7
    int-to-double v6, v2

    const-wide/high16 v8, 0x3fe2000000000000L    # 0.5625

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v8

    double-to-int v1, v6

    if-le v2, v4, :cond_9

    goto :goto_2

    :cond_8
    :goto_1
    int-to-float v1, v2

    const v2, 0x3f547ae1    # 0.83f

    mul-float v1, v1, v2

    float-to-int v1, v1

    shl-int/lit8 v2, v1, 0x1

    if-le v2, v4, :cond_9

    :goto_2
    int-to-float v2, v4

    mul-float v2, v2, v5

    float-to-int v2, v2

    :cond_9
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iget-object v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->llRealRect:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->findCustomerServiceIcon()V

    return-void
.end method

.method public static show(Landroid/app/Activity;ILandroid/os/Bundle;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "I",
            "Landroid/os/Bundle;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {p0, p1}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Fragment;

    invoke-virtual {p0, p2}, Landroid/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    const p2, 0x1020002

    invoke-virtual {v0, p2, p0, p1}, Landroid/app/FragmentTransaction;->add(ILandroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/app/FragmentTransaction;->show(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/FragmentTransaction;->commit()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "show, Exception: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SystemTipCommonFragment"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public isUIVisiable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->uiVisiable:Z

    return v0
.end method

.method public isUiVisiable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->uiVisiable:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;->NONE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;

    sget v1, Lcom/moba/unityplugin/R$id;->btnLeft:I

    if-ne p1, v1, :cond_0

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;->CANCEL:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;

    goto :goto_0

    :cond_0
    sget v1, Lcom/moba/unityplugin/R$id;->btnRight:I

    if-ne p1, v1, :cond_1

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;->CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;

    goto :goto_0

    :cond_1
    sget v1, Lcom/moba/unityplugin/R$id;->btnForce:I

    if-ne p1, v1, :cond_2

    sget-object v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;->CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;

    :cond_2
    :goto_0
    sget v1, Lcom/moba/unityplugin/R$id;->btnLeft:I

    if-eq p1, v1, :cond_3

    sget v1, Lcom/moba/unityplugin/R$id;->btnRight:I

    if-eq p1, v1, :cond_3

    sget v1, Lcom/moba/unityplugin/R$id;->btnForce:I

    if-ne p1, v1, :cond_4

    :cond_3
    :try_start_0
    iget p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_type:I

    iget v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->dialogId:I

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_click_def;->ordinal()I

    move-result v0

    invoke-static {p1, v1, v0}, Lcom/moba/unityplugin/AndroidUtile;->OnPopupResult(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onClick, OnPopupResult, Exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SystemTipCommonFragment"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_1
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->onLayoutChange()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth(Landroid/app/Activity;)I

    move-result v0

    iget v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->sw:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget v3, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->sh:I

    if-nez v1, :cond_2

    invoke-static {p1}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight(Landroid/app/Activity;)I

    move-result v3

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    if-nez v2, :cond_3

    return-void

    :cond_3
    iput v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->sw:I

    iput v3, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->sh:I

    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->h:Landroid/os/Handler;

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->r:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 9

    invoke-super {p0, p1}, Landroid/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "SystemTipCommonFragment"

    if-eqz v0, :cond_0

    const-string v0, "onCreate"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/ScreenUtil;->onLayoutChange()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenWidth(Landroid/app/Activity;)I

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/login/ScreenUtil;->getScreenHeight(Landroid/app/Activity;)I

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_5

    const-string v2, "extra_dialog_id"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->dialogId:I

    const-string v2, "extra_popup_type"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_type:I

    const-string v2, "extra_title"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtTitle:Ljava/lang/String;

    const-string v2, "extra_content"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtContent:Ljava/lang/String;

    sget-object v2, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CANCEL_CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {v2}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result v2

    const-string v4, "extra_button_type"

    invoke-virtual {v0, v4, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    const-string v2, "extra_cancel"

    const-string v4, ""

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtCancel:Ljava/lang/String;

    const-string v2, "extra_confirm"

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtConfirm:Ljava/lang/String;

    const-string v2, "extra_data"

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->extraData:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->extraDataMap:Ljava/util/Map;

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->extraData:Ljava/lang/String;

    const-string v2, "\\|"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_1

    iget-object v5, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->extraDataMap:Ljava/util/Map;

    aget-object v7, v6, v3

    const/4 v8, 0x1

    aget-object v6, v6, v8

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onCreate, parse extra data, data unsupported:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCreate, parse extra data, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :try_start_1
    iget v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_type:I

    invoke-static {v0}, Lcom/moba/unityplugin/login/dialog/PopupCreator;->getMiniStepStart(I)Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    move-result-object v0

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    if-eqz v0, :cond_4

    if-eqz v2, :cond_4

    sget-object v3, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kJavaUI:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v2, v3, v0}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCreate, ReportMiniStep, Exception:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    invoke-static {}, Lcom/moba/unityplugin/login/LoginMgr;->getLogic()Lcom/moba/unityplugin/login/LoginLogic;

    move-result-object v0

    iget v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->dialogId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/login/LoginLogic;->onFragmentCreate(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onGetRectSizeType()I

    move-result v0

    iput v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->rectSizeType:I

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onFragmentCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 6

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    const-string v1, "SystemTipCommonFragment"

    if-eqz v0, :cond_0

    const-string v0, "onCreateView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onGetFragmentLayoutRes(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->containerView:Landroid/view/ViewGroup;

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "onCreateView, fragment layout inflated"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_type:I

    sget-object v3, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->PRIVATE_POLICY:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {v3}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result v3

    if-eq v0, v3, :cond_2

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/moba/unityplugin/R$drawable;->moba_popup_blackbg:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v3, 0x96

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    sget v0, Lcom/moba/unityplugin/R$drawable;->moba_popup_blackbg:I

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setBackgroundResource(I)V

    :cond_2
    new-instance v0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$1;-><init>(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    sget v0, Lcom/moba/unityplugin/R$id;->tvTitle:I

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    iget-object v3, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtTitle:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    invoke-virtual {p0, p1, p2, p3}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onFragmentCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V

    sget p3, Lcom/moba/unityplugin/R$id;->popup_footer_1:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p3

    if-nez p3, :cond_4

    sget p3, Lcom/moba/unityplugin/R$id;->popup_footer_2:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/4 v0, 0x0

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    :goto_0
    if-eqz p3, :cond_7

    invoke-virtual {p3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_7

    check-cast v3, Landroid/view/ViewGroup;

    iget v4, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    sget-object v5, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->NONE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {v5}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result v5

    if-ne v4, v5, :cond_5

    invoke-virtual {v3, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_1

    :cond_5
    iget v4, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    sget-object v5, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {v5}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result v5

    if-ne v4, v5, :cond_6

    if-nez v0, :cond_6

    invoke-virtual {v3, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    sget p3, Lcom/moba/unityplugin/R$layout;->moba_popup_layout_footer_1:I

    invoke-virtual {p1, p3, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_1

    :cond_6
    iget v4, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    sget-object v5, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CANCEL_CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {v5}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result v5

    if-ne v4, v5, :cond_7

    if-eqz v0, :cond_7

    invoke-virtual {v3, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    sget p3, Lcom/moba/unityplugin/R$layout;->moba_popup_layout_footer_2:I

    invoke-virtual {p1, p3, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7
    :goto_1
    iget p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    sget-object p3, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->NONE:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {p3}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result p3

    if-ne p1, p3, :cond_8

    goto :goto_2

    :cond_8
    iget p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    sget-object p3, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {p3}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result p3

    if-ne p1, p3, :cond_9

    sget p1, Lcom/moba/unityplugin/R$id;->btnForce:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnForce:Landroid/widget/Button;

    if-eqz p1, :cond_b

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnForce:Landroid/widget/Button;

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtConfirm:Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_9
    iget p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_button_type:I

    sget-object p3, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CANCEL_CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {p3}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result p3

    if-ne p1, p3, :cond_b

    sget p1, Lcom/moba/unityplugin/R$id;->btnLeft:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnLeft:Landroid/widget/Button;

    sget p1, Lcom/moba/unityplugin/R$id;->btnRight:I

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnRight:Landroid/widget/Button;

    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnLeft:Landroid/widget/Button;

    if-eqz p1, :cond_a

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnLeft:Landroid/widget/Button;

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtCancel:Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_a
    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnRight:Landroid/widget/Button;

    if-eqz p1, :cond_b

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->btnRight:Landroid/widget/Button;

    iget-object p3, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->txtConfirm:Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    :goto_2
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_c

    const-string p1, "onCreateView, onFragmentCreateView"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onLayoutChange()V

    return-object p2
.end method

.method public onDestroy()V
    .locals 3

    invoke-static {}, Lcom/moba/unityplugin/login/LoginMgr;->getLogic()Lcom/moba/unityplugin/login/LoginLogic;

    move-result-object v0

    iget v1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->dialogId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/moba/unityplugin/login/LoginLogic;->onFragmentDestroy(Ljava/lang/String;)V

    :try_start_0
    iget v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->popup_type:I

    invoke-static {v0}, Lcom/moba/unityplugin/login/dialog/PopupCreator;->getMiniStepEnd(I)Lcom/moba/unityplugin/report/client_loginv2_data$ministep;

    move-result-object v0

    invoke-virtual {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    sget-object v2, Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;->kJavaUI:Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/report/client_loginv2_data;->ReportMiniStep(Landroid/app/Activity;Lcom/moba/unityplugin/report/client_loginv2_data$mainstep;Lcom/moba/unityplugin/report/client_loginv2_data$ministep;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDestroy, ReportMiniStep, Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemTipCommonFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    invoke-super {p0}, Landroid/app/Fragment;->onDestroy()V

    return-void
.end method

.method public abstract onFragmentCreate(Landroid/os/Bundle;)V
.end method

.method public abstract onFragmentCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)V
.end method

.method public abstract onGetFragmentLayoutRes(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)I
.end method

.method public abstract onGetRectSizeType()I
.end method

.method public onPause()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->uiVisiable:Z

    invoke-super {p0}, Landroid/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    iget-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->_dismiss:Z

    const-string v1, "SystemTipCommonFragment"

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "onResume, dissmiss"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-direct {p0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->exit()V

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->uiVisiable:Z

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "onResume"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onInstanceSaveState:Z

    invoke-super {p0, p1}, Landroid/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onViewStateRestored(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Fragment;->onViewStateRestored(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onInstanceSaveState:Z

    return-void
.end method

.method public setDismiss()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->_dismiss:Z

    return-void
.end method
