.class final Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient$showError$builder$2;
.super Ljava/lang/Object;
.source "VKWebViewAuthActivity.kt"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;->showError(Landroid/webkit/WebView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "Landroid/content/DialogInterface;",
        "kotlin.jvm.PlatformType",
        "<anonymous parameter 1>",
        "",
        "onClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;


# direct methods
.method constructor <init>(Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;)V
    .locals 0

    iput-object p1, p0, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient$showError$builder$2;->this$0:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient$showError$builder$2;->this$0:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;

    iget-object p1, p1, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;->this$0:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity;->setResult(I)V

    iget-object p1, p0, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient$showError$builder$2;->this$0:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;

    iget-object p1, p1, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity$OAuthWebViewClient;->this$0:Lcom/vk/api/sdk/ui/VKWebViewAuthActivity;

    invoke-virtual {p1}, Lcom/vk/api/sdk/ui/VKWebViewAuthActivity;->finish()V

    return-void
.end method
