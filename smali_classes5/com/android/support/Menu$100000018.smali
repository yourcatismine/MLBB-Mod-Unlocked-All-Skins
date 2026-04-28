.class Lcom/android/support/Menu$100000018;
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
    name = "100000018"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/support/Menu$100000018$100000015;,
        Lcom/android/support/Menu$100000018$100000016;,
        Lcom/android/support/Menu$100000018$100000017;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu;

.field private final val$edittextnum:Lcom/android/support/Menu$EditTextNum;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$maxValue:I

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/support/Menu;Ljava/lang/String;ILcom/android/support/Menu$EditTextNum;Landroid/widget/TextView;I)V
    .locals 10

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v6, p6

    move-object v8, v0

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    move-object v8, v0

    move-object v9, v1

    iput-object v9, v8, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object v8, v0

    move-object v9, v2

    iput-object v9, v8, Lcom/android/support/Menu$100000018;->val$featName:Ljava/lang/String;

    move-object v8, v0

    move v9, v3

    iput v9, v8, Lcom/android/support/Menu$100000018;->val$maxValue:I

    move-object v8, v0

    move-object v9, v4

    iput-object v9, v8, Lcom/android/support/Menu$100000018;->val$edittextnum:Lcom/android/support/Menu$EditTextNum;

    move-object v8, v0

    move-object v9, v5

    iput-object v9, v8, Lcom/android/support/Menu$100000018;->val$textView:Landroid/widget/TextView;

    move-object v8, v0

    move v9, v6

    iput v9, v8, Lcom/android/support/Menu$100000018;->val$featNum:I

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000018;)Lcom/android/support/Menu;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 30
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
    .line 928
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    new-instance v17, Landroid/app/AlertDialog$Builder;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    const/16 v20, 0x2

    invoke-direct/range {v18 .. v20}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v17

    move-object/from16 v5, v17

    .line 929
    sget v17, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v18, 0x13

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_0

    .line 930
    move-object/from16 v17, v5

    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/view/Window;

    sget v18, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v19, 0x1a

    move/from16 v0, v18

    move/from16 v1, v19

    if-lt v0, v1, :cond_1

    const/16 v18, 0x7f6

    :goto_0
    invoke-virtual/range {v17 .. v18}, Landroid/view/Window;->setType(I)V

    .line 932
    :cond_0
    move-object/from16 v17, v5

    new-instance v18, Lcom/android/support/Menu$100000018$100000015;

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu$100000018$100000015;-><init>(Lcom/android/support/Menu$100000018;)V

    invoke-virtual/range {v17 .. v18}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 940
    new-instance v17, Landroid/widget/LinearLayout;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, v17

    .line 941
    move-object/from16 v17, v6

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0x2

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    const/16 v20, 0x2

    invoke-static/range {v19 .. v20}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0x2

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v21, v0

    const/16 v22, 0x2

    invoke-static/range {v21 .. v22}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v21

    invoke-virtual/range {v17 .. v21}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 942
    move-object/from16 v17, v6

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 943
    new-instance v17, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    invoke-direct/range {v18 .. v18}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v7, v17

    .line 944
    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 945
    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0x5

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 946
    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0x2

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v19, v0

    invoke-virtual/range {v17 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 947
    move-object/from16 v17, v6

    move-object/from16 v18, v7

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 948
    move-object/from16 v17, v6

    const/high16 v18, 0x40a00000    # 5.0f

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 951
    new-instance v17, Landroid/widget/TextView;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v17

    .line 952
    move-object/from16 v17, v8

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v29, v19

    move-object/from16 v19, v29

    move-object/from16 v20, v29

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    const-string v20, "<u>"

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->val$featName:Ljava/lang/String;

    move-object/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    const-string v19, "</u>"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 953
    move-object/from16 v17, v8

    const/16 v18, 0x11

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setGravity(I)V

    .line 954
    move-object/from16 v17, v8

    sget-object v18, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 955
    move-object/from16 v17, v8

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setTextColor(I)V

    .line 956
    move-object/from16 v17, v8

    const/high16 v18, 0x41b00000    # 22.0f

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setTextSize(F)V

    .line 959
    new-instance v17, Landroid/widget/TextView;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v9, v17

    .line 960
    move-object/from16 v17, v9

    const/16 v18, 0x11

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setGravity(I)V

    .line 961
    move-object/from16 v17, v9

    const/high16 v18, 0x41600000    # 14.0f

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setTextSize(F)V

    .line 962
    move-object/from16 v17, v9

    const-string v18, "Click \"Set Value\" button to apply changes || outside to cancel"

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 963
    move-object/from16 v17, v9

    const/16 v18, 0xa

    const/16 v19, 0x5

    const/16 v20, 0xa

    const/16 v21, 0x5

    invoke-virtual/range {v17 .. v21}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 964
    move-object/from16 v17, v9

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setTextColor(I)V

    .line 966
    new-instance v17, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    const/16 v19, -0x1

    const/16 v20, -0x2

    invoke-direct/range {v18 .. v20}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v10, v17

    .line 967
    move-object/from16 v17, v10

    const/16 v18, 0x1

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    move-object/from16 v1, v17

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 970
    new-instance v17, Landroid/widget/EditText;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object/from16 v11, v17

    .line 971
    move-object/from16 v17, v11

    move-object/from16 v18, v10

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 972
    move-object/from16 v17, v11

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 973
    move-object/from16 v17, v11

    const-string v18, "Write Value"

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 974
    move-object/from16 v17, v11

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0x12c

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000059(Lcom/android/support/Menu;I)I

    move-result v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setWidth(I)V

    .line 975
    move-object/from16 v17, v11

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setTextColor(I)V

    .line 976
    move-object/from16 v17, v11

    const/16 v18, 0x2

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setInputType(I)V

    .line 977
    move-object/from16 v17, v11

    const-string v18, "0123456789-"

    invoke-static/range {v18 .. v18}, Landroid/text/method/DigitsKeyListener;->getInstance(Ljava/lang/String;)Landroid/text/method/DigitsKeyListener;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setKeyListener(Landroid/text/method/KeyListener;)V

    .line 978
    const/16 v17, 0x1

    move/from16 v0, v17

    new-array v0, v0, [Landroid/text/InputFilter;

    move-object/from16 v17, v0

    move-object/from16 v12, v17

    .line 979
    move-object/from16 v17, v12

    const/16 v18, 0x0

    new-instance v19, Landroid/text/InputFilter$LengthFilter;

    move-object/from16 v29, v19

    move-object/from16 v19, v29

    move-object/from16 v20, v29

    const/16 v21, 0xa

    invoke-direct/range {v20 .. v21}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v19, v17, v18

    .line 980
    move-object/from16 v17, v11

    move-object/from16 v18, v12

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 981
    move-object/from16 v17, v11

    new-instance v18, Lcom/android/support/Menu$100000018$100000016;

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu$100000018$100000016;-><init>(Lcom/android/support/Menu$100000018;)V

    invoke-virtual/range {v17 .. v18}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 992
    move-object/from16 v17, v11

    invoke-virtual/range {v17 .. v17}, Landroid/widget/EditText;->requestFocus()Z

    move-result v17

    .line 995
    new-instance v17, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    const/16 v19, -0x1

    const/16 v20, -0x2

    invoke-direct/range {v18 .. v20}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v13, v17

    .line 996
    move-object/from16 v17, v13

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0xf

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    const/16 v20, 0xa

    invoke-static/range {v19 .. v20}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0xf

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v21, v0

    const/16 v22, 0xa

    invoke-static/range {v21 .. v22}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v21

    invoke-virtual/range {v17 .. v21}, Landroid/widget/ActionMenuView$LayoutParams;->setMargins(IIII)V

    .line 998
    new-instance v17, Landroid/widget/Button;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v14, v17

    .line 999
    move-object/from16 v17, v14

    move-object/from16 v18, v13

    invoke-virtual/range {v17 .. v18}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    new-instance v17, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v29, v17

    move-object/from16 v17, v29

    move-object/from16 v18, v29

    invoke-direct/range {v18 .. v18}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v15, v17

    .line 1001
    move-object/from16 v17, v15

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1002
    move-object/from16 v17, v15

    const/16 v18, 0x8

    move/from16 v0, v18

    new-array v0, v0, [F

    move-object/from16 v18, v0

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x0

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v21, v0

    const/16 v22, 0x14

    invoke-static/range {v21 .. v22}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x1

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v21, v0

    const/16 v22, 0x14

    invoke-static/range {v21 .. v22}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x2

    const/16 v21, 0x0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x3

    const/16 v21, 0x0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x4

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v21, v0

    const/16 v22, 0x14

    invoke-static/range {v21 .. v22}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x5

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v21, v0

    const/16 v22, 0x14

    invoke-static/range {v21 .. v22}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x6

    const/16 v21, 0x0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    const/16 v20, 0x7

    const/16 v21, 0x0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v19, v20

    invoke-virtual/range {v17 .. v18}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1003
    move-object/from16 v17, v15

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0x2

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v19, v0

    invoke-virtual/range {v17 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1004
    move-object/from16 v17, v14

    move-object/from16 v18, v15

    invoke-virtual/range {v17 .. v18}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1005
    move-object/from16 v17, v14

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/Button;->setTextColor(I)V

    .line 1006
    move-object/from16 v17, v14

    const/16 v18, 0xf

    const/16 v19, 0xa

    const/16 v20, 0xf

    const/16 v21, 0xa

    invoke-virtual/range {v17 .. v21}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1007
    move-object/from16 v17, v14

    const-string v18, "SET VALUE"

    invoke-virtual/range {v17 .. v18}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1008
    move-object/from16 v17, v14

    new-instance v18, Lcom/android/support/Menu$100000018$100000017;

    move-object/from16 v29, v18

    move-object/from16 v18, v29

    move-object/from16 v19, v29

    move-object/from16 v20, v2

    move-object/from16 v21, v11

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget v0, v0, Lcom/android/support/Menu$100000018;->val$maxValue:I

    move/from16 v22, v0

    move-object/from16 v23, v2

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->val$edittextnum:Lcom/android/support/Menu$EditTextNum;

    move-object/from16 v23, v0

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->val$textView:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu$100000018;->val$featName:Ljava/lang/String;

    move-object/from16 v25, v0

    move-object/from16 v26, v5

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget v0, v0, Lcom/android/support/Menu$100000018;->val$featNum:I

    move/from16 v27, v0

    invoke-direct/range {v19 .. v27}, Lcom/android/support/Menu$100000018$100000017;-><init>(Lcom/android/support/Menu$100000018;Landroid/widget/EditText;ILcom/android/support/Menu$EditTextNum;Landroid/widget/TextView;Ljava/lang/String;Landroid/app/AlertDialog;I)V

    invoke-virtual/range {v17 .. v18}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1026
    move-object/from16 v17, v6

    move-object/from16 v18, v8

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1027
    move-object/from16 v17, v6

    move-object/from16 v18, v9

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1028
    move-object/from16 v17, v6

    move-object/from16 v18, v11

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1029
    move-object/from16 v17, v6

    move-object/from16 v18, v14

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1030
    move-object/from16 v17, v5

    move-object/from16 v18, v6

    invoke-virtual/range {v17 .. v18}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 1031
    move-object/from16 v17, v5

    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 930
    :cond_1
    const/16 v18, 0x7d2

    goto/16 :goto_0
.end method
