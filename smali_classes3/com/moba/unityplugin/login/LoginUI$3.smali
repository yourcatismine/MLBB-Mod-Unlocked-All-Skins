.class Lcom/moba/unityplugin/login/LoginUI$3;
.super Landroid/text/style/ClickableSpan;
.source "LoginUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/LoginUI;->showPrivacyAgreement()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/login/LoginUI;

.field final synthetic val$provider:Lcom/moba/unityplugin/login/LogicDataProvider;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/login/LoginUI;Lcom/moba/unityplugin/login/LogicDataProvider;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$3;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    iput-object p2, p0, Lcom/moba/unityplugin/login/LoginUI$3;->val$provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object p1, p0, Lcom/moba/unityplugin/login/LoginUI$3;->this$0:Lcom/moba/unityplugin/login/LoginUI;

    invoke-virtual {p1}, Lcom/moba/unityplugin/login/LoginUI;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object p1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->PRIVATE_POLICY:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;

    invoke-virtual {p1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_type_def;->ordinal()I

    move-result p1

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI$3;->val$provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getPrivacy_url()Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/moba/unityplugin/login/LoginUI$3;->val$provider:Lcom/moba/unityplugin/login/LogicDataProvider;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/LogicDataProvider;->getPrivacy_confirm_txt()Ljava/lang/String;

    move-result-object v6

    sget-object v1, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->CONFIRM:Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;

    invoke-virtual {v1}, Lcom/moba/unityplugin/login/dialog/PopupCreator$popup_buttontype_def;->ordinal()I

    move-result v4

    const-string v2, ""

    const-string v5, ""

    const-string v7, ""

    move v1, p1

    invoke-static/range {v0 .. v7}, Lcom/moba/unityplugin/login/dialog/PopupCreator;->create(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/moba/unityplugin/AndroidUtile;->OnPopupCreated(II)V

    return-void
.end method
