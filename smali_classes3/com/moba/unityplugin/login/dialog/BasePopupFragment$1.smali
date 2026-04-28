.class Lcom/moba/unityplugin/login/dialog/BasePopupFragment$1;
.super Ljava/lang/Object;
.source "BasePopupFragment.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/login/dialog/BasePopupFragment;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$1;->this$0:Lcom/moba/unityplugin/login/dialog/BasePopupFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->isShowCustomerService()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moba/unityplugin/login/LogicDataProvider;->shouldRefreshCustomerServiceIconPosition()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$1;->this$0:Lcom/moba/unityplugin/login/dialog/BasePopupFragment;

    invoke-static {v0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->-$$Nest$mfindCustomerServiceIcon(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/login/LogicDataProvider;->getProvider()Lcom/moba/unityplugin/login/LogicDataProvider;

    move-result-object v0

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Lcom/moba/unityplugin/login/LogicDataProvider;->boundOfCustomerServiceIcon(FF)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    return v1
.end method
