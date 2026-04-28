.class Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;
.super Ljava/lang/Object;
.source "KitWebDialog.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moonton/Accountkit/KitWebDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GlobalLayoutListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moonton/Accountkit/KitWebDialog;


# direct methods
.method private constructor <init>(Lcom/moonton/Accountkit/KitWebDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moonton/Accountkit/KitWebDialog;Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;-><init>(Lcom/moonton/Accountkit/KitWebDialog;)V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 7

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v1}, Lcom/moonton/Accountkit/KitWebDialog;->access$5(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget-object v2, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v2}, Lcom/moonton/Accountkit/KitWebDialog;->access$5(Lcom/moonton/Accountkit/KitWebDialog;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v4, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {v4}, Lcom/moonton/Accountkit/KitWebDialog;->displaySize()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->y:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v4, v0

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$6(Lcom/moonton/Accountkit/KitWebDialog;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$7(Lcom/moonton/Accountkit/KitWebDialog;)I

    move-result v0

    if-ne v0, v4, :cond_2

    if-nez v4, :cond_4

    :cond_2
    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0, v2}, Lcom/moonton/Accountkit/KitWebDialog;->access$8(Lcom/moonton/Accountkit/KitWebDialog;Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$1(Lcom/moonton/Accountkit/KitWebDialog;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/moonton/Accountkit/KitWebDialog;->access$9(Lcom/moonton/Accountkit/KitWebDialog;I)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0, v3}, Lcom/moonton/Accountkit/KitWebDialog;->access$8(Lcom/moonton/Accountkit/KitWebDialog;Z)V

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0}, Lcom/moonton/Accountkit/KitWebDialog;->access$1(Lcom/moonton/Accountkit/KitWebDialog;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/moonton/Accountkit/KitWebDialog;->access$9(Lcom/moonton/Accountkit/KitWebDialog;I)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;

    iget-object v3, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v3}, Lcom/moonton/Accountkit/KitWebDialog;->access$1(Lcom/moonton/Accountkit/KitWebDialog;)I

    move-result v5

    invoke-direct {v2, v3, v5}, Lcom/moonton/Accountkit/KitWebDialog$DelayHideKeybarod;-><init>(Lcom/moonton/Accountkit/KitWebDialog;I)V

    const-wide/16 v5, 0xc8

    invoke-virtual {v0, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1
    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-static {v0, v4}, Lcom/moonton/Accountkit/KitWebDialog;->access$10(Lcom/moonton/Accountkit/KitWebDialog;I)V

    :cond_4
    if-eqz v1, :cond_5

    iget-object v0, p0, Lcom/moonton/Accountkit/KitWebDialog$GlobalLayoutListener;->this$0:Lcom/moonton/Accountkit/KitWebDialog;

    invoke-virtual {v0}, Lcom/moonton/Accountkit/KitWebDialog;->HideSystemUI()V

    :cond_5
    return-void
.end method
