.class Lcom/android/support/Menu$100000022$100000019;
.super Ljava/lang/Object;
.source "Menu.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu$100000022;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000019"
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu$100000022;


# direct methods
.method constructor <init>(Lcom/android/support/Menu$100000022;)V
    .locals 5

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/android/support/Menu$100000022$100000019;->this$0:Lcom/android/support/Menu$100000022;

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000022$100000019;)Lcom/android/support/Menu$100000022;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000022$100000019;->this$0:Lcom/android/support/Menu$100000022;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1093
    move-object v0, p0

    move-object v1, p1

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000019;->this$0:Lcom/android/support/Menu$100000022;

    invoke-static {v5}, Lcom/android/support/Menu$100000022;->access$0(Lcom/android/support/Menu$100000022;)Lcom/android/support/Menu;

    move-result-object v5

    iget-object v5, v5, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    const-string v6, "input_method"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/inputmethod/InputMethodManager;

    move-object v3, v5

    .line 1094
    move-object v5, v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V

    return-void
.end method
