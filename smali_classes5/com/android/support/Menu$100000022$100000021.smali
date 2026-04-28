.class Lcom/android/support/Menu$100000022$100000021;
.super Ljava/lang/Object;
.source "Menu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu$100000022;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000021"
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu$100000022;

.field private final val$alert:Landroid/app/AlertDialog;

.field private final val$edittext:Landroid/widget/EditText;

.field private final val$edittextstring:Lcom/android/support/Menu$EditTextString;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/support/Menu$100000022;Landroid/widget/EditText;Lcom/android/support/Menu$EditTextString;Landroid/widget/TextView;Ljava/lang/String;Landroid/app/AlertDialog;I)V
    .locals 11

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object v9, v0

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    move-object v9, v0

    move-object v10, v1

    iput-object v10, v9, Lcom/android/support/Menu$100000022$100000021;->this$0:Lcom/android/support/Menu$100000022;

    move-object v9, v0

    move-object v10, v2

    iput-object v10, v9, Lcom/android/support/Menu$100000022$100000021;->val$edittext:Landroid/widget/EditText;

    move-object v9, v0

    move-object v10, v3

    iput-object v10, v9, Lcom/android/support/Menu$100000022$100000021;->val$edittextstring:Lcom/android/support/Menu$EditTextString;

    move-object v9, v0

    move-object v10, v4

    iput-object v10, v9, Lcom/android/support/Menu$100000022$100000021;->val$textView:Landroid/widget/TextView;

    move-object v9, v0

    move-object v10, v5

    iput-object v10, v9, Lcom/android/support/Menu$100000022$100000021;->val$featName:Ljava/lang/String;

    move-object v9, v0

    move-object v10, v6

    iput-object v10, v9, Lcom/android/support/Menu$100000022$100000021;->val$alert:Landroid/app/AlertDialog;

    move-object v9, v0

    move v10, v7

    iput v10, v9, Lcom/android/support/Menu$100000022$100000021;->val$featNum:I

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000022$100000021;)Lcom/android/support/Menu$100000022;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000022$100000021;->this$0:Lcom/android/support/Menu$100000022;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    .line 1166
    move-object v0, p0

    move-object v1, p1

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000021;->val$edittext:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-interface {v5}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 1167
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000021;->val$edittextstring:Lcom/android/support/Menu$EditTextString;

    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu$100000022$100000021;->val$edittext:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-interface {v6}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/support/Menu$EditTextString;->setString(Ljava/lang/String;)V

    .line 1168
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000021;->val$textView:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v10, v8

    move-object v8, v10

    move-object v9, v10

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    move-object v9, v0

    iget-object v9, v9, Lcom/android/support/Menu$100000022$100000021;->val$featName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "-> "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    move-object v7, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1169
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000021;->val$alert:Landroid/app/AlertDialog;

    invoke-virtual {v5}, Landroid/app/AlertDialog;->dismiss()V

    .line 1170
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000021;->val$featName:Ljava/lang/String;

    move-object v6, v0

    iget v6, v6, Lcom/android/support/Menu$100000022$100000021;->val$featNum:I

    move-object v7, v3

    invoke-static {v5, v6, v7}, Lcom/android/support/Preferences;->changeFeatureString(Ljava/lang/String;ILjava/lang/String;)V

    .line 1171
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000022$100000021;->val$edittext:Landroid/widget/EditText;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setFocusable(Z)V

    return-void
.end method
