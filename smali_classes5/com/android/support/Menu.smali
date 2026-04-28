.class public Lcom/android/support/Menu;
.super Ljava/lang/Object;
.source "Menu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/support/Menu$100000000;,
        Lcom/android/support/Menu$100000001;,
        Lcom/android/support/Menu$100000002;,
        Lcom/android/support/Menu$100000003;,
        Lcom/android/support/Menu$100000004;,
        Lcom/android/support/Menu$100000005;,
        Lcom/android/support/Menu$100000006;,
        Lcom/android/support/Menu$100000007;,
        Lcom/android/support/Menu$100000008;,
        Lcom/android/support/Menu$100000009;,
        Lcom/android/support/Menu$100000010;,
        Lcom/android/support/Menu$100000011;,
        Lcom/android/support/Menu$100000012;,
        Lcom/android/support/Menu$100000013;,
        Lcom/android/support/Menu$100000014;,
        Lcom/android/support/Menu$EditTextNum;,
        Lcom/android/support/Menu$100000018;,
        Lcom/android/support/Menu$EditTextString;,
        Lcom/android/support/Menu$100000022;,
        Lcom/android/support/Menu$100000023;,
        Lcom/android/support/Menu$100000024;,
        Lcom/android/support/Menu$100000025;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "Mod_Menu"


# instance fields
.field BTN_COLOR:I

.field BtnOFF:I

.field BtnON:I

.field CategoryBG:I

.field CheckBoxColor:I

.field CurrenttabIndex:I

.field ICON_ALPHA:F

.field ICON_SIZE:I

.field MENU_BG_COLOR:I

.field MENU_CORNER:I

.field MENU_FEATURE_BG_COLOR:I

.field MENU_HEIGHT:I

.field MENU_WIDTH:I

.field NumberTxtColor:Ljava/lang/String;

.field POS_X:I

.field POS_Y:I

.field RadioColor:I

.field SeekBarColor:I

.field SeekBarProgressColor:I

.field TEXT_COLOR:I

.field TEXT_COLOR_2:I

.field Tabcheck:Landroid/graphics/drawable/GradientDrawable;

.field ToggleOFF:I

.field ToggleON:I

.field getContext:Landroid/content/Context;

.field linearLayout:Landroid/widget/LinearLayout;

.field linetiltle:Landroid/widget/LinearLayout;

.field mCollapse:Landroid/widget/LinearLayout;

.field mCollapsed:Landroid/widget/RelativeLayout;

.field mExpanded:Landroid/widget/LinearLayout;

.field mRootContainer:Landroid/widget/RelativeLayout;

.field mSettings:Landroid/widget/LinearLayout;

.field mWindowManager:Landroid/view/WindowManager;

.field mods:Landroid/widget/LinearLayout;

.field mods2:Landroid/widget/LinearLayout;

.field mods3:Landroid/widget/LinearLayout;

.field mods4:Landroid/widget/LinearLayout;

.field myurl:Ljava/lang/String;

.field overlayRequired:Z

.field rootFrame:Landroid/widget/FrameLayout;

.field scrlLL:Landroid/widget/LinearLayout$LayoutParams;

.field scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

.field scrollView:Landroid/widget/ScrollView;

.field stopChecking:Z

.field t1:Landroid/widget/TextView;

.field t2:Landroid/widget/TextView;

.field t3:Landroid/widget/TextView;

.field t4:Landroid/widget/TextView;

.field t5:Landroid/widget/TextView;

.field tabuncheck:Landroid/graphics/drawable/GradientDrawable;

.field vmParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 32

    .prologue
    .line 136
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v24, v2

    invoke-direct/range {v24 .. v24}, Ljava/lang/Object;-><init>()V

    move-object/from16 v24, v2

    const v25, -0xff0100

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->TEXT_COLOR:I

    move-object/from16 v24, v2

    const-string v25, "#FFFFFF"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move-object/from16 v24, v2

    const-string v25, "#1C262D"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->BTN_COLOR:I

    move-object/from16 v24, v2

    const-string v25, "#EE1C2A35"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->MENU_BG_COLOR:I

    move-object/from16 v24, v2

    const-string v25, "#DD141C22"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->MENU_FEATURE_BG_COLOR:I

    move-object/from16 v24, v2

    const/16 v25, 0x12c

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->MENU_WIDTH:I

    move-object/from16 v24, v2

    const/16 v25, 0xd2

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->MENU_HEIGHT:I

    move-object/from16 v24, v2

    const/16 v25, 0x0

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->POS_X:I

    move-object/from16 v24, v2

    const/16 v25, 0x64

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->POS_Y:I

    move-object/from16 v24, v2

    const/16 v25, 0xa

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->MENU_CORNER:I

    move-object/from16 v24, v2

    const/16 v25, 0x2d

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->ICON_SIZE:I

    move-object/from16 v24, v2

    const v25, 0x3f333333    # 0.7f

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->ICON_ALPHA:F

    move-object/from16 v24, v2

    const v25, -0xff0100

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->ToggleON:I

    move-object/from16 v24, v2

    const/high16 v25, -0x10000

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->ToggleOFF:I

    move-object/from16 v24, v2

    const-string v25, "#1b5e20"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->BtnON:I

    move-object/from16 v24, v2

    const-string v25, "#7f0000"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->BtnOFF:I

    move-object/from16 v24, v2

    const-string v25, "#2F3D4C"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->CategoryBG:I

    move-object/from16 v24, v2

    const-string v25, "#80CBC4"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->SeekBarColor:I

    move-object/from16 v24, v2

    const-string v25, "#80CBC4"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->SeekBarProgressColor:I

    move-object/from16 v24, v2

    const-string v25, "#80CBC4"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->CheckBoxColor:I

    move-object/from16 v24, v2

    const-string v25, "#FFFFFF"

    invoke-static/range {v25 .. v25}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Lcom/android/support/Menu;->RadioColor:I

    move-object/from16 v24, v2

    const-string v25, "#41c300"

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    move-object/from16 v24, v2

    const-string v25, "https://t.me/gamerblackzone"

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->myurl:Ljava/lang/String;

    .line 138
    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    .line 139
    move-object/from16 v24, v3

    sput-object v24, Lcom/android/support/Preferences;->context:Landroid/content/Context;

    .line 140
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/FrameLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    .line 141
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    invoke-direct/range {v25 .. v25}, Lcom/android/support/Menu;->onTouchListener()Landroid/view/View$OnTouchListener;

    move-result-object v25

    invoke-virtual/range {v24 .. v25}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 142
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/RelativeLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    .line 143
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/RelativeLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    .line 144
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 145
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->ICON_ALPHA:F

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->setAlpha(F)V

    .line 148
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    .line 149
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 150
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->MENU_BG_COLOR:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 151
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 152
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x1

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x1

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x1

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x1

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 153
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    new-instance v25, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v28, v2

    move-object/from16 v0, v28

    iget v0, v0, Lcom/android/support/Menu;->MENU_WIDTH:I

    move/from16 v28, v0

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    const/16 v28, -0x2

    invoke-direct/range {v26 .. v28}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v24, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    invoke-direct/range {v25 .. v25}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v5, v24

    .line 155
    move-object/from16 v24, v5

    move-object/from16 v25, v2

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget v0, v0, Lcom/android/support/Menu;->MENU_CORNER:I

    move/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 156
    move-object/from16 v24, v5

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->MENU_BG_COLOR:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 157
    move-object/from16 v24, v5

    move-object/from16 v25, v2

    const/16 v26, 0x1

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v26, v0

    invoke-virtual/range {v24 .. v26}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 158
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v5

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    new-instance v24, Landroid/widget/TextView;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, v24

    .line 162
    move-object/from16 v24, v6

    const-string v25, "\u2206"

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    move-object/from16 v24, v6

    const/high16 v25, 0x41a00000    # 20.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 164
    move-object/from16 v24, v6

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 165
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    const/16 v26, -0x2

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v7, v24

    .line 166
    move-object/from16 v24, v7

    const/16 v25, 0x9

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 167
    move-object/from16 v24, v7

    move-object/from16 v25, v2

    const/16 v26, 0xa

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-virtual/range {v24 .. v28}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 168
    move-object/from16 v24, v6

    move-object/from16 v25, v7

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    move-object/from16 v24, v6

    new-instance v25, Lcom/android/support/Menu$100000000;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000000;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    new-instance v24, Landroid/widget/TextView;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v24

    .line 190
    move-object/from16 v24, v2

    invoke-virtual/range {v24 .. v24}, Lcom/android/support/Menu;->Info()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    invoke-static/range {v24 .. v25}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v24

    move-object/from16 v9, v24

    .line 191
    new-instance v24, Landroid/graphics/drawable/BitmapDrawable;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v9

    const/16 v27, 0x0

    move-object/from16 v28, v9

    move-object/from16 v0, v28

    array-length v0, v0

    move/from16 v28, v0

    invoke-static/range {v26 .. v28}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v26

    invoke-direct/range {v25 .. v26}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    move-object/from16 v10, v24

    .line 192
    move-object/from16 v24, v8

    move-object/from16 v25, v10

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 193
    move-object/from16 v24, v10

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v25, v0

    sget-object v26, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual/range {v24 .. v26}, Landroid/graphics/drawable/BitmapDrawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 194
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v2

    const/16 v27, 0x14

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v11, v24

    .line 195
    move-object/from16 v24, v11

    const/16 v25, 0xb

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 196
    move-object/from16 v24, v11

    const/16 v25, 0x0

    move-object/from16 v26, v2

    const/16 v27, 0x3

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0xa

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    const/16 v28, 0x0

    invoke-virtual/range {v24 .. v28}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 197
    move-object/from16 v24, v8

    move-object/from16 v25, v11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    move-object/from16 v24, v8

    new-instance v25, Lcom/android/support/Menu$100000001;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000001;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    .line 209
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 210
    move-object/from16 v24, v2

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v25}, Lcom/android/support/Menu;->SettingsList()[Ljava/lang/String;

    move-result-object v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    move-object/from16 v26, v0

    invoke-direct/range {v24 .. v26}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    .line 211
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x5

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0xa

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 214
    new-instance v24, Landroid/widget/RelativeLayout;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v12, v24

    .line 215
    move-object/from16 v24, v12

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-virtual/range {v24 .. v28}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 216
    move-object/from16 v24, v12

    const/16 v25, 0x10

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->setVerticalGravity(I)V

    .line 218
    new-instance v24, Landroid/widget/TextView;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v3

    invoke-direct/range {v25 .. v26}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v13, v24

    .line 219
    move-object/from16 v24, v13

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 220
    move-object/from16 v24, v13

    const/high16 v25, 0x41900000    # 18.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 221
    move-object/from16 v24, v13

    const/16 v25, 0x11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setGravity(I)V

    .line 222
    new-instance v24, Landroid/widget/RelativeLayout$LayoutParams;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    const/16 v26, -0x2

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object/from16 v14, v24

    .line 223
    move-object/from16 v24, v14

    const/16 v25, 0xe

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 224
    move-object/from16 v24, v13

    move-object/from16 v25, v14

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->linetiltle:Landroid/widget/LinearLayout;

    .line 227
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->linetiltle:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    new-instance v25, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    const/16 v27, -0x1

    move-object/from16 v28, v2

    const/16 v29, 0x1

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-direct/range {v26 .. v28}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->linetiltle:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 232
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->linearLayout:Landroid/widget/LinearLayout;

    .line 233
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->linearLayout:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 235
    new-instance v24, Landroid/widget/LinearLayout;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v15, v24

    .line 236
    move-object/from16 v24, v15

    new-instance v25, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    const/16 v28, 0x1

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    const/16 v28, -0x1

    invoke-direct/range {v26 .. v28}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    move-object/from16 v24, v15

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 238
    move-object/from16 v24, v15

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 240
    new-instance v24, Landroid/widget/LinearLayout;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v16, v24

    .line 241
    move-object/from16 v24, v16

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 243
    new-instance v24, Landroid/widget/ScrollView;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object/from16 v17, v24

    .line 244
    move-object/from16 v24, v17

    const/16 v25, 0x0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 246
    new-instance v24, Landroid/widget/LinearLayout;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v18, v24

    .line 247
    move-object/from16 v24, v18

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 249
    new-instance v24, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    const/16 v26, -0x1

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v19, v24

    .line 250
    move-object/from16 v24, v19

    move-object/from16 v25, v2

    const/16 v26, 0x5

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x0

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x5

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/ActionMenuView$LayoutParams;->setMargins(IIII)V

    .line 251
    move-object/from16 v24, v18

    move-object/from16 v25, v19

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    move-object/from16 v24, v2

    new-instance v25, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    invoke-direct/range {v26 .. v26}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    .line 254
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->MENU_FEATURE_BG_COLOR:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 255
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x1

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v26, v0

    invoke-virtual/range {v24 .. v26}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 256
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0xa

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 258
    move-object/from16 v24, v2

    new-instance v25, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    invoke-direct/range {v26 .. v26}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    .line 259
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->CategoryBG:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 260
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x1

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v26, v0

    invoke-virtual/range {v24 .. v26}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 261
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0xa

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 263
    new-instance v24, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    const/16 v26, -0x1

    const/16 v27, -0x2

    invoke-direct/range {v25 .. v27}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v20, v24

    .line 264
    move-object/from16 v24, v20

    move-object/from16 v25, v2

    const/16 v26, 0x0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x5

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x0

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x5

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/ActionMenuView$LayoutParams;->setMargins(IIII)V

    .line 266
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/TextView;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    .line 267
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const-string v25, "Player Menu"

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 268
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/high16 v25, 0x41200000    # 10.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 269
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 270
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 271
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x14

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0xa

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0xa

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 272
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/16 v25, 0x11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setGravity(I)V

    .line 273
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v20

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v24, v0

    new-instance v25, Lcom/android/support/Menu$100000002;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000002;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 281
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/TextView;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    .line 282
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const-string v25, "Esp Enemy Menu"

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/high16 v25, 0x41200000    # 10.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 284
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 285
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 286
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x14

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0xa

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0xa

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 287
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/16 v25, 0x11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setGravity(I)V

    .line 288
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v20

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v24, v0

    new-instance v25, Lcom/android/support/Menu$100000003;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000003;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/TextView;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    .line 297
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const-string v25, "Monster Menu"

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 298
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/high16 v25, 0x41200000    # 10.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 299
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 300
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 301
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x14

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0xa

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0xa

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 302
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/16 v25, 0x11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setGravity(I)V

    .line 303
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v20

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v24, v0

    new-instance v25, Lcom/android/support/Menu$100000004;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000004;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/TextView;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    .line 312
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const-string v25, "Custom Mode Only"

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/high16 v25, 0x41200000    # 10.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 314
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 315
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 316
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x14

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0xa

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0xa

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 317
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/16 v25, 0x11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setGravity(I)V

    .line 318
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v20

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 319
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v24, v0

    new-instance v25, Lcom/android/support/Menu$100000005;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000005;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 326
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/TextView;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v27, v0

    invoke-direct/range {v26 .. v27}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    .line 327
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const-string v25, "Settings"

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/high16 v25, 0x41200000    # 10.0f

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextSize(F)V

    .line 329
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setTextColor(I)V

    .line 330
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 331
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x14

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0xa

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0xa

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 332
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    const/16 v25, 0x11

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setGravity(I)V

    .line 333
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    move-object/from16 v25, v20

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 334
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v24, v0

    new-instance v25, Lcom/android/support/Menu$100000006;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu$100000006;-><init>(Lcom/android/support/Menu;)V

    invoke-virtual/range {v24 .. v25}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 342
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/ScrollView;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    .line 344
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    const/16 v27, -0x1

    move-object/from16 v28, v2

    move-object/from16 v29, v2

    move-object/from16 v0, v29

    iget v0, v0, Lcom/android/support/Menu;->MENU_HEIGHT:I

    move/from16 v29, v0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-direct/range {v26 .. v28}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    .line 345
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v2

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    .line 346
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v24, v0

    const/high16 v25, 0x3f800000    # 1.0f

    move/from16 v0, v25

    move-object/from16 v1, v24

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 347
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    sget-boolean v25, Lcom/android/support/Preferences;->isExpanded:Z

    if-eqz v25, :cond_0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v25, v0

    :goto_0
    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget v0, v0, Lcom/android/support/Menu;->MENU_FEATURE_BG_COLOR:I

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 349
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    const/16 v25, 0x0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 350
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 351
    new-instance v24, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    invoke-direct/range {v25 .. v25}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v21, v24

    .line 352
    move-object/from16 v24, v21

    const/high16 v25, -0x1000000

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 353
    move-object/from16 v24, v21

    move-object/from16 v25, v2

    const/16 v26, 0xa

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0xa

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    invoke-virtual/range {v24 .. v26}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 355
    new-instance v24, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v31, v24

    move-object/from16 v24, v31

    move-object/from16 v25, v31

    invoke-direct/range {v25 .. v25}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v22, v24

    .line 356
    move-object/from16 v24, v22

    const v25, -0x777778

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 357
    move-object/from16 v24, v22

    move-object/from16 v25, v2

    const/16 v26, 0x5

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 359
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    move-object/from16 v25, v22

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setVerticalScrollbarThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 360
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    move-object/from16 v25, v21

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->setVerticalScrollbarTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 362
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    .line 363
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 364
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x5

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0xa

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 366
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mods2:Landroid/widget/LinearLayout;

    .line 367
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods2:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 368
    move-object/from16 v24, v2

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v25}, Lcom/android/support/Menu;->GetFeatureList2()[Ljava/lang/String;

    move-result-object v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->mods2:Landroid/widget/LinearLayout;

    move-object/from16 v26, v0

    invoke-direct/range {v24 .. v26}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    .line 369
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods2:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x5

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0xa

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 371
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mods3:Landroid/widget/LinearLayout;

    .line 372
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods3:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 373
    move-object/from16 v24, v2

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v25}, Lcom/android/support/Menu;->GetFeatureList3()[Ljava/lang/String;

    move-result-object v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->mods3:Landroid/widget/LinearLayout;

    move-object/from16 v26, v0

    invoke-direct/range {v24 .. v26}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    .line 374
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods3:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x5

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0xa

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 376
    move-object/from16 v24, v2

    new-instance v25, Landroid/widget/LinearLayout;

    move-object/from16 v31, v25

    move-object/from16 v25, v31

    move-object/from16 v26, v31

    move-object/from16 v27, v3

    invoke-direct/range {v26 .. v27}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/android/support/Menu;->mods4:Landroid/widget/LinearLayout;

    .line 377
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods4:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    const/16 v25, 0x1

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 378
    move-object/from16 v24, v2

    move-object/from16 v25, v2

    invoke-virtual/range {v25 .. v25}, Lcom/android/support/Menu;->GetFeatureList4()[Ljava/lang/String;

    move-result-object v25

    move-object/from16 v26, v2

    move-object/from16 v0, v26

    iget-object v0, v0, Lcom/android/support/Menu;->mods4:Landroid/widget/LinearLayout;

    move-object/from16 v26, v0

    invoke-direct/range {v24 .. v26}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    .line 379
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mods4:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    const/16 v26, 0x0

    invoke-direct/range {v25 .. v26}, Lcom/android/support/Menu;->dp(I)I

    move-result v25

    move-object/from16 v26, v2

    const/16 v27, 0x5

    invoke-direct/range {v26 .. v27}, Lcom/android/support/Menu;->dp(I)I

    move-result v26

    move-object/from16 v27, v2

    const/16 v28, 0xa

    invoke-direct/range {v27 .. v28}, Lcom/android/support/Menu;->dp(I)I

    move-result v27

    move-object/from16 v28, v2

    const/16 v29, 0x0

    invoke-direct/range {v28 .. v29}, Lcom/android/support/Menu;->dp(I)I

    move-result v28

    invoke-virtual/range {v24 .. v28}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 382
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 383
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 384
    move-object/from16 v24, v12

    move-object/from16 v25, v6

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 385
    move-object/from16 v24, v12

    move-object/from16 v25, v13

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 386
    move-object/from16 v24, v12

    move-object/from16 v25, v8

    invoke-virtual/range {v24 .. v25}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 387
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v12

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 388
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->linetiltle:Landroid/widget/LinearLayout;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 389
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->linearLayout:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v16

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    move-object/from16 v24, v16

    move-object/from16 v25, v17

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 391
    move-object/from16 v24, v17

    move-object/from16 v25, v18

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 392
    move-object/from16 v24, v18

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 393
    move-object/from16 v24, v18

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 394
    move-object/from16 v24, v18

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 395
    move-object/from16 v24, v18

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    move-object/from16 v24, v18

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->linearLayout:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v15

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 399
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->linearLayout:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/android/support/Menu;->mExpanded:Landroid/widget/LinearLayout;

    move-object/from16 v24, v0

    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->linearLayout:Landroid/widget/LinearLayout;

    move-object/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v26, v13

    invoke-virtual/range {v24 .. v26}, Lcom/android/support/Menu;->Init(Landroid/content/Context;Landroid/widget/TextView;)V

    return-void

    .line 347
    :cond_0
    move-object/from16 v25, v2

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/android/support/Menu;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v25, v0

    goto/16 :goto_0
.end method

.method private Button(Landroid/widget/LinearLayout;ILjava/lang/String;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 738
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    new-instance v9, Landroid/widget/Button;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    move-object v11, v0

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v5, v9

    .line 739
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    const/4 v11, -0x1

    const/4 v12, -0x1

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v9

    .line 740
    move-object v9, v6

    move-object v10, v0

    const/4 v11, 0x7

    invoke-direct {v10, v11}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    move-object v11, v0

    const/4 v12, 0x3

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    move-object v12, v0

    const/4 v13, 0x7

    invoke-direct {v12, v13}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    move-object v13, v0

    const/4 v14, 0x3

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 741
    move-object v9, v5

    move-object v10, v6

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 742
    move-object v9, v5

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 743
    move-object v9, v5

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 744
    move-object v9, v5

    move-object v10, v3

    invoke-static {v10}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 745
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v7, v9

    .line 746
    move-object v9, v7

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 747
    move-object v9, v7

    move-object v10, v0

    const/4 v11, 0x1

    invoke-direct {v10, v11}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    const/4 v11, -0x1

    invoke-virtual {v9, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 748
    move-object v9, v7

    const/16 v10, 0x8

    new-array v10, v10, [F

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x0

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x1

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x2

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x3

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x4

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x5

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x6

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x7

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 749
    move-object v9, v5

    move-object v10, v7

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 750
    move-object v9, v5

    new-instance v10, Lcom/android/support/Menu$100000011;

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    move-object v12, v0

    move v13, v2

    move-object v14, v3

    invoke-direct {v11, v12, v13, v14}, Lcom/android/support/Menu$100000011;-><init>(Lcom/android/support/Menu;ILjava/lang/String;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 766
    move-object v9, v1

    move-object v10, v5

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private ButtonLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 770
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    new-instance v9, Landroid/widget/Button;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    move-object v11, v0

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v5, v9

    .line 771
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    const/4 v11, -0x1

    const/4 v12, -0x1

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v9

    .line 772
    move-object v9, v6

    move-object v10, v0

    const/4 v11, 0x7

    invoke-direct {v10, v11}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    move-object v11, v0

    const/4 v12, 0x3

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    move-object v12, v0

    const/4 v13, 0x7

    invoke-direct {v12, v13}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    move-object v13, v0

    const/4 v14, 0x3

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 773
    move-object v9, v5

    move-object v10, v6

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 774
    move-object v9, v5

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 775
    move-object v9, v5

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 776
    move-object v9, v5

    move-object v10, v2

    invoke-static {v10}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 777
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v7, v9

    .line 778
    move-object v9, v7

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 779
    move-object v9, v7

    move-object v10, v0

    const/4 v11, 0x1

    invoke-direct {v10, v11}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    const/4 v11, -0x1

    invoke-virtual {v9, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 780
    move-object v9, v7

    const/16 v10, 0x8

    new-array v10, v10, [F

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x0

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x1

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x2

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x3

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x4

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x5

    move-object v13, v0

    const/16 v14, 0x14

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x6

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, 0x7

    const/4 v13, 0x0

    int-to-float v13, v13

    aput v13, v11, v12

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 781
    move-object v9, v5

    move-object v10, v7

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 782
    move-object v9, v5

    new-instance v10, Lcom/android/support/Menu$100000012;

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    move-object v12, v0

    move-object v13, v3

    invoke-direct {v11, v12, v13}, Lcom/android/support/Menu$100000012;-><init>(Lcom/android/support/Menu;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 790
    move-object v9, v1

    move-object v10, v5

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private ButtonOnOff(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 794
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    new-instance v14, Landroid/widget/Button;

    move-object/from16 v23, v14

    move-object/from16 v14, v23

    move-object/from16 v15, v23

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v7, v14

    .line 795
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v23, v14

    move-object/from16 v14, v23

    move-object/from16 v15, v23

    const/16 v16, -0x1

    const/16 v17, -0x1

    invoke-direct/range {v15 .. v17}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v8, v14

    .line 796
    move-object v14, v8

    move-object v15, v1

    const/16 v16, 0x7

    invoke-direct/range {v15 .. v16}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    move-object/from16 v16, v1

    const/16 v17, 0x3

    invoke-direct/range {v16 .. v17}, Lcom/android/support/Menu;->dp(I)I

    move-result v16

    move-object/from16 v17, v1

    const/16 v18, 0x7

    invoke-direct/range {v17 .. v18}, Lcom/android/support/Menu;->dp(I)I

    move-result v17

    move-object/from16 v18, v1

    const/16 v19, 0x3

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    invoke-virtual/range {v14 .. v18}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 797
    move-object v14, v7

    move-object v15, v8

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    move-object v14, v7

    move-object v15, v1

    iget v15, v15, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setTextColor(I)V

    .line 799
    move-object v14, v7

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 801
    move-object v14, v4

    const-string v15, "OnOff_"

    const-string v16, ""

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 802
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v23, v14

    move-object/from16 v14, v23

    move-object/from16 v15, v23

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v10, v14

    .line 803
    move-object v14, v10

    move-object v15, v1

    const/16 v16, 0x1

    invoke-direct/range {v15 .. v16}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    const/16 v16, -0x1

    invoke-virtual/range {v14 .. v16}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 804
    move-object v14, v10

    const/16 v15, 0x8

    new-array v15, v15, [F

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x0

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x1

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x2

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x3

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x4

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x5

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x6

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    const/16 v17, 0x7

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 805
    move-object v14, v4

    move v15, v3

    move/from16 v16, v5

    invoke-static/range {v14 .. v16}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v14

    move v11, v14

    .line 806
    move v14, v11

    if-eqz v14, :cond_0

    .line 807
    move-object v14, v7

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v16, v9

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    const-string v16, ": ON"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 808
    move-object v14, v10

    move-object v15, v1

    iget v15, v15, Lcom/android/support/Menu;->BtnON:I

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 809
    move-object v14, v7

    move-object v15, v10

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 810
    const/4 v14, 0x0

    move v11, v14

    .line 817
    :goto_0
    move v14, v11

    move v12, v14

    .line 818
    move-object v14, v7

    new-instance v15, Lcom/android/support/Menu$100000013;

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    move-object/from16 v17, v1

    move/from16 v18, v12

    move-object/from16 v19, v9

    move/from16 v20, v3

    move-object/from16 v21, v7

    move-object/from16 v22, v10

    invoke-direct/range {v16 .. v22}, Lcom/android/support/Menu$100000013;-><init>(Lcom/android/support/Menu;ZLjava/lang/String;ILandroid/widget/Button;Landroid/graphics/drawable/GradientDrawable;)V

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 837
    move-object v14, v2

    move-object v15, v7

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 812
    :cond_0
    move-object v14, v7

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v23, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v23

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v16, v9

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    const-string v16, ": OFF"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 813
    move-object v14, v10

    move-object v15, v1

    iget v15, v15, Lcom/android/support/Menu;->BtnOFF:I

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 814
    move-object v14, v7

    move-object v15, v10

    invoke-virtual {v14, v15}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 815
    const/4 v14, 0x1

    move v11, v14

    goto :goto_0
.end method

.method private Category(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1302
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v9, Landroid/widget/LinearLayout;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    move-object v11, v0

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v4, v9

    .line 1303
    move-object v9, v4

    new-instance v10, Landroid/widget/ActionMenuView$LayoutParams;

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, -0x1

    move-object v13, v0

    const/4 v14, 0x1

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1304
    move-object v9, v4

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1306
    new-instance v9, Landroid/widget/LinearLayout;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    move-object v11, v0

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v5, v9

    .line 1307
    move-object v9, v5

    new-instance v10, Landroid/widget/ActionMenuView$LayoutParams;

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    const/4 v12, -0x1

    move-object v13, v0

    const/4 v14, 0x1

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1308
    move-object v9, v5

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->TEXT_COLOR:I

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1310
    new-instance v9, Landroid/widget/ActionMenuView$LayoutParams;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object v6, v9

    .line 1311
    move-object v9, v6

    move-object v10, v0

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lcom/android/support/Menu;->dp(I)I

    move-result v10

    move-object v11, v0

    const/4 v12, 0x2

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    move-object v12, v0

    const/4 v13, 0x0

    invoke-direct {v12, v13}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    move-object v13, v0

    const/4 v14, 0x2

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/ActionMenuView$LayoutParams;->setMargins(IIII)V

    .line 1313
    new-instance v9, Landroid/widget/TextView;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    move-object v11, v0

    iget-object v11, v11, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v7, v9

    .line 1314
    move-object v9, v7

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->CategoryBG:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1315
    move-object v9, v7

    move-object v10, v2

    invoke-static {v10}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1316
    move-object v9, v7

    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1317
    move-object v9, v7

    move-object v10, v0

    iget v10, v10, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1318
    move-object v9, v7

    const/4 v10, 0x0

    check-cast v10, Landroid/graphics/Typeface;

    const/4 v11, 0x1

    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1319
    move-object v9, v7

    const/4 v10, 0x0

    const/4 v11, 0x5

    const/4 v12, 0x0

    const/4 v13, 0x5

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1320
    move-object v9, v7

    move-object v10, v6

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1321
    move-object v9, v1

    move-object v10, v4

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1322
    move-object v9, v1

    move-object v10, v7

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1323
    move-object v9, v1

    move-object v10, v5

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private CheckBox(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 1191
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    new-instance v8, Landroid/widget/CheckBox;

    move-object v15, v8

    move-object v8, v15

    move-object v9, v15

    move-object v10, v0

    iget-object v10, v10, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    move-object v6, v8

    .line 1192
    move-object v8, v6

    move-object v9, v3

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 1193
    move-object v8, v6

    move-object v9, v0

    iget v9, v9, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 1194
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x15

    if-lt v8, v9, :cond_0

    .line 1195
    move-object v8, v6

    move-object v9, v0

    iget v9, v9, Lcom/android/support/Menu;->CheckBoxColor:I

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 1196
    :cond_0
    move-object v8, v6

    move-object v9, v3

    move v10, v2

    move v11, v4

    invoke-static {v9, v10, v11}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1197
    move-object v8, v6

    new-instance v9, Lcom/android/support/Menu$100000023;

    move-object v15, v9

    move-object v9, v15

    move-object v10, v15

    move-object v11, v0

    move-object v12, v6

    move-object v13, v3

    move v14, v2

    invoke-direct {v10, v11, v12, v13, v14}, Lcom/android/support/Menu$100000023;-><init>(Lcom/android/support/Menu;Landroid/widget/CheckBox;Ljava/lang/String;I)V

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1207
    move-object v8, v1

    move-object v9, v6

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Collapse(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 1250
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v18, v10

    move-object/from16 v10, v18

    move-object/from16 v11, v18

    const/4 v12, -0x1

    const/4 v13, -0x1

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v5, v10

    .line 1251
    move-object v10, v5

    const/4 v11, 0x0

    const/4 v12, 0x5

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1253
    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v18, v10

    move-object/from16 v10, v18

    move-object/from16 v11, v18

    move-object v12, v0

    iget-object v12, v12, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v10

    .line 1254
    move-object v10, v6

    move-object v11, v5

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1255
    move-object v10, v6

    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setVerticalGravity(I)V

    .line 1256
    move-object v10, v6

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1258
    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v18, v10

    move-object/from16 v10, v18

    move-object/from16 v11, v18

    move-object v12, v0

    iget-object v12, v12, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v10

    .line 1259
    move-object v10, v7

    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setVerticalGravity(I)V

    .line 1260
    move-object v10, v7

    const/4 v11, 0x0

    const/4 v12, 0x5

    const/4 v13, 0x0

    const/4 v14, 0x5

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1261
    move-object v10, v7

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1262
    move-object v10, v7

    const-string v11, "#222D38"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1263
    move-object v10, v7

    const/16 v11, 0x8

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1264
    move-object v10, v0

    move-object v11, v7

    iput-object v11, v10, Lcom/android/support/Menu;->mCollapse:Landroid/widget/LinearLayout;

    .line 1266
    new-instance v10, Landroid/widget/TextView;

    move-object/from16 v18, v10

    move-object/from16 v10, v18

    move-object/from16 v11, v18

    move-object v12, v0

    iget-object v12, v12, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v8, v10

    .line 1267
    move-object v10, v8

    move-object v11, v0

    iget v11, v11, Lcom/android/support/Menu;->CategoryBG:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1268
    move-object v10, v8

    new-instance v11, Ljava/lang/StringBuffer;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v18, v12

    move-object/from16 v12, v18

    move-object/from16 v13, v18

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    const-string v13, "\u25bd "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    move-object v13, v2

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v12, " \u25bd"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1269
    move-object v10, v8

    const/16 v11, 0x11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1270
    move-object v10, v8

    move-object v11, v0

    iget v11, v11, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1271
    move-object v10, v8

    const/4 v11, 0x0

    check-cast v11, Landroid/graphics/Typeface;

    const/4 v12, 0x1

    invoke-virtual {v10, v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1272
    move-object v10, v8

    const/4 v11, 0x0

    const/16 v12, 0x14

    const/4 v13, 0x0

    const/16 v14, 0x14

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1274
    move v10, v3

    if-eqz v10, :cond_0

    .line 1275
    move-object v10, v7

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1276
    move-object v10, v8

    new-instance v11, Ljava/lang/StringBuffer;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v18, v12

    move-object/from16 v12, v18

    move-object/from16 v13, v18

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    const-string v13, "\u25b3 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    move-object v13, v2

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v12, " \u25b3"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1279
    :cond_0
    move-object v10, v8

    new-instance v11, Lcom/android/support/Menu$100000025;

    move-object/from16 v18, v11

    move-object/from16 v11, v18

    move-object/from16 v12, v18

    move-object v13, v0

    move v14, v3

    move-object v15, v7

    move-object/from16 v16, v8

    move-object/from16 v17, v2

    invoke-direct/range {v12 .. v17}, Lcom/android/support/Menu$100000025;-><init>(Lcom/android/support/Menu;ZLandroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1296
    move-object v10, v6

    move-object v11, v8

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1297
    move-object v10, v6

    move-object v11, v7

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1298
    move-object v10, v1

    move-object v11, v6

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private InputNum(Landroid/widget/LinearLayout;ILjava/lang/String;I)V
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 882
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    new-instance v19, Lcom/android/support/Menu$EditTextNum;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    move-object/from16 v21, v2

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu$EditTextNum;-><init>(Lcom/android/support/Menu;)V

    move-object/from16 v8, v19

    .line 884
    new-instance v19, Landroid/widget/LinearLayout;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v21, v0

    invoke-direct/range {v20 .. v21}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v9, v19

    .line 885
    new-instance v19, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    const/16 v21, -0x1

    const/16 v22, -0x1

    invoke-direct/range {v20 .. v22}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v10, v19

    .line 886
    move-object/from16 v19, v10

    move-object/from16 v20, v2

    const/16 v21, 0xa

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x5

    invoke-direct/range {v21 .. v22}, Lcom/android/support/Menu;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x7

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move-object/from16 v23, v2

    const/16 v24, 0x5

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    invoke-virtual/range {v19 .. v23}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 887
    move-object/from16 v19, v9

    const/16 v20, 0x0

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 888
    move-object/from16 v19, v9

    const/16 v20, 0x10

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 889
    move-object/from16 v19, v9

    move-object/from16 v20, v2

    const/16 v21, 0xa

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x5

    invoke-direct/range {v21 .. v22}, Lcom/android/support/Menu;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x5

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move-object/from16 v23, v2

    const/16 v24, 0x5

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    invoke-virtual/range {v19 .. v23}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 890
    new-instance v19, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    invoke-direct/range {v20 .. v20}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v11, v19

    .line 891
    move-object/from16 v19, v11

    move-object/from16 v20, v2

    const/16 v21, 0x2

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v21, v0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 892
    move-object/from16 v19, v11

    const/16 v20, 0x8

    move/from16 v0, v20

    new-array v0, v0, [F

    move-object/from16 v20, v0

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x0

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x1

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x2

    const/16 v23, 0x0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x3

    const/16 v23, 0x0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x4

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x5

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x6

    const/16 v23, 0x0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x7

    const/16 v23, 0x0

    aput v23, v21, v22

    invoke-virtual/range {v19 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 893
    move-object/from16 v19, v9

    move-object/from16 v20, v11

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 894
    move-object/from16 v19, v9

    move-object/from16 v20, v10

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 897
    new-instance v19, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    const/16 v21, -0x2

    const/16 v22, -0x2

    invoke-direct/range {v20 .. v22}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v12, v19

    .line 898
    move-object/from16 v19, v12

    const/high16 v20, 0x3f800000    # 1.0f

    move/from16 v0, v20

    move-object/from16 v1, v19

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 900
    new-instance v19, Landroid/widget/LinearLayout;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v21, v0

    invoke-direct/range {v20 .. v21}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v13, v19

    .line 901
    move-object/from16 v19, v13

    move-object/from16 v20, v12

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    move-object/from16 v19, v13

    const/16 v20, 0x1

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 903
    move-object/from16 v19, v13

    const/16 v20, 0x11

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 905
    new-instance v19, Landroid/widget/TextView;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v21, v0

    invoke-direct/range {v20 .. v21}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v14, v19

    .line 906
    move-object/from16 v19, v5

    move/from16 v20, v4

    invoke-static/range {v19 .. v20}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v19

    move/from16 v15, v19

    .line 907
    move-object/from16 v19, v8

    move/from16 v20, v15

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_0

    const/16 v20, 0x1

    :goto_0
    invoke-virtual/range {v19 .. v20}, Lcom/android/support/Menu$EditTextNum;->setNum(I)V

    .line 908
    move-object/from16 v19, v14

    new-instance v20, Ljava/lang/StringBuffer;

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v21, Ljava/lang/StringBuffer;

    move-object/from16 v30, v21

    move-object/from16 v21, v30

    move-object/from16 v22, v30

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v22, Ljava/lang/StringBuffer;

    move-object/from16 v30, v22

    move-object/from16 v22, v30

    move-object/from16 v23, v30

    invoke-direct/range {v23 .. v23}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v23, v5

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v22

    const-string v23, "\n"

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v21

    const-string v22, "-> "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v20

    move/from16 v21, v15

    const/16 v22, 0x0

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_1

    const/16 v21, 0x1

    :goto_1
    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 909
    move-object/from16 v19, v14

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Landroid/widget/TextView;->setTextColor(I)V

    .line 910
    move-object/from16 v19, v14

    const/high16 v20, 0x41600000    # 14.0f

    invoke-virtual/range {v19 .. v20}, Landroid/widget/TextView;->setTextSize(F)V

    .line 911
    move-object/from16 v19, v14

    const/16 v20, 0x3

    invoke-virtual/range {v19 .. v20}, Landroid/widget/TextView;->setGravity(I)V

    .line 912
    move-object/from16 v19, v14

    const/16 v20, 0x5

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-virtual/range {v19 .. v23}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 915
    new-instance v19, Landroid/widget/Button;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v21, v0

    invoke-direct/range {v20 .. v21}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v16, v19

    .line 916
    move-object/from16 v19, v16

    const-string v20, "ENTER"

    invoke-virtual/range {v19 .. v20}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 918
    new-instance v19, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v30, v19

    move-object/from16 v19, v30

    move-object/from16 v20, v30

    invoke-direct/range {v20 .. v20}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v17, v19

    .line 919
    move-object/from16 v19, v17

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget v0, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    move/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 920
    move-object/from16 v19, v17

    const/16 v20, 0x8

    move/from16 v0, v20

    new-array v0, v0, [F

    move-object/from16 v20, v0

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x0

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x1

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x2

    const/16 v23, 0x0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x3

    const/16 v23, 0x0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x4

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x5

    move-object/from16 v23, v2

    const/16 v24, 0x14

    invoke-direct/range {v23 .. v24}, Lcom/android/support/Menu;->dp(I)I

    move-result v23

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x6

    const/16 v23, 0x0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    const/16 v22, 0x7

    const/16 v23, 0x0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    aput v23, v21, v22

    invoke-virtual/range {v19 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 921
    move-object/from16 v19, v17

    move-object/from16 v20, v2

    const/16 v21, 0x1

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v21, v0

    invoke-virtual/range {v19 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 922
    move-object/from16 v19, v16

    move-object/from16 v20, v17

    invoke-virtual/range {v19 .. v20}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 923
    move-object/from16 v19, v16

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Landroid/widget/Button;->setTextColor(I)V

    .line 925
    move-object/from16 v19, v16

    new-instance v20, Lcom/android/support/Menu$100000018;

    move-object/from16 v30, v20

    move-object/from16 v20, v30

    move-object/from16 v21, v30

    move-object/from16 v22, v2

    move-object/from16 v23, v5

    move/from16 v24, v6

    move-object/from16 v25, v8

    move-object/from16 v26, v14

    move/from16 v27, v4

    invoke-direct/range {v21 .. v27}, Lcom/android/support/Menu$100000018;-><init>(Lcom/android/support/Menu;Ljava/lang/String;ILcom/android/support/Menu$EditTextNum;Landroid/widget/TextView;I)V

    invoke-virtual/range {v19 .. v20}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1035
    move-object/from16 v19, v9

    move-object/from16 v20, v13

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1036
    move-object/from16 v19, v13

    move-object/from16 v20, v14

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1037
    move-object/from16 v19, v9

    move-object/from16 v20, v16

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1039
    move-object/from16 v19, v3

    move-object/from16 v20, v9

    invoke-virtual/range {v19 .. v20}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 907
    :cond_0
    move/from16 v20, v15

    goto/16 :goto_0

    .line 908
    :cond_1
    move/from16 v21, v15

    goto/16 :goto_1
.end method

.method private InputText(Landroid/widget/LinearLayout;ILjava/lang/String;)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1043
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    new-instance v18, Lcom/android/support/Menu$EditTextString;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu$EditTextString;-><init>(Lcom/android/support/Menu;)V

    move-object/from16 v7, v18

    .line 1044
    new-instance v18, Landroid/widget/LinearLayout;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v18

    .line 1045
    new-instance v18, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    const/16 v20, -0x1

    const/16 v21, -0x1

    invoke-direct/range {v19 .. v21}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v9, v18

    .line 1046
    move-object/from16 v18, v9

    move-object/from16 v19, v2

    const/16 v20, 0xa

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    const/16 v21, 0x5

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x7

    invoke-direct/range {v21 .. v22}, Lcom/android/support/Menu;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x5

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1047
    move-object/from16 v18, v8

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1048
    move-object/from16 v18, v8

    const/16 v19, 0x10

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1049
    move-object/from16 v18, v8

    move-object/from16 v19, v2

    const/16 v20, 0xa

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    const/16 v21, 0x5

    invoke-direct/range {v20 .. v21}, Lcom/android/support/Menu;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x5

    invoke-direct/range {v21 .. v22}, Lcom/android/support/Menu;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x5

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1050
    new-instance v18, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    invoke-direct/range {v19 .. v19}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v10, v18

    .line 1051
    move-object/from16 v18, v10

    move-object/from16 v19, v2

    const/16 v20, 0x2

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v20, v0

    invoke-virtual/range {v18 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1052
    move-object/from16 v18, v10

    const/16 v19, 0x8

    move/from16 v0, v19

    new-array v0, v0, [F

    move-object/from16 v19, v0

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x0

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x1

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x2

    const/16 v22, 0x0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x3

    const/16 v22, 0x0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x4

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x5

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x6

    const/16 v22, 0x0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x7

    const/16 v22, 0x0

    aput v22, v20, v21

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1053
    move-object/from16 v18, v8

    move-object/from16 v19, v10

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1054
    move-object/from16 v18, v8

    move-object/from16 v19, v9

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1057
    new-instance v18, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    const/16 v20, -0x2

    const/16 v21, -0x2

    invoke-direct/range {v19 .. v21}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    move-object/from16 v11, v18

    .line 1058
    move-object/from16 v18, v11

    const/high16 v19, 0x3f800000    # 1.0f

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1060
    new-instance v18, Landroid/widget/LinearLayout;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v12, v18

    .line 1061
    move-object/from16 v18, v12

    move-object/from16 v19, v11

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1062
    move-object/from16 v18, v12

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1063
    move-object/from16 v18, v12

    const/16 v19, 0x11

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1065
    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v13, v18

    .line 1066
    move-object/from16 v18, v5

    move/from16 v19, v4

    invoke-static/range {v18 .. v19}, Lcom/android/support/Preferences;->loadPrefString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v14, v18

    .line 1067
    move-object/from16 v18, v7

    move-object/from16 v19, v14

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    if-ne v0, v1, :cond_0

    const-string v19, ""

    :goto_0
    invoke-virtual/range {v18 .. v19}, Lcom/android/support/Menu$EditTextString;->setString(Ljava/lang/String;)V

    .line 1068
    move-object/from16 v18, v13

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v20, Ljava/lang/StringBuffer;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v21, Ljava/lang/StringBuffer;

    move-object/from16 v27, v21

    move-object/from16 v21, v27

    move-object/from16 v22, v27

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v22, v5

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v21

    const-string v22, "\n"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v20

    const-string v21, "-> "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    move-object/from16 v20, v14

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1069
    move-object/from16 v18, v13

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1070
    move-object/from16 v18, v13

    const/high16 v19, 0x41600000    # 14.0f

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1071
    move-object/from16 v18, v13

    const/16 v19, 0x3

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setGravity(I)V

    .line 1072
    move-object/from16 v18, v13

    const/16 v19, 0x5

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-virtual/range {v18 .. v22}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1075
    new-instance v18, Landroid/widget/Button;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v20, v0

    invoke-direct/range {v19 .. v20}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object/from16 v15, v18

    .line 1076
    move-object/from16 v18, v15

    const-string v19, "ENTER"

    invoke-virtual/range {v18 .. v19}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1077
    new-instance v18, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v27, v18

    move-object/from16 v18, v27

    move-object/from16 v19, v27

    invoke-direct/range {v19 .. v19}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v16, v18

    .line 1078
    move-object/from16 v18, v16

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget v0, v0, Lcom/android/support/Menu;->BTN_COLOR:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1079
    move-object/from16 v18, v16

    const/16 v19, 0x8

    move/from16 v0, v19

    new-array v0, v0, [F

    move-object/from16 v19, v0

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x0

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x1

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x2

    const/16 v22, 0x0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x3

    const/16 v22, 0x0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x4

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x5

    move-object/from16 v22, v2

    const/16 v23, 0x14

    invoke-direct/range {v22 .. v23}, Lcom/android/support/Menu;->dp(I)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x6

    const/16 v22, 0x0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    const/16 v21, 0x7

    const/16 v22, 0x0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    aput v22, v20, v21

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1080
    move-object/from16 v18, v16

    move-object/from16 v19, v2

    const/16 v20, 0x1

    invoke-direct/range {v19 .. v20}, Lcom/android/support/Menu;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v20, v0

    invoke-virtual/range {v18 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1081
    move-object/from16 v18, v15

    move-object/from16 v19, v16

    invoke-virtual/range {v18 .. v19}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1082
    move-object/from16 v18, v15

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR:I

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/Button;->setTextColor(I)V

    .line 1084
    move-object/from16 v18, v15

    new-instance v19, Lcom/android/support/Menu$100000022;

    move-object/from16 v27, v19

    move-object/from16 v19, v27

    move-object/from16 v20, v27

    move-object/from16 v21, v2

    move-object/from16 v22, v5

    move-object/from16 v23, v7

    move-object/from16 v24, v13

    move/from16 v25, v4

    invoke-direct/range {v20 .. v25}, Lcom/android/support/Menu$100000022;-><init>(Lcom/android/support/Menu;Ljava/lang/String;Lcom/android/support/Menu$EditTextString;Landroid/widget/TextView;I)V

    invoke-virtual/range {v18 .. v19}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1183
    move-object/from16 v18, v8

    move-object/from16 v19, v12

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1184
    move-object/from16 v18, v12

    move-object/from16 v19, v13

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1185
    move-object/from16 v18, v8

    move-object/from16 v19, v15

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1187
    move-object/from16 v18, v3

    move-object/from16 v19, v8

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 1067
    :cond_0
    move-object/from16 v19, v14

    goto/16 :goto_0
.end method

.method private RadioButton(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1212
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    new-instance v17, Ljava/util/LinkedList;

    move-object/from16 v26, v17

    move-object/from16 v17, v26

    move-object/from16 v18, v26

    move-object/from16 v19, v6

    const-string v20, ","

    invoke-virtual/range {v19 .. v20}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v8, v17

    .line 1214
    new-instance v17, Landroid/widget/TextView;

    move-object/from16 v26, v17

    move-object/from16 v17, v26

    move-object/from16 v18, v26

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v9, v17

    .line 1215
    move-object/from16 v17, v9

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v26, v18

    move-object/from16 v18, v26

    move-object/from16 v19, v26

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v19, v5

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    const-string v19, ":"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1216
    move-object/from16 v17, v9

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1218
    new-instance v17, Landroid/widget/RadioGroup;

    move-object/from16 v26, v17

    move-object/from16 v17, v26

    move-object/from16 v18, v26

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    move-object/from16 v10, v17

    .line 1219
    move-object/from16 v17, v10

    const/16 v18, 0xa

    const/16 v19, 0x5

    const/16 v20, 0xa

    const/16 v21, 0x5

    invoke-virtual/range {v17 .. v21}, Landroid/widget/RadioGroup;->setPadding(IIII)V

    .line 1220
    move-object/from16 v17, v10

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 1221
    move-object/from16 v17, v10

    move-object/from16 v18, v9

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 1223
    const/16 v17, 0x0

    move/from16 v11, v17

    :goto_0
    move/from16 v17, v11

    move-object/from16 v18, v8

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v18

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_1

    .line 1241
    move-object/from16 v17, v5

    move/from16 v18, v4

    invoke-static/range {v17 .. v18}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v17

    move/from16 v11, v17

    .line 1242
    move/from16 v17, v11

    const/16 v18, 0x0

    move/from16 v0, v17

    move/from16 v1, v18

    if-le v0, v1, :cond_0

    .line 1243
    move-object/from16 v17, v9

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v26, v18

    move-object/from16 v18, v26

    move-object/from16 v19, v26

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v26, v19

    move-object/from16 v19, v26

    move-object/from16 v20, v26

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v20, Ljava/lang/StringBuffer;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v21, Ljava/lang/StringBuffer;

    move-object/from16 v26, v21

    move-object/from16 v21, v26

    move-object/from16 v22, v26

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v22, v5

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v21

    const-string v22, ": <font color=\'"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v20

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/android/support/Menu;->NumberTxtColor:Ljava/lang/String;

    move-object/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    const-string v20, "\'>"

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    move-object/from16 v19, v8

    move/from16 v20, v11

    const/16 v21, 0x1

    add-int/lit8 v20, v20, -0x1

    invoke-interface/range {v19 .. v20}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/String;

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1244
    move-object/from16 v17, v10

    move/from16 v18, v11

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/RadioButton;

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 1246
    :cond_0
    move-object/from16 v17, v3

    move-object/from16 v18, v10

    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 1224
    :cond_1
    new-instance v17, Landroid/widget/RadioButton;

    move-object/from16 v26, v17

    move-object/from16 v17, v26

    move-object/from16 v18, v26

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v19, v0

    invoke-direct/range {v18 .. v19}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    move-object/from16 v12, v17

    .line 1225
    move-object/from16 v17, v5

    move-object/from16 v13, v17

    move-object/from16 v17, v8

    move/from16 v18, v11

    invoke-interface/range {v17 .. v18}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    move-object/from16 v14, v17

    .line 1226
    new-instance v17, Lcom/android/support/Menu$100000024;

    move-object/from16 v26, v17

    move-object/from16 v17, v26

    move-object/from16 v18, v26

    move-object/from16 v19, v2

    move-object/from16 v20, v9

    move-object/from16 v21, v13

    move-object/from16 v22, v14

    move/from16 v23, v4

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    invoke-direct/range {v18 .. v25}, Lcom/android/support/Menu$100000024;-><init>(Lcom/android/support/Menu;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ILandroid/widget/RadioGroup;Landroid/widget/RadioButton;)V

    move-object/from16 v15, v17

    .line 1232
    sget-object v17, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v18, v8

    move/from16 v19, v11

    invoke-interface/range {v18 .. v19}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1233
    move-object/from16 v17, v12

    move-object/from16 v18, v8

    move/from16 v19, v11

    invoke-interface/range {v18 .. v19}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/String;

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 1234
    move-object/from16 v17, v12

    const v18, -0x333334

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 1235
    sget v17, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v18, 0x15

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_2

    .line 1236
    move-object/from16 v17, v12

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget v0, v0, Lcom/android/support/Menu;->RadioColor:I

    move/from16 v18, v0

    invoke-static/range {v18 .. v18}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioButton;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 1237
    :cond_2
    move-object/from16 v17, v12

    move-object/from16 v18, v15

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1238
    move-object/from16 v17, v10

    move-object/from16 v18, v12

    invoke-virtual/range {v17 .. v18}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 1223
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0
.end method

.method private SeekBar(Landroid/widget/LinearLayout;ILjava/lang/String;II)V
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .prologue
    .line 685
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-object v14, v5

    move v15, v4

    invoke-static {v14, v15}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v14

    move v9, v14

    .line 686
    new-instance v14, Landroid/widget/LinearLayout;

    move-object/from16 v24, v14

    move-object/from16 v14, v24

    move-object/from16 v15, v24

    move-object/from16 v16, v2

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v14

    .line 687
    move-object v14, v10

    const/16 v15, 0xa

    const/16 v16, 0x5

    const/16 v17, 0x0

    const/16 v18, 0x5

    invoke-virtual/range {v14 .. v18}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 688
    move-object v14, v10

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 689
    move-object v14, v10

    const/16 v15, 0x11

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 691
    new-instance v14, Landroid/widget/TextView;

    move-object/from16 v24, v14

    move-object/from16 v14, v24

    move-object/from16 v15, v24

    move-object/from16 v16, v2

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v11, v14

    .line 692
    sget-boolean v14, Lcom/android/support/Preferences;->loadPref:Z

    if-eqz v14, :cond_2

    .line 693
    move-object v14, v11

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v24, v16

    move-object/from16 v16, v24

    move-object/from16 v17, v24

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v24, v17

    move-object/from16 v17, v24

    move-object/from16 v18, v24

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v18, v5

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v17

    const-string v18, " -> "

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v16

    move/from16 v17, v9

    const/16 v18, 0x0

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_1

    move/from16 v17, v6

    :goto_0
    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    const-string v16, "(SAVED VALUE)"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 699
    :goto_1
    move-object v14, v11

    move-object v15, v2

    iget v15, v15, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 701
    new-instance v14, Landroid/widget/SeekBar;

    move-object/from16 v24, v14

    move-object/from16 v14, v24

    move-object/from16 v15, v24

    move-object/from16 v16, v2

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    move-object v12, v14

    .line 702
    move-object v14, v12

    const/16 v15, 0x19

    const/16 v16, 0xa

    const/16 v17, 0x23

    const/16 v18, 0xa

    invoke-virtual/range {v14 .. v18}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 703
    move-object v14, v12

    move v15, v7

    invoke-virtual {v14, v15}, Landroid/widget/SeekBar;->setMax(I)V

    .line 704
    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x1a

    if-lt v14, v15, :cond_0

    .line 705
    move-object v14, v12

    move v15, v6

    invoke-virtual {v14, v15}, Landroid/widget/SeekBar;->setMin(I)V

    .line 706
    :cond_0
    move-object v14, v12

    move v15, v9

    const/16 v16, 0x0

    move/from16 v0, v16

    if-ne v15, v0, :cond_3

    move v15, v6

    :goto_2
    invoke-virtual {v14, v15}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 707
    move-object v14, v12

    invoke-virtual {v14}, Landroid/widget/SeekBar;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v14

    move-object v15, v2

    iget v15, v15, Lcom/android/support/Menu;->SeekBarColor:I

    sget-object v16, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual/range {v14 .. v16}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 708
    move-object v14, v12

    invoke-virtual {v14}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v14

    move-object v15, v2

    iget v15, v15, Lcom/android/support/Menu;->SeekBarProgressColor:I

    sget-object v16, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual/range {v14 .. v16}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 709
    move-object v14, v12

    new-instance v15, Lcom/android/support/Menu$100000010;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    move-object/from16 v17, v2

    move/from16 v18, v6

    move-object/from16 v19, v5

    move/from16 v20, v4

    move-object/from16 v21, v11

    invoke-direct/range {v16 .. v21}, Lcom/android/support/Menu$100000010;-><init>(Lcom/android/support/Menu;ILjava/lang/String;ILandroid/widget/TextView;)V

    invoke-virtual {v14, v15}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 731
    move-object v14, v10

    move-object v15, v11

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 732
    move-object v14, v10

    move-object v15, v12

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 734
    move-object v14, v3

    move-object v15, v10

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 693
    :cond_1
    move/from16 v17, v9

    goto/16 :goto_0

    .line 696
    :cond_2
    move-object v14, v11

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v24, v15

    move-object/from16 v15, v24

    move-object/from16 v16, v24

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v24, v16

    move-object/from16 v16, v24

    move-object/from16 v17, v24

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v17, v5

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v16

    const-string v17, " -> "

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    const-string v16, "DEFAULT"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 706
    :cond_3
    move v15, v9

    goto/16 :goto_2
.end method

.method private Spinner(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 841
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    const-string v14, "Mod_Menu"

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v16, Ljava/lang/StringBuffer;

    move-object/from16 v21, v16

    move-object/from16 v16, v21

    move-object/from16 v17, v21

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v17, Ljava/lang/StringBuffer;

    move-object/from16 v21, v17

    move-object/from16 v17, v21

    move-object/from16 v18, v21

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v18, Ljava/lang/StringBuffer;

    move-object/from16 v21, v18

    move-object/from16 v18, v21

    move-object/from16 v19, v21

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v19, Ljava/lang/StringBuffer;

    move-object/from16 v21, v19

    move-object/from16 v19, v21

    move-object/from16 v20, v21

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuffer;-><init>()V

    const-string v20, "spinner "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v19

    move/from16 v20, v3

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    const-string v19, " "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v17

    move-object/from16 v18, v4

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v16

    const-string v17, " "

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    move-object/from16 v16, v5

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    .line 842
    new-instance v14, Ljava/util/LinkedList;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    move-object/from16 v16, v5

    const-string v17, ","

    invoke-virtual/range {v16 .. v17}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    invoke-direct/range {v15 .. v16}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    move-object v7, v14

    .line 846
    new-instance v14, Landroid/widget/LinearLayout;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v8, v14

    .line 847
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    const/16 v16, -0x1

    const/16 v17, -0x2

    invoke-direct/range {v15 .. v17}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v9, v14

    .line 848
    move-object v14, v9

    move-object v15, v1

    const/16 v16, 0x7

    invoke-direct/range {v15 .. v16}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    move-object/from16 v16, v1

    const/16 v17, 0x3

    invoke-direct/range {v16 .. v17}, Lcom/android/support/Menu;->dp(I)I

    move-result v16

    move-object/from16 v17, v1

    const/16 v18, 0x7

    invoke-direct/range {v17 .. v18}, Lcom/android/support/Menu;->dp(I)I

    move-result v17

    move-object/from16 v18, v1

    const/16 v19, 0x3

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    invoke-virtual/range {v14 .. v18}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 849
    move-object v14, v8

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 850
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    invoke-direct {v15}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v10, v14

    .line 851
    move-object v14, v10

    move-object v15, v1

    iget v15, v15, Lcom/android/support/Menu;->BTN_COLOR:I

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 852
    move-object v14, v10

    move-object v15, v1

    const/16 v16, 0x1

    invoke-direct/range {v15 .. v16}, Lcom/android/support/Menu;->dp(I)I

    move-result v15

    const/16 v16, -0x1

    invoke-virtual/range {v14 .. v16}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 853
    move-object v14, v10

    const/16 v15, 0x8

    new-array v15, v15, [F

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x0

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x1

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x2

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x3

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x4

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x5

    move-object/from16 v18, v1

    const/16 v19, 0x14

    invoke-direct/range {v18 .. v19}, Lcom/android/support/Menu;->dp(I)I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x6

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    const/16 v17, 0x7

    const/16 v18, 0x0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    aput v18, v16, v17

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 854
    move-object v14, v8

    move-object v15, v10

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 855
    move-object v14, v8

    move-object v15, v9

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    new-instance v14, Landroid/widget/Spinner;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    const/16 v17, 0x1

    invoke-direct/range {v15 .. v17}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    move-object v11, v14

    .line 858
    move-object v14, v11

    move-object v15, v9

    invoke-virtual {v14, v15}, Landroid/widget/Spinner;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 859
    move-object v14, v11

    invoke-virtual {v14}, Landroid/widget/Spinner;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v14

    const/4 v15, 0x1

    sget-object v16, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual/range {v14 .. v16}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 861
    new-instance v14, Landroid/widget/ArrayAdapter;

    move-object/from16 v21, v14

    move-object/from16 v14, v21

    move-object/from16 v15, v21

    move-object/from16 v16, v1

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    move-object/from16 v16, v0

    const v17, 0x1090009

    move-object/from16 v18, v7

    invoke-direct/range {v15 .. v18}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    move-object v12, v14

    .line 862
    move-object v14, v12

    const v15, 0x1090009

    invoke-virtual {v14, v15}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 864
    move-object v14, v11

    move-object v15, v12

    invoke-virtual {v14, v15}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 865
    move-object v14, v11

    move-object v15, v4

    move/from16 v16, v3

    invoke-static/range {v15 .. v16}, Lcom/android/support/Preferences;->loadPrefInt(Ljava/lang/String;I)I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/widget/Spinner;->setSelection(I)V

    .line 866
    move-object v14, v11

    new-instance v15, Lcom/android/support/Menu$100000014;

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    move-object/from16 v17, v1

    move-object/from16 v18, v11

    move/from16 v19, v3

    invoke-direct/range {v16 .. v19}, Lcom/android/support/Menu$100000014;-><init>(Lcom/android/support/Menu;Landroid/widget/Spinner;I)V

    invoke-virtual {v14, v15}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 877
    move-object v14, v8

    move-object v15, v11

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 878
    move-object v14, v2

    move-object v15, v8

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Switch(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "I",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 610
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    new-instance v10, Landroid/widget/Switch;

    move-object/from16 v19, v10

    move-object/from16 v10, v19

    move-object/from16 v11, v19

    move-object v12, v0

    iget-object v12, v12, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    move-object v6, v10

    .line 611
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v19, v10

    move-object/from16 v10, v19

    move-object/from16 v11, v19

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v7, v10

    .line 612
    move-object v10, v7

    move-object v11, v0

    const/16 v12, 0x2d

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    move-object v12, v0

    const/16 v13, 0x14

    invoke-direct {v12, v13}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 613
    move-object v10, v7

    const/high16 v11, 0x42200000    # 40.0f

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 615
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v19, v10

    move-object/from16 v10, v19

    move-object/from16 v11, v19

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v8, v10

    .line 616
    move-object v10, v8

    move-object v11, v0

    const/16 v12, 0x14

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    move-object v12, v0

    const/16 v13, 0x14

    invoke-direct {v12, v13}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 617
    move-object v10, v8

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 619
    move-object v10, v3

    move v11, v2

    move v12, v4

    invoke-static {v10, v11, v12}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 620
    move-object v10, v7

    const-string v11, "#AA2F3D4C"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 621
    move-object v10, v7

    move-object v11, v0

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    const/4 v12, -0x1

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 623
    move-object v10, v8

    const-string v11, "#2F3D4C"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 624
    move-object v10, v8

    move-object v11, v0

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    const/4 v12, -0x1

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 626
    move-object v10, v6

    move-object v11, v8

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 627
    move-object v10, v6

    move-object v11, v7

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 639
    :goto_0
    move-object v10, v6

    move-object v11, v3

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 640
    move-object v10, v6

    move-object v11, v0

    iget v11, v11, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setTextColor(I)V

    .line 641
    move-object v10, v6

    move-object v11, v0

    const/4 v12, 0x4

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    move-object v12, v0

    const/4 v13, 0x4

    invoke-direct {v12, v13}, Lcom/android/support/Menu;->dp(I)I

    move-result v12

    move-object v13, v0

    const/4 v14, 0x4

    invoke-direct {v13, v14}, Lcom/android/support/Menu;->dp(I)I

    move-result v13

    move-object v14, v0

    const/4 v15, 0x4

    invoke-direct {v14, v15}, Lcom/android/support/Menu;->dp(I)I

    move-result v14

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 642
    move-object v10, v6

    new-instance v11, Landroid/widget/ActionMenuView$LayoutParams;

    move-object/from16 v19, v11

    move-object/from16 v11, v19

    move-object/from16 v12, v19

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/ActionMenuView$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    move-object v10, v6

    move-object v11, v3

    move v12, v2

    move v13, v4

    invoke-static {v11, v12, v13}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setChecked(Z)V

    .line 644
    move-object v10, v6

    new-instance v11, Lcom/android/support/Menu$100000009;

    move-object/from16 v19, v11

    move-object/from16 v11, v19

    move-object/from16 v12, v19

    move-object v13, v0

    move-object v14, v3

    move v15, v2

    move-object/from16 v16, v7

    move-object/from16 v17, v8

    move-object/from16 v18, v6

    invoke-direct/range {v12 .. v18}, Lcom/android/support/Menu$100000009;-><init>(Lcom/android/support/Menu;Ljava/lang/String;ILandroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;Landroid/widget/Switch;)V

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 681
    move-object v10, v1

    move-object v11, v6

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 630
    :cond_0
    move-object v10, v7

    const-string v11, "#AA000000"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 631
    move-object v10, v7

    move-object v11, v0

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    const/4 v12, -0x1

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 633
    move-object v10, v8

    const-string v11, "#000000"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 634
    move-object v10, v8

    move-object v11, v0

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Lcom/android/support/Menu;->dp(I)I

    move-result v11

    const/4 v12, -0x1

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 636
    move-object v10, v6

    move-object v11, v8

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 637
    move-object v10, v6

    move-object v11, v7

    invoke-virtual {v10, v11}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_0
.end method

.method private TabLayout(ILandroid/view/View;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1369
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v4, v1

    packed-switch v4, :pswitch_data_0

    .line 1414
    :goto_0
    return-void

    .line 1371
    :pswitch_0
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 1372
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->mods:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1373
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1374
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1375
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1376
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1377
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1378
    goto :goto_0

    .line 1380
    :pswitch_1
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 1381
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->mods2:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1382
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1383
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1384
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1385
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1386
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1387
    goto :goto_0

    .line 1389
    :pswitch_2
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 1390
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->mods3:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1391
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1392
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1393
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1394
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1395
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1396
    goto/16 :goto_0

    .line 1398
    :pswitch_3
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 1399
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->mods4:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1400
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1401
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1402
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1403
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1404
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1405
    goto/16 :goto_0

    .line 1407
    :pswitch_4
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 1408
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->mSettings:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1409
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t5:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->tabuncheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1410
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t1:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1411
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t2:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1412
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t3:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1413
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->t4:Landroid/widget/TextView;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->Tabcheck:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1414
    goto/16 :goto_0

    .line 1369
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method private TextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1327
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    new-instance v6, Landroid/widget/TextView;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    iget-object v8, v8, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v6

    .line 1328
    move-object v6, v4

    move-object v7, v2

    invoke-static {v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1329
    move-object v6, v4

    move-object v7, v0

    iget v7, v7, Lcom/android/support/Menu;->TEXT_COLOR_2:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1330
    move-object v6, v4

    const/16 v7, 0xa

    const/4 v8, 0x5

    const/16 v9, 0xa

    const/4 v10, 0x5

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1331
    move-object v6, v1

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private WebTextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1335
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    new-instance v6, Landroid/webkit/WebView;

    move-object v11, v6

    move-object v6, v11

    move-object v7, v11

    move-object v8, v0

    iget-object v8, v8, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    move-object v4, v6

    .line 1336
    move-object v6, v4

    move-object v7, v2

    const-string v8, "text/html"

    const-string v9, "utf-8"

    invoke-virtual {v6, v7, v8, v9}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1337
    move-object v6, v4

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 1338
    move-object v6, v4

    const/4 v7, 0x0

    const/4 v8, 0x5

    const/4 v9, 0x0

    const/4 v10, 0x5

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/webkit/WebView;->setPadding(IIII)V

    .line 1339
    move-object v6, v4

    invoke-virtual {v6}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    .line 1340
    move-object v6, v1

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1000018(Lcom/android/support/Menu;[Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, v0

    move-object v6, v1

    move-object v7, v2

    invoke-direct {v5, v6, v7}, Lcom/android/support/Menu;->featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$1000026(Lcom/android/support/Menu;Landroid/widget/LinearLayout;ILjava/lang/String;)V
    .locals 10

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v6, v0

    move-object v7, v1

    move v8, v2

    move-object v9, v3

    invoke-direct {v6, v7, v8, v9}, Lcom/android/support/Menu;->Button(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000052(Lcom/android/support/Menu;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, v0

    move-object v6, v1

    move-object v7, v2

    invoke-direct {v5, v6, v7}, Lcom/android/support/Menu;->Category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000057(Lcom/android/support/Menu;ILandroid/view/View;)V
    .locals 8

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v5, v0

    move v6, v1

    move-object v7, v2

    invoke-direct {v5, v6, v7}, Lcom/android/support/Menu;->TabLayout(ILandroid/view/View;)V

    return-void
.end method

.method static synthetic access$1000058(Lcom/android/support/Menu;)Z
    .locals 4

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Lcom/android/support/Menu;->isViewCollapsed()Z

    move-result v3

    move v0, v3

    return v0
.end method

.method static synthetic access$1000059(Lcom/android/support/Menu;I)I
    .locals 6

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    invoke-direct {v4, v5}, Lcom/android/support/Menu;->convertDipToPixels(I)I

    move-result v4

    move v0, v4

    return v0
.end method

.method static synthetic access$1000060(Lcom/android/support/Menu;I)I
    .locals 6

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    invoke-direct {v4, v5}, Lcom/android/support/Menu;->dp(I)I

    move-result v4

    move v0, v4

    return v0
.end method

.method private convertDipToPixels(I)I
    .locals 5

    .prologue
    .line 1424
    move-object v0, p0

    move v1, p1

    move v3, v1

    int-to-float v3, v3

    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    move v0, v3

    return v0
.end method

.method private dp(I)I
    .locals 6

    .prologue
    .line 1428
    move-object v0, p0

    move v1, p1

    const/4 v3, 0x1

    move v4, v1

    int-to-float v4, v4

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    invoke-static {v3, v4, v5}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    move v0, v3

    return v0
.end method

.method private featureList([Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Landroid/widget/LinearLayout;",
            ")V"
        }
    .end annotation

    .prologue
    .line 523
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v14, 0x0

    move v5, v14

    .line 524
    move-object v14, v2

    move-object v6, v14

    .line 526
    const/4 v14, 0x0

    move v7, v14

    :goto_0
    move v14, v7

    move-object v15, v1

    array-length v15, v15

    if-lt v14, v15, :cond_0

    return-void

    .line 527
    :cond_0
    const/4 v14, 0x0

    move v8, v14

    .line 529
    move-object v14, v1

    move v15, v7

    aget-object v14, v14, v15

    move-object v9, v14

    .line 530
    move-object v14, v9

    const-string v15, "_True"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 531
    const/4 v14, 0x1

    move v8, v14

    .line 532
    move-object v14, v9

    const-string v15, "_True"

    const-string v16, ""

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 535
    :cond_1
    move-object v14, v6

    move-object v2, v14

    .line 536
    move-object v14, v9

    const-string v15, "CollapseAdd_"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_2

    .line 538
    move-object v14, v0

    iget-object v14, v14, Lcom/android/support/Menu;->mCollapse:Landroid/widget/LinearLayout;

    move-object v2, v14

    .line 539
    move-object v14, v9

    const-string v15, "CollapseAdd_"

    const-string v16, ""

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 541
    :cond_2
    move-object v14, v9

    const-string v15, "_"

    invoke-virtual {v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    move-object v10, v14

    .line 544
    move-object v14, v10

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-static {v14}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_3

    move-object v14, v10

    const/4 v15, 0x0

    aget-object v14, v14, v15

    const-string v15, "-[0-9]*"

    invoke-virtual {v14, v15}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 545
    :cond_3
    move-object v14, v10

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    move v4, v14

    .line 546
    move-object v14, v9

    new-instance v15, Ljava/lang/StringBuffer;

    move-object/from16 v21, v15

    move-object/from16 v15, v21

    move-object/from16 v16, v21

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuffer;-><init>()V

    move-object/from16 v16, v10

    const/16 v17, 0x0

    aget-object v16, v16, v17

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    const-string v16, "_"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v16, ""

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    .line 547
    add-int/lit8 v5, v5, 0x1

    .line 552
    :goto_1
    move-object v14, v9

    const-string v15, "_"

    invoke-virtual {v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    move-object v11, v14

    .line 553
    move-object v14, v11

    const/4 v15, 0x0

    aget-object v14, v14, v15

    move-object v12, v14

    move-object v14, v12

    const-string v15, "Toggle"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_6

    .line 555
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move/from16 v18, v8

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->Switch(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V

    .line 526
    :cond_4
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 550
    :cond_5
    move v14, v7

    move v15, v5

    sub-int/2addr v14, v15

    move v4, v14

    goto :goto_1

    .line 556
    :cond_6
    move-object v14, v12

    const-string v15, "SeekBar"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_7

    .line 558
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x2

    aget-object v18, v18, v19

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v18

    move-object/from16 v19, v11

    const/16 v20, 0x3

    aget-object v19, v19, v20

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v19

    invoke-direct/range {v14 .. v19}, Lcom/android/support/Menu;->SeekBar(Landroid/widget/LinearLayout;ILjava/lang/String;II)V

    .line 559
    goto :goto_2

    :cond_7
    move-object v14, v12

    const-string v15, "Button"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_8

    .line 561
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    invoke-direct/range {v14 .. v17}, Lcom/android/support/Menu;->Button(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    .line 562
    goto :goto_2

    :cond_8
    move-object v14, v12

    const-string v15, "ButtonOnOff"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_9

    .line 564
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move/from16 v18, v8

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->ButtonOnOff(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V

    .line 565
    goto :goto_2

    :cond_9
    move-object v14, v12

    const-string v15, "Spinner"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_a

    .line 567
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-direct/range {v14 .. v16}, Lcom/android/support/Menu;->TextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 568
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x2

    aget-object v18, v18, v19

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->Spinner(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    .line 569
    goto/16 :goto_2

    :cond_a
    move-object v14, v12

    const-string v15, "InputText"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_b

    .line 571
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    invoke-direct/range {v14 .. v17}, Lcom/android/support/Menu;->InputText(Landroid/widget/LinearLayout;ILjava/lang/String;)V

    .line 572
    goto/16 :goto_2

    :cond_b
    move-object v14, v12

    const-string v15, "InputValue"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_e

    .line 574
    move-object v14, v11

    array-length v14, v14

    const/4 v15, 0x3

    if-ne v14, v15, :cond_c

    .line 575
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x2

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x1

    aget-object v18, v18, v19

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v18

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->InputNum(Landroid/widget/LinearLayout;ILjava/lang/String;I)V

    .line 576
    :cond_c
    move-object v14, v11

    array-length v14, v14

    const/4 v15, 0x2

    if-ne v14, v15, :cond_d

    .line 577
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    const/16 v18, 0x0

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->InputNum(Landroid/widget/LinearLayout;ILjava/lang/String;I)V

    .line 578
    :cond_d
    goto/16 :goto_2

    :cond_e
    move-object v14, v12

    const-string v15, "CheckBox"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_f

    .line 580
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move/from16 v18, v8

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->CheckBox(Landroid/widget/LinearLayout;ILjava/lang/String;Z)V

    .line 581
    goto/16 :goto_2

    :cond_f
    move-object v14, v12

    const-string v15, "RadioButton"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_10

    .line 583
    move-object v14, v0

    move-object v15, v2

    move/from16 v16, v4

    move-object/from16 v17, v11

    const/16 v18, 0x1

    aget-object v17, v17, v18

    move-object/from16 v18, v11

    const/16 v19, 0x2

    aget-object v18, v18, v19

    invoke-direct/range {v14 .. v18}, Lcom/android/support/Menu;->RadioButton(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    .line 584
    goto/16 :goto_2

    :cond_10
    move-object v14, v12

    const-string v15, "Collapse"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_11

    .line 586
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    move/from16 v17, v8

    invoke-direct/range {v14 .. v17}, Lcom/android/support/Menu;->Collapse(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 587
    add-int/lit8 v5, v5, 0x1

    .line 588
    goto/16 :goto_2

    :cond_11
    move-object v14, v12

    const-string v15, "ButtonLink"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_12

    .line 590
    add-int/lit8 v5, v5, 0x1

    .line 591
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    move-object/from16 v17, v11

    const/16 v18, 0x2

    aget-object v17, v17, v18

    invoke-direct/range {v14 .. v17}, Lcom/android/support/Menu;->ButtonLink(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    goto/16 :goto_2

    :cond_12
    move-object v14, v12

    const-string v15, "Category"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_13

    .line 594
    add-int/lit8 v5, v5, 0x1

    .line 595
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-direct/range {v14 .. v16}, Lcom/android/support/Menu;->Category(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 596
    goto/16 :goto_2

    :cond_13
    move-object v14, v12

    const-string v15, "RichTextView"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_14

    .line 598
    add-int/lit8 v5, v5, 0x1

    .line 599
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-direct/range {v14 .. v16}, Lcom/android/support/Menu;->TextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 600
    goto/16 :goto_2

    :cond_14
    move-object v14, v12

    const-string v15, "RichWebView"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_4

    .line 602
    add-int/lit8 v5, v5, 0x1

    .line 603
    move-object v14, v0

    move-object v15, v2

    move-object/from16 v16, v11

    const/16 v17, 0x1

    aget-object v16, v16, v17

    invoke-direct/range {v14 .. v16}, Lcom/android/support/Menu;->WebTextView(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 604
    goto/16 :goto_2
.end method

.method private isViewCollapsed()Z
    .locals 4

    .prologue
    .line 1419
    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_0

    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->mCollapsed:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v2

    const/4 v3, 0x0

    if-eq v2, v3, :cond_0

    const/4 v2, 0x0

    :goto_0
    move v0, v2

    return v0

    :cond_0
    const/4 v2, 0x1

    goto :goto_0
.end method

.method private onTouchListener()Landroid/view/View$OnTouchListener;
    .locals 6

    .prologue
    .line 470
    move-object v0, p0

    new-instance v2, Lcom/android/support/Menu$100000008;

    move-object v5, v2

    move-object v2, v5

    move-object v3, v5

    move-object v4, v0

    invoke-direct {v3, v4}, Lcom/android/support/Menu$100000008;-><init>(Lcom/android/support/Menu;)V

    move-object v0, v2

    return-object v0
.end method


# virtual methods
.method native GetFeatureList()[Ljava/lang/String;
.end method

.method native GetFeatureList2()[Ljava/lang/String;
.end method

.method native GetFeatureList3()[Ljava/lang/String;
.end method

.method native GetFeatureList4()[Ljava/lang/String;
.end method

.method native Info()Ljava/lang/String;
.end method

.method native Init(Landroid/content/Context;Landroid/widget/TextView;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation
.end method

.method native IsGameLibLoaded()Z
.end method

.method public SetWindowManagerActivity()V
    .locals 13
    .annotation runtime Landroid/annotation/SuppressLint;
        value = "WrongConstant"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 449
    move-object v0, p0

    move-object v2, v0

    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    move-object v12, v3

    move-object v3, v12

    move-object v4, v12

    const/4 v5, -0x2

    const/4 v6, -0x2

    move-object v7, v0

    iget v7, v7, Lcom/android/support/Menu;->POS_X:I

    move-object v8, v0

    iget v8, v8, Lcom/android/support/Menu;->POS_Y:I

    const/4 v9, 0x2

    const v10, 0x2800108

    const/4 v11, -0x2

    invoke-direct/range {v4 .. v11}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIIIII)V

    iput-object v3, v2, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    .line 461
    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x33

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 462
    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    move-object v3, v0

    iget v3, v3, Lcom/android/support/Menu;->POS_X:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 463
    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    move-object v3, v0

    iget v3, v3, Lcom/android/support/Menu;->POS_Y:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 465
    move-object v2, v0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    iput-object v3, v2, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    .line 466
    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v2, v3, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public SetWindowManagerWindowService()V
    .locals 14
    .annotation runtime Landroid/annotation/SuppressLint;
        value = "WrongConstant"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 434
    move-object v0, p0

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_0

    const/16 v4, 0x7f6

    :goto_0
    move v2, v4

    .line 435
    move-object v4, v0

    new-instance v5, Landroid/view/WindowManager$LayoutParams;

    move-object v13, v5

    move-object v5, v13

    move-object v6, v13

    const/4 v7, -0x2

    const/4 v8, -0x2

    move v9, v2

    const/16 v10, 0x8

    const/4 v11, -0x3

    invoke-direct/range {v6 .. v11}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v5, v4, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    .line 437
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x33

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 438
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    move-object v5, v0

    iget v5, v5, Lcom/android/support/Menu;->POS_X:I

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 439
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    move-object v5, v0

    iget v5, v5, Lcom/android/support/Menu;->POS_Y:I

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 441
    move-object v4, v0

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->getContext:Landroid/content/Context;

    const-string v6, "window"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    iput-object v5, v4, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    .line 442
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Menu;->vmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v4, v5, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    move-object v4, v0

    const/4 v5, 0x1

    iput-boolean v5, v4, Lcom/android/support/Menu;->overlayRequired:Z

    return-void

    .line 434
    :cond_0
    const/16 v4, 0x7d2

    goto :goto_0
.end method

.method native SettingsList()[Ljava/lang/String;
.end method

.method public ShowMenu()V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 406
    move-object v0, p0

    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu;->mRootContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 408
    new-instance v4, Landroid/os/Handler;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    move-object v2, v4

    .line 409
    move-object v4, v2

    new-instance v5, Lcom/android/support/Menu$100000007;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move-object v8, v2

    invoke-direct {v6, v7, v8}, Lcom/android/support/Menu$100000007;-><init>(Lcom/android/support/Menu;Landroid/os/Handler;)V

    const/16 v6, 0x1f4

    int-to-long v6, v6

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v4

    return-void
.end method

.method public onDestroy()V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1438
    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_0

    .line 1439
    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Menu;->mWindowManager:Landroid/view/WindowManager;

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    invoke-interface {v2, v3}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public setVisibility(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .prologue
    .line 1432
    move-object v0, p0

    move v1, p1

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_0

    .line 1433
    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu;->rootFrame:Landroid/widget/FrameLayout;

    move v4, v1

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method
