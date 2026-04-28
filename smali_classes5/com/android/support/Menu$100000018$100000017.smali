.class Lcom/android/support/Menu$100000018$100000017;
.super Ljava/lang/Object;
.source "Menu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu$100000018;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000017"
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu$100000018;

.field private final val$alert:Landroid/app/AlertDialog;

.field private final val$edittext:Landroid/widget/EditText;

.field private final val$edittextnum:Lcom/android/support/Menu$EditTextNum;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$maxValue:I

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/support/Menu$100000018;Landroid/widget/EditText;ILcom/android/support/Menu$EditTextNum;Landroid/widget/TextView;Ljava/lang/String;Landroid/app/AlertDialog;I)V
    .locals 12

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move-object v10, v0

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    move-object v10, v0

    move-object v11, v1

    iput-object v11, v10, Lcom/android/support/Menu$100000018$100000017;->this$0:Lcom/android/support/Menu$100000018;

    move-object v10, v0

    move-object v11, v2

    iput-object v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$edittext:Landroid/widget/EditText;

    move-object v10, v0

    move v11, v3

    iput v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$maxValue:I

    move-object v10, v0

    move-object v11, v4

    iput-object v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$edittextnum:Lcom/android/support/Menu$EditTextNum;

    move-object v10, v0

    move-object v11, v5

    iput-object v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$textView:Landroid/widget/TextView;

    move-object v10, v0

    move-object v11, v6

    iput-object v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$featName:Ljava/lang/String;

    move-object v10, v0

    move-object v11, v7

    iput-object v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$alert:Landroid/app/AlertDialog;

    move-object v10, v0

    move v11, v8

    iput v11, v10, Lcom/android/support/Menu$100000018$100000017;->val$featNum:I

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000018$100000017;)Lcom/android/support/Menu$100000018;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000018$100000017;->this$0:Lcom/android/support/Menu$100000018;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 13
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
    .line 1011
    move-object v0, p0

    move-object v1, p1

    move-object v6, v0

    :try_start_0
    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$edittext:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-interface {v6}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "0"

    :goto_0
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    move v3, v6

    .line 1014
    move-object v6, v0

    iget v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$maxValue:I

    const/4 v7, 0x0

    if-eq v6, v7, :cond_0

    move v6, v3

    move-object v7, v0

    iget v7, v7, Lcom/android/support/Menu$100000018$100000017;->val$maxValue:I

    if-lt v6, v7, :cond_0

    .line 1015
    move-object v6, v0

    iget v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$maxValue:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v3, v6

    .line 1019
    :cond_0
    :goto_1
    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$edittextnum:Lcom/android/support/Menu$EditTextNum;

    move v7, v3

    invoke-virtual {v6, v7}, Lcom/android/support/Menu$EditTextNum;->setNum(I)V

    .line 1020
    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$textView:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuffer;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    move-object v12, v9

    move-object v9, v12

    move-object v10, v12

    invoke-direct {v10}, Ljava/lang/StringBuffer;-><init>()V

    move-object v10, v0

    iget-object v10, v10, Lcom/android/support/Menu$100000018$100000017;->val$featName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, "\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, "-> "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    move v8, v3

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1021
    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$alert:Landroid/app/AlertDialog;

    invoke-virtual {v6}, Landroid/app/AlertDialog;->dismiss()V

    .line 1022
    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$featName:Ljava/lang/String;

    move-object v7, v0

    iget v7, v7, Lcom/android/support/Menu$100000018$100000017;->val$featNum:I

    move v8, v3

    invoke-static {v6, v7, v8}, Lcom/android/support/Preferences;->changeFeatureInt(Ljava/lang/String;II)V

    .line 1023
    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$edittext:Landroid/widget/EditText;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setFocusable(Z)V

    return-void

    .line 1011
    :cond_1
    move-object v6, v0

    :try_start_1
    iget-object v6, v6, Lcom/android/support/Menu$100000018$100000017;->val$edittext:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-interface {v6}, Landroid/text/Editable;->toString()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v6

    goto/16 :goto_0

    .line 1015
    :catch_0
    move-exception v6

    move-object v4, v6

    .line 1017
    const v6, 0x7ffffff8

    move v3, v6

    goto :goto_1
.end method
