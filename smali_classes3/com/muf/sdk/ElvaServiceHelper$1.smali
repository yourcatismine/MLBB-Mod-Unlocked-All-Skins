.class Lcom/muf/sdk/ElvaServiceHelper$1;
.super Ljava/lang/Object;
.source "ElvaServiceHelper.java"

# interfaces
.implements Lnet/aihelp/ui/listener/OnSpecificFormSubmittedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/ElvaServiceHelper;->setAllowUpload()V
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
.method public onFormSubmitted()V
    .locals 3

    invoke-static {}, Lcom/muf/sdk/ElvaServiceHelper;->access$0()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/muf/sdk/ElvaServiceHelper;->access$0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ElvaCallback"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/muf/sdk/ElvaServiceHelper;->access$1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
