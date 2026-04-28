.class Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;
.super Ljava/lang/Object;
.source "KitWebDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moonton/Accountkit/KitWebDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DelayHideKeybarod"
.end annotation


# instance fields
.field private m_iKeybaordIndex:I

.field final synthetic this$0:Lcom/moonton/Accountkit/KitWebDialog;


# direct methods
.method public constructor <init>(Lcom/moonton/Accountkit/KitWebDialog;I)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->m_iKeybaordIndex:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->m_iKeybaordIndex:I

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v1}, Lcom/moonton/Accountkit/KitWebDialog;->access$1(Lcom/moonton/Accountkit/KitWebDialog;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$2(Lcom/moonton/Accountkit/KitWebDialog;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$3(Lcom/moonton/Accountkit/KitWebDialog;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v1}, Lcom/moonton/Accountkit/KitWebDialog;->access$4(Lcom/moonton/Accountkit/KitWebDialog;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    sget-object v0, Lcom/moonton/Accountkit/EntryPoint;->TAG:Ljava/lang/String;

    const-string v1, "Hide keyboard"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
