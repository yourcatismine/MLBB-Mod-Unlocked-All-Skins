.class Lcom/moonton/Accountkit/EntryPoint$2;
.super Ljava/lang/Object;
.source "EntryPoint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moonton/Accountkit/EntryPoint;->CloseAccountKit()V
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
.method public run()V
    .locals 1

    invoke-static {}, Lcom/moonton/Accountkit/EntryPoint;->access$1()Lcom/moonton/Accountkit/KitWebDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/moonton/Accountkit/EntryPoint;->access$1()Lcom/moonton/Accountkit/KitWebDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->ReleaseResources()V

    invoke-static {}, Lcom/moonton/Accountkit/EntryPoint;->access$1()Lcom/moonton/Accountkit/KitWebDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->dismiss()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/moonton/Accountkit/EntryPoint;->access$0(Lcom/moonton/Accountkit/KitWebDialog;)V

    :cond_0
    return-void
.end method
