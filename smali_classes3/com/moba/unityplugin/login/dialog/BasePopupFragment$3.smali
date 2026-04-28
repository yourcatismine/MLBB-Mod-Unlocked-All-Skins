.class Lcom/moba/unityplugin/login/dialog/BasePopupFragment$3;
.super Ljava/lang/Object;
.source "BasePopupFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/login/dialog/BasePopupFragment;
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

    iput-object p1, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$3;->this$0:Lcom/moba/unityplugin/login/dialog/BasePopupFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$3;->this$0:Lcom/moba/unityplugin/login/dialog/BasePopupFragment;

    invoke-static {v0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->-$$Nest$fgetonInstanceSaveState(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/login/dialog/BasePopupFragment$3;->this$0:Lcom/moba/unityplugin/login/dialog/BasePopupFragment;

    invoke-static {v0}, Lcom/moba/unityplugin/login/dialog/BasePopupFragment;->-$$Nest$monLayoutChange(Lcom/moba/unityplugin/login/dialog/BasePopupFragment;)V

    :cond_0
    return-void
.end method
