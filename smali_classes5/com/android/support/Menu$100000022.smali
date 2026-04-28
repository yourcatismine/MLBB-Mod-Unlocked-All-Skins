.class Lcom/android/support/Menu$100000022;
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
    name = "100000022"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/support/Menu$100000022$100000019;,
        Lcom/android/support/Menu$100000022$100000020;,
        Lcom/android/support/Menu$100000022$100000021;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu;

.field private final val$edittextstring:Lcom/android/support/Menu$EditTextString;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/support/Menu;Ljava/lang/String;Lcom/android/support/Menu$EditTextString;Landroid/widget/TextView;I)V
    .locals 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v7, v0

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    move-object v7, v0

    move-object v8, v1

    iput-object v8, v7, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object v7, v0

    move-object v8, v2

    iput-object v8, v7, Lcom/android/support/Menu$100000022;->val$featName:Ljava/lang/String;

    move-object v7, v0

    move-object v8, v3

    iput-object v8, v7, Lcom/android/support/Menu$100000022;->val$edittextstring:Lcom/android/support/Menu$EditTextString;

    move-object v7, v0

    move-object v8, v4

    iput-object v8, v7, Lcom/android/support/Menu$100000022;->val$textView:Landroid/widget/TextView;

    move-object v7, v0

    move v8, v5

    iput v8, v7, Lcom/android/support/Menu$100000022;->val$featNum:I

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000022;)Lcom/android/support/Menu;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 28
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
    .line 1087
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    new-instance v16, Landroid/app/AlertDialog$Builder;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v18, v0

    const/16 v19, 0x2

    invoke-direct/range {v17 .. v19}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual/range {v16 .. v16}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v16

    move-object/from16 v5, v16

    .line 1088
    sget v16, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v17, 0x13

    move/from16 v0, v16

    move/from16 v1, v17

    if-lt v0, v1, :cond_0

    .line 1089
    move-object/from16 v16, v5

    invoke-virtual/range {v16 .. v16}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/view/Window;

    sget v17, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v18, 0x1a

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_1

    const/16 v17, 0x7f6

    :goto_0
    invoke-virtual/range {v16 .. v17}, Landroid/view/Window;->setType(I)V

    .line 1091
    :cond_0
    move-object/from16 v16, v5

    new-instance v17, Lcom/android/support/Menu$100000022$100000019;

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    move-object/from16 v19, v2

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu$100000022$100000019;-><init>(Lcom/android/support/Menu$100000022;)V

    invoke-virtual/range {v16 .. v17}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1099
    new-instance v16, Landroid/widget/LinearLayout;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v18}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, v16

    .line 1100
    move-object/from16 v16, v6

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    const/16 v18, 0x2

    invoke-static/range {v17 .. v18}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v17

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0x2

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    const/16 v20, 0x2

    invoke-static/range {v19 .. v20}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0x2

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    invoke-virtual/range {v16 .. v20}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1101
    move-object/from16 v16, v6

    const/16 v17, 0x1

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1102
    new-instance v16, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    invoke-direct/range {v17 .. v17}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v7, v16

    .line 1103
    move-object/from16 v16, v7

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1104
    move-object/from16 v16, v7

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    const/16 v18, 0x5

    invoke-static/range {v17 .. v18}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v17

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1105
    move-object/from16 v16, v7

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    const/16 v18, 0x2

    invoke-static/range {v17 .. v18}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v17

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v16 .. v18}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1106
    move-object/from16 v16, v6

    move-object/from16 v17, v7

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1107
    move-object/from16 v16, v6

    const/high16 v17, 0x40a00000    # 5.0f

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1110
    new-instance v16, Landroid/widget/TextView;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v18}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v16

    .line 1111
    move-object/from16 v16, v8

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    const-string v19, "<u>"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->val$featName:Ljava/lang/String;

    move-object/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v17

    const-string v18, "</u>"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1112
    move-object/from16 v16, v8

    const/16 v17, 0x11

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setGravity(I)V

    .line 1113
    move-object/from16 v16, v8

    sget-object v17, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1114
    move-object/from16 v16, v8

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1115
    move-object/from16 v16, v8

    const/high16 v17, 0x41b00000    # 22.0f

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1118
    new-instance v16, Landroid/widget/TextView;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v18}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v9, v16

    .line 1119
    move-object/from16 v16, v9

    const/16 v17, 0x11

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setGravity(I)V

    .line 1120
    move-object/from16 v16, v9

    const/high16 v17, 0x41600000    # 14.0f

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1121
    move-object/from16 v16, v9

    const-string v17, "Click \"Set Value\" button to apply changes || outside to cancel"

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1122
    move-object/from16 v16, v9

    const/16 v17, 0xa

    const/16 v18, 0xf

    const/16 v19, 0xa

    const/16 v20, 0xa

    invoke-virtual/range {v16 .. v20}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1123
    move-object/from16 v16, v9

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1125
    new-instance v16, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    const/16 v18, -0x1

    const/16 v19, -0x2

    invoke-direct/range {v17 .. v19}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v10, v16

    .line 1126
    move-object/from16 v16, v10

    const/16 v17, 0x1

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, v16

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1129
    new-instance v16, Landroid/widget/EditText;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v18}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object/from16 v11, v16

    .line 1130
    move-object/from16 v16, v11

    move-object/from16 v17, v10

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1131
    move-object/from16 v16, v11

    const/16 v17, 0x1

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 1132
    move-object/from16 v16, v11

    const-string v17, "Write Text"

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1133
    move-object/from16 v16, v11

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    const/16 v18, 0x12c

    invoke-static/range {v17 .. v18}, Lcom/android/support/Menu;->access$1000059(Lcom/android/support/Menu;I)I

    move-result v17

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setWidth(I)V

    .line 1134
    move-object/from16 v16, v11

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1135
    move-object/from16 v16, v11

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->val$edittextstring:Lcom/android/support/Menu$EditTextString;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/android/support/Menu$EditTextString;->getString()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1136
    move-object/from16 v16, v11

    new-instance v17, Lcom/android/support/Menu$100000022$100000020;

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    move-object/from16 v19, v2

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu$100000022$100000020;-><init>(Lcom/android/support/Menu$100000022;)V

    invoke-virtual/range {v16 .. v17}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1147
    move-object/from16 v16, v11

    invoke-virtual/range {v16 .. v16}, Landroid/widget/EditText;->requestFocus()Z

    move-result v16

    .line 1150
    new-instance v16, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    const/16 v18, -0x1

    const/16 v19, -0x2

    invoke-direct/range {v17 .. v19}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v12, v16

    .line 1151
    move-object/from16 v16, v12

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    const/16 v18, 0xf

    invoke-static/range {v17 .. v18}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v17

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    const/16 v19, 0xa

    invoke-static/range {v18 .. v19}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v18

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v19, v0

    const/16 v20, 0xf

    invoke-static/range {v19 .. v20}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0xa

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    invoke-virtual/range {v16 .. v20}, Landroid/widget/ActionMenuView$LayoutParams;->setMargins(IIII)V

    .line 1153
    new-instance v16, Landroid/widget/Button;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v18}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v13, v16

    .line 1154
    move-object/from16 v16, v13

    move-object/from16 v17, v12

    invoke-virtual/range {v16 .. v17}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1155
    new-instance v16, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v27, v16

    move-object/from16 v16, v27

    move-object/from16 v17, v27

    invoke-direct/range {v17 .. v17}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v14, v16

    .line 1156
    move-object/from16 v16, v14

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1157
    move-object/from16 v16, v14

    const/16 v17, 0x8

    move/from16 v0, v17

    new-array v0, v0, [F

    move-object/from16 v17, v0

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x0

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0x14

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x1

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0x14

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x2

    const/16 v20, 0x0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x3

    const/16 v20, 0x0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x4

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0x14

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x5

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v20, v0

    const/16 v21, 0x14

    invoke-static/range {v20 .. v21}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v20

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x6

    const/16 v20, 0x0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    const/16 v19, 0x7

    const/16 v20, 0x0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    aput v20, v18, v19

    invoke-virtual/range {v16 .. v17}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1158
    move-object/from16 v16, v14

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    const/16 v18, 0x2

    invoke-static/range {v17 .. v18}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v17

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v18, v0

    invoke-virtual/range {v16 .. v18}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1159
    move-object/from16 v16, v13

    move-object/from16 v17, v14

    invoke-virtual/range {v16 .. v17}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1160
    move-object/from16 v16, v13

    move-object/from16 v17, v2

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->this$0:Lcom/android/support/Menu;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Landroid/widget/Button;->setTextColor(I)V

    .line 1161
    move-object/from16 v16, v13

    const/16 v17, 0xf

    const/16 v18, 0xa

    const/16 v19, 0xf

    const/16 v20, 0xa

    invoke-virtual/range {v16 .. v20}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1162
    move-object/from16 v16, v13

    const-string v17, "SET VALUE"

    invoke-virtual/range {v16 .. v17}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1163
    move-object/from16 v16, v13

    new-instance v17, Lcom/android/support/Menu$100000022$100000021;

    move-object/from16 v27, v17

    move-object/from16 v17, v27

    move-object/from16 v18, v27

    move-object/from16 v19, v2

    move-object/from16 v20, v11

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->val$edittextstring:Lcom/android/support/Menu$EditTextString;

    move-object/from16 v21, v0

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->val$textView:Landroid/widget/TextView;

    move-object/from16 v22, v0

    move-object/from16 v23, v2

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/android/support/Menu$100000022;->val$featName:Ljava/lang/String;

    move-object/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu$100000022;->val$featNum:I

    move/from16 v25, v0

    invoke-direct/range {v18 .. v25}, Lcom/android/support/Menu$100000022$100000021;-><init>(Lcom/android/support/Menu$100000022;Landroid/widget/EditText;Lcom/android/support/Menu$EditTextString;Landroid/widget/TextView;Ljava/lang/String;Landroid/app/AlertDialog;I)V

    invoke-virtual/range {v16 .. v17}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1174
    move-object/from16 v16, v6

    move-object/from16 v17, v8

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1175
    move-object/from16 v16, v6

    move-object/from16 v17, v9

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1176
    move-object/from16 v16, v6

    move-object/from16 v17, v11

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1177
    move-object/from16 v16, v6

    move-object/from16 v17, v13

    invoke-virtual/range {v16 .. v17}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1178
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    invoke-virtual/range {v16 .. v17}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 1179
    move-object/from16 v16, v5

    invoke-virtual/range {v16 .. v16}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 1089
    :cond_1
    const/16 v17, 0x7d2

    goto/16 :goto_0
.end method
