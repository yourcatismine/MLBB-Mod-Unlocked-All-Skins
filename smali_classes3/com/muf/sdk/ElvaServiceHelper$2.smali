.class Lcom/muf/sdk/ElvaServiceHelper$2;
.super Ljava/lang/Object;
.source "ElvaServiceHelper.java"

# interfaces
.implements Lnet/aihelp/ui/listener/OnAIHelpInitializedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/ElvaServiceHelper;->internalInit(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$gameObjectName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/ElvaServiceHelper$2;->val$gameObjectName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAIHelpInitialized()V
    .locals 3

    iget-object v0, p0, Lcom/muf/sdk/ElvaServiceHelper$2;->val$gameObjectName:Ljava/lang/String;

    const-string v1, "OnInitSuccess"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/muf/sdk/ElvaServiceHelper;->access$1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
