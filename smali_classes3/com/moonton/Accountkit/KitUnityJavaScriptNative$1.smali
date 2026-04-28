.class Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;
.super Ljava/lang/Object;
.source "KitUnityJavaScriptNative.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->OnClose()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;


# direct methods
.method constructor <init>(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;->this$0:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;->this$0:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->access$0(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;)Lcom/moonton/Accountkit/KitWebDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;->this$0:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->access$0(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;)Lcom/moonton/Accountkit/KitWebDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;->this$0:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->access$0(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;)Lcom/moonton/Accountkit/KitWebDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->dismiss()V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitUnityJavaScriptNative$1;->this$0:Lcom/moonton/Accountkit/KitUnityJavaScriptNative;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moonton/Accountkit/KitUnityJavaScriptNative;->access$1(Lcom/moonton/Accountkit/KitUnityJavaScriptNative;Lcom/moonton/Accountkit/KitWebDialog;)V

    :cond_0
    return-void
.end method
