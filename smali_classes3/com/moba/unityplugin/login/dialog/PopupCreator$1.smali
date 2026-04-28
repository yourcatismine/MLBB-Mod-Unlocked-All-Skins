.class Lcom/moba/unityplugin/login/dialog/PopupCreator$1;
.super Ljava/lang/Object;
.source "PopupCreator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/dialog/PopupCreator;->create(Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$cancelTxt:Ljava/lang/String;

.field final synthetic val$confirmTxt:Ljava/lang/String;

.field final synthetic val$content:Ljava/lang/String;

.field final synthetic val$extraData:Ljava/lang/String;

.field final synthetic val$id:I

.field final synthetic val$popupButtontype:I

.field final synthetic val$popupType:I

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$id:I

    iput p2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupType:I

    iput-object p3, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$title:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$content:Ljava/lang/String;

    iput p5, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupButtontype:I

    iput-object p6, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$cancelTxt:Ljava/lang/String;

    iput-object p7, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$confirmTxt:Ljava/lang/String;

    iput-object p8, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$extraData:Ljava/lang/String;

    iput-object p9, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isAppInForeground()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;

    iget v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$id:I

    iget v3, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupType:I

    iget-object v4, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$title:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$content:Ljava/lang/String;

    iget v6, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupButtontype:I

    iget-object v7, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$cancelTxt:Ljava/lang/String;

    iget-object v8, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$confirmTxt:Ljava/lang/String;

    iget-object v9, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$extraData:Ljava/lang/String;

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;-><init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->cacheShowPopupEvent(Lcom/moba/unityplugin/login/dialog/PopupCreator$PopupEntry;)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "extra_dialog_id"

    iget v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$id:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "extra_popup_type"

    iget v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "extra_title"

    iget-object v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "extra_content"

    iget-object v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$content:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "extra_button_type"

    iget v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupButtontype:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "extra_cancel"

    iget-object v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$cancelTxt:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "extra_confirm"

    iget-object v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$confirmTxt:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "extra_data"

    iget-object v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$extraData:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$activity:Landroid/app/Activity;

    iget v2, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$id:I

    invoke-static {}, Lcom/moba/unityplugin/login/dialog/PopupCreator;->-$$Nest$sfgetpopupImpl()Ljava/util/Map;

    move-result-object v3

    iget v4, p0, Lcom/moba/unityplugin/login/dialog/PopupCreator$1;->val$popupType:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Class;

    invoke-static {v1, v2, v0, v3}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->show(Landroid/app/Activity;ILandroid/os/Bundle;Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "create,  Exception:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PopupCreator"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
