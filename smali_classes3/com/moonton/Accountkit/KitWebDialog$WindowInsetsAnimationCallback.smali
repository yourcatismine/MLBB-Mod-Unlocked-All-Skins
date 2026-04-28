.class Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;
.super Landroid/view/WindowInsetsAnimation$Callback;
.source "KitWebDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moonton/Accountkit/KitWebDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WindowInsetsAnimationCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moonton/Accountkit/KitWebDialog;


# direct methods
.method public constructor <init>(Lcom/moonton/Accountkit/KitWebDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Landroid/view/WindowInsetsAnimation$Callback;-><init>(I)V

    return-void
.end method


# virtual methods
.method public onEnd(Landroid/view/WindowInsetsAnimation;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/WindowInsetsAnimation$Callback;->onEnd(Landroid/view/WindowInsetsAnimation;)V

    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {p1}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object p1

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$WindowInsetsAnimationCallback;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$4(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    sget-object p1, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    const-string v0, "Hide keyboard"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onProgress(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/WindowInsets;",
            "Ljava/util/List<",
            "Landroid/view/WindowInsetsAnimation;",
            ">;)",
            "Landroid/view/WindowInsets;"
        }
    .end annotation

    return-object p1
.end method
