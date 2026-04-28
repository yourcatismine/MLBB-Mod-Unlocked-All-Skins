.class Lcom/android/support/Menu$100000015;
.super Ljava/lang/Object;
.source "Menu.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000015"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/support/Menu$100000015$100000012;,
        Lcom/android/support/Menu$100000015$100000013;,
        Lcom/android/support/Menu$100000015$100000014;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu;

.field private final val$button:Landroid/widget/Button;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$maxValue:I

.field private final val$numOnly:Z


# direct methods
.method constructor <init>(Lcom/android/support/Menu;ZILandroid/widget/Button;Ljava/lang/String;I)V
    .locals 10

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v6, p6

    move-object v8, v0

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    move-object v8, v0

    move-object v9, v1

    iput-object v9, v8, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    move-object v8, v0

    move v9, v2

    iput-boolean v9, v8, Lcom/android/support/Menu$100000015;->val$numOnly:Z

    move-object v8, v0

    move v9, v3

    iput v9, v8, Lcom/android/support/Menu$100000015;->val$maxValue:I

    move-object v8, v0

    move-object v9, v4

    iput-object v9, v8, Lcom/android/support/Menu$100000015;->val$button:Landroid/widget/Button;

    move-object v8, v0

    move-object v9, v5

    iput-object v9, v8, Lcom/android/support/Menu$100000015;->val$featName:Ljava/lang/String;

    move-object v8, v0

    move v9, v6

    iput v9, v8, Lcom/android/support/Menu$100000015;->val$featNum:I

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000015;)Lcom/android/support/Menu;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 21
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
    .line 840
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v9, Landroid/app/AlertDialog$Builder;

    move-object/from16 v20, v9

    move-object/from16 v9, v20

    move-object/from16 v10, v20

    move-object v11, v1

    iget-object v11, v11, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    const/4 v12, 0x2

    invoke-direct {v10, v11, v12}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v9}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v9

    move-object v4, v9

    .line 841
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x13

    if-lt v9, v10, :cond_0

    .line 844
    :cond_0
    move-object v9, v4

    new-instance v10, Lcom/android/support/Menu$100000015$100000012;

    move-object/from16 v20, v10

    move-object/from16 v10, v20

    move-object/from16 v11, v20

    move-object v12, v1

    invoke-direct {v11, v12}, Lcom/android/support/Menu$100000015$100000012;-><init>(Lcom/android/support/Menu$100000015;)V

    invoke-virtual {v9, v10}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 852
    new-instance v9, Landroid/widget/LinearLayout;

    move-object/from16 v20, v9

    move-object/from16 v9, v20

    move-object/from16 v10, v20

    move-object v11, v1

    iget-object v11, v11, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v5, v9

    .line 853
    move-object v9, v5

    const/4 v10, 0x5

    const/4 v11, 0x5

    const/4 v12, 0x5

    const/4 v13, 0x5

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 854
    move-object v9, v5

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 858
    new-instance v9, Landroid/widget/EditText;

    move-object/from16 v20, v9

    move-object/from16 v9, v20

    move-object/from16 v10, v20

    move-object v11, v1

    iget-object v11, v11, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v6, v9

    .line 859
    move-object v9, v6

    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 860
    move-object v9, v6

    move-object v10, v1

    iget-object v10, v10, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    const/16 v11, 0x12c

    invoke-static {v10, v11}, Lcom/android/support/Menu;->access$1000048(Lcom/android/support/Menu;I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setWidth(I)V

    .line 861
    move-object v9, v6

    const/high16 v10, -0x10000

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 862
    move-object v9, v1

    iget-boolean v9, v9, Lcom/android/support/Menu$100000015;->val$numOnly:Z

    if-eqz v9, :cond_1

    .line 863
    move-object v9, v6

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setInputType(I)V

    .line 864
    move-object v9, v6

    const-string v10, "0123456789-"

    invoke-static {v10}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 865
    const/4 v9, 0x1

    new-array v9, v9, [Landroid/text/InputFilter;

    move-object v7, v9

    .line 866
    move-object v9, v7

    const/4 v10, 0x0

    new-instance v11, Landroid/text/InputFilter$LengthFilter;

    move-object/from16 v20, v11

    move-object/from16 v11, v20

    move-object/from16 v12, v20

    const/16 v13, 0xa

    invoke-direct {v12, v13}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v11, v9, v10

    .line 867
    move-object v9, v6

    move-object v10, v7

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 871
    :cond_1
    move-object v9, v6

    new-instance v10, Lcom/android/support/Menu$100000015$100000013;

    move-object/from16 v20, v10

    move-object/from16 v10, v20

    move-object/from16 v11, v20

    move-object v12, v1

    invoke-direct {v11, v12}, Lcom/android/support/Menu$100000015$100000013;-><init>(Lcom/android/support/Menu$100000015;)V

    invoke-virtual {v9, v10}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 882
    move-object v9, v6

    invoke-virtual {v9}, Landroid/widget/EditText;->requestFocus()Z

    move-result v9

    .line 885
    new-instance v9, Landroid/widget/Button;

    move-object/from16 v20, v9

    move-object/from16 v9, v20

    move-object/from16 v10, v20

    move-object v11, v1

    iget-object v11, v11, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v7, v9

    .line 886
    move-object v9, v7

    move-object v10, v1

    iget-object v10, v10, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    iget v10, v10, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 887
    move-object v9, v7

    move-object v10, v1

    iget-object v10, v10, Lcom/android/support/Menu$100000015;->this$0:Lcom/android/support/Menu;

    iget v10, v10, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 888
    move-object v9, v7

    const-string v10, "OK"

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 889
    move-object v9, v7

    new-instance v10, Lcom/android/support/Menu$100000015$100000014;

    move-object/from16 v20, v10

    move-object/from16 v10, v20

    move-object/from16 v11, v20

    move-object v12, v1

    move-object v13, v1

    iget-boolean v13, v13, Lcom/android/support/Menu$100000015;->val$numOnly:Z

    move-object v14, v6

    move-object v15, v1

    iget v15, v15, Lcom/android/support/Menu$100000015;->val$maxValue:I

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu$100000015;->val$button:Landroid/widget/Button;

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000015;->val$featName:Ljava/lang/String;

    move-object/from16 v17, v0

    move-object/from16 v18, v4

    move-object/from16 v19, v1

    move-object/from16 v0, v19

    iget v0, v0, Lcom/android/support/Menu$100000015;->val$featNum:I

    move/from16 v19, v0

    invoke-direct/range {v11 .. v19}, Lcom/android/support/Menu$100000015$100000014;-><init>(Lcom/android/support/Menu$100000015;ZLandroid/widget/EditText;ILandroid/widget/Button;Ljava/lang/String;Landroid/app/AlertDialog;I)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 915
    move-object v9, v5

    move-object v10, v6

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 916
    move-object v9, v5

    move-object v10, v7

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 917
    move-object v9, v4

    move-object v10, v5

    invoke-virtual {v9, v10}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 918
    move-object v9, v4

    invoke-virtual {v9}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
