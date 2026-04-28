.class public Lcom/moba/unityplugin/ui/PromptDialog;
.super Landroid/app/Dialog;
.source "PromptDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;
    }
.end annotation


# static fields
.field private static final BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

.field private static final DEFAULT_RADIUS:I = 0x6

.field public static final DIALOG_TYPE_DEFAULT:I = 0x0

.field public static final DIALOG_TYPE_HELP:I = 0x1

.field public static final DIALOG_TYPE_INFO:I = 0x0

.field public static final DIALOG_TYPE_SUCCESS:I = 0x3

.field public static final DIALOG_TYPE_WARNING:I = 0x4

.field public static final DIALOG_TYPE_WRONG:I = 0x2


# instance fields
.field private mAnimIn:Landroid/view/animation/AnimationSet;

.field private mAnimOut:Landroid/view/animation/AnimationSet;

.field private mBtnText:Ljava/lang/CharSequence;

.field private mContent:Ljava/lang/CharSequence;

.field private mContentTv:Landroid/widget/TextView;

.field private mDialogType:I

.field private mDialogView:Landroid/view/View;

.field private mIsShowAnim:Z

.field private mOnPositiveListener:Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;

.field private mPositiveBtn:Landroid/widget/TextView;

.field private mTitle:Ljava/lang/CharSequence;

.field private mTitleTv:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDialogView(Lcom/moba/unityplugin/ui/PromptDialog;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnPositiveListener(Lcom/moba/unityplugin/ui/PromptDialog;)Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;
    .locals 0

    iget-object p0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mOnPositiveListener:Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcallDismiss(Lcom/moba/unityplugin/ui/PromptDialog;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->callDismiss()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lcom/moba/unityplugin/ui/PromptDialog;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/moba/unityplugin/ui/PromptDialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    sget p2, Lcom/moba/unityplugin/R$style;->color_dialog:I

    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->init()V

    return-void
.end method

.method private callDismiss()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private createColorStateList(II)Landroid/content/res/ColorStateList;
    .locals 1

    const/high16 v0, -0x1000000

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->createColorStateList(IIII)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method private createColorStateList(IIII)Landroid/content/res/ColorStateList;
    .locals 6

    const/4 v0, 0x6

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput p2, v1, v2

    const/4 p2, 0x1

    aput p3, v1, p2

    const/4 v3, 0x2

    aput p1, v1, v3

    const/4 v4, 0x3

    aput p3, v1, v4

    const/4 p3, 0x4

    aput p4, v1, p3

    const/4 p4, 0x5

    aput p1, v1, p4

    new-array p1, v0, [[I

    new-array v0, v3, [I

    fill-array-data v0, :array_0

    aput-object v0, p1, v2

    new-array v0, v3, [I

    fill-array-data v0, :array_1

    aput-object v0, p1, p2

    new-array v0, p2, [I

    const v5, 0x101009e

    aput v5, v0, v2

    aput-object v0, p1, v3

    new-array v0, p2, [I

    const v3, 0x101009c

    aput v3, v0, v2

    aput-object v0, p1, v4

    new-array p2, p2, [I

    const v0, 0x101009d

    aput v0, p2, v2

    aput-object p2, p1, p3

    new-array p2, v2, [I

    aput-object p2, p1, p4

    new-instance p2, Landroid/content/res/ColorStateList;

    invoke-direct {p2, p1, v1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p2

    :array_0
    .array-data 4
        0x10100a7
        0x101009e
    .end array-data

    :array_1
    .array-data 4
        0x101009e
        0x101009c
    .end array-data
.end method

.method private createTriangel(II)Landroid/graphics/Bitmap;
    .locals 2

    if-lez p1, :cond_1

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->getColorResId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->getBitmap(III)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private dismissWithAnimation(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogView:Landroid/view/View;

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimOut:Landroid/view/animation/AnimationSet;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    :goto_0
    return-void
.end method

.method private getBitmap(III)Landroid/graphics/Bitmap;
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/ui/PromptDialog;->BITMAP_CONFIG:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p3, v3, v3}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float p1, p1

    invoke-virtual {p3, p1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    int-to-float p2, p2

    invoke-virtual {p3, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p3, v3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    invoke-virtual {v1, p3, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method private getColorResId(I)I
    .locals 1

    if-nez p1, :cond_0

    sget p1, Lcom/moba/unityplugin/R$color;->color_type_info:I

    return p1

    :cond_0
    if-nez p1, :cond_1

    sget p1, Lcom/moba/unityplugin/R$color;->color_type_info:I

    return p1

    :cond_1
    const/4 v0, 0x1

    if-ne v0, p1, :cond_2

    sget p1, Lcom/moba/unityplugin/R$color;->color_type_help:I

    return p1

    :cond_2
    const/4 v0, 0x2

    if-ne v0, p1, :cond_3

    sget p1, Lcom/moba/unityplugin/R$color;->color_type_wrong:I

    return p1

    :cond_3
    const/4 v0, 0x3

    if-ne v0, p1, :cond_4

    sget p1, Lcom/moba/unityplugin/R$color;->color_type_success:I

    return p1

    :cond_4
    const/4 v0, 0x4

    if-ne v0, p1, :cond_5

    sget p1, Lcom/moba/unityplugin/R$color;->color_type_wrong:I

    return p1

    :cond_5
    sget p1, Lcom/moba/unityplugin/R$color;->color_type_info:I

    return p1
.end method

.method private getLogoResId(I)I
    .locals 1

    if-nez p1, :cond_0

    sget p1, Lcom/moba/unityplugin/R$mipmap;->ic_info:I

    return p1

    :cond_0
    if-nez p1, :cond_1

    sget p1, Lcom/moba/unityplugin/R$mipmap;->ic_info:I

    return p1

    :cond_1
    const/4 v0, 0x1

    if-ne v0, p1, :cond_2

    sget p1, Lcom/moba/unityplugin/R$mipmap;->ic_help:I

    return p1

    :cond_2
    const/4 v0, 0x2

    if-ne v0, p1, :cond_3

    sget p1, Lcom/moba/unityplugin/R$mipmap;->ic_wrong:I

    return p1

    :cond_3
    const/4 v0, 0x3

    if-ne v0, p1, :cond_4

    sget p1, Lcom/moba/unityplugin/R$mipmap;->ic_success:I

    return p1

    :cond_4
    const/4 v0, 0x4

    if-ne v0, p1, :cond_5

    sget p1, Lcom/moba/unityplugin/R$mipmap;->icon_warning:I

    return p1

    :cond_5
    sget p1, Lcom/moba/unityplugin/R$mipmap;->ic_info:I

    return p1
.end method

.method private getSelBtn(I)I
    .locals 1

    if-nez p1, :cond_0

    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn:I

    return p1

    :cond_0
    if-nez p1, :cond_1

    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn_info:I

    return p1

    :cond_1
    const/4 v0, 0x1

    if-ne v0, p1, :cond_2

    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn_help:I

    return p1

    :cond_2
    const/4 v0, 0x2

    if-ne v0, p1, :cond_3

    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn_wrong:I

    return p1

    :cond_3
    const/4 v0, 0x3

    if-ne v0, p1, :cond_4

    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn_success:I

    return p1

    :cond_4
    const/4 v0, 0x4

    if-ne v0, p1, :cond_5

    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn_warning:I

    return p1

    :cond_5
    sget p1, Lcom/moba/unityplugin/R$drawable;->sel_btn:I

    return p1
.end method

.method private init()V
    .locals 1

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/ui/ColorDialogAnimationLoader;->getInAnimation(Landroid/content/Context;)Landroid/view/animation/AnimationSet;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimIn:Landroid/view/animation/AnimationSet;

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/ui/ColorDialogAnimationLoader;->getOutAnimation(Landroid/content/Context;)Landroid/view/animation/AnimationSet;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimOut:Landroid/view/animation/AnimationSet;

    return-void
.end method

.method private initAnimListener()V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimOut:Landroid/view/animation/AnimationSet;

    new-instance v1, Lcom/moba/unityplugin/ui/PromptDialog$1;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ui/PromptDialog$1;-><init>(Lcom/moba/unityplugin/ui/PromptDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method private initListener()V
    .locals 2

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mPositiveBtn:Landroid/widget/TextView;

    new-instance v1, Lcom/moba/unityplugin/ui/PromptDialog$2;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/ui/PromptDialog$2;-><init>(Lcom/moba/unityplugin/ui/PromptDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->initAnimListener()V

    return-void
.end method

.method private initView()V
    .locals 9

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/moba/unityplugin/R$layout;->layout_promptdialog:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->setContentView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->resizeDialog()V

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const v3, 0x1020002

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogView:Landroid/view/View;

    sget v1, Lcom/moba/unityplugin/R$id;->tvTitle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mTitleTv:Landroid/widget/TextView;

    sget v1, Lcom/moba/unityplugin/R$id;->tvContent:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mContentTv:Landroid/widget/TextView;

    sget v1, Lcom/moba/unityplugin/R$id;->btnPositive:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mPositiveBtn:Landroid/widget/TextView;

    sget v1, Lcom/moba/unityplugin/R$id;->llBtnGroup:I

    invoke-virtual {p0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v3, Lcom/moba/unityplugin/R$id;->logoIv:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iget v4, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    invoke-direct {p0, v4}, Lcom/moba/unityplugin/ui/PromptDialog;->getLogoResId(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    sget v3, Lcom/moba/unityplugin/R$id;->topLayout:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v5, v6}, Lcom/moba/unityplugin/ui/DisplayUtil;->dp2px(Landroid/content/Context;F)I

    move-result v5

    const/4 v7, -0x1

    invoke-direct {v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/moba/unityplugin/ui/DisplayUtil;->getScreenSize(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->x:I

    int-to-double v4, v4

    const-wide v7, 0x3fe6666666666666L    # 0.7

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v7

    double-to-int v4, v4

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v6}, Lcom/moba/unityplugin/ui/DisplayUtil;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {p0, v4, v5}, Lcom/moba/unityplugin/ui/PromptDialog;->createTriangel(II)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mPositiveBtn:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->setBtnBackground(Landroid/widget/TextView;)V

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->setBottomCorners(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lcom/moba/unityplugin/ui/DisplayUtil;->dp2px(Landroid/content/Context;F)I

    move-result v0

    const/16 v1, 0x8

    new-array v1, v1, [F

    int-to-float v0, v0

    const/4 v3, 0x0

    aput v0, v1, v3

    const/4 v3, 0x1

    aput v0, v1, v3

    const/4 v3, 0x2

    aput v0, v1, v3

    const/4 v3, 0x3

    aput v0, v1, v3

    const/4 v0, 0x4

    const/4 v3, 0x0

    aput v3, v1, v0

    const/4 v0, 0x5

    aput v3, v1, v0

    const/4 v0, 0x6

    aput v3, v1, v0

    const/4 v0, 0x7

    aput v3, v1, v0

    new-instance v0, Landroid/graphics/drawable/shapes/RoundRectShape;

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    new-instance v1, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    invoke-direct {p0, v3}, Lcom/moba/unityplugin/ui/PromptDialog;->getColorResId(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    sget v0, Lcom/moba/unityplugin/R$id;->llTop:I

    invoke-virtual {p0, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mTitleTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mTitle:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mContentTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mContent:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mPositiveBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mBtnText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private resizeDialog()V
    .locals 5

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/moba/unityplugin/ui/DisplayUtil;->getScreenSize(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-double v1, v1

    const-wide v3, 0x3fe3333333333333L    # 0.6

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private setBottomCorners(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lcom/moba/unityplugin/ui/DisplayUtil;->dp2px(Landroid/content/Context;F)I

    move-result v0

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v2, 0x1

    aput v3, v1, v2

    const/4 v2, 0x2

    aput v3, v1, v2

    const/4 v2, 0x3

    aput v3, v1, v2

    int-to-float v0, v0

    const/4 v2, 0x4

    aput v0, v1, v2

    const/4 v2, 0x5

    aput v0, v1, v2

    const/4 v2, 0x6

    aput v0, v1, v2

    const/4 v2, 0x7

    aput v0, v1, v2

    new-instance v0, Landroid/graphics/drawable/shapes/RoundRectShape;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    new-instance v1, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private setBtnBackground(Landroid/widget/TextView;)V
    .locals 3

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->getColorResId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/moba/unityplugin/R$color;->color_dialog_gray:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/ui/PromptDialog;->getSelBtn(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private startWithAnimation(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogView:Landroid/view/View;

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimIn:Landroid/view/animation/AnimationSet;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 0

    return-void
.end method

.method public dismiss()V
    .locals 1

    iget-boolean v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mIsShowAnim:Z

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->dismissWithAnimation(Z)V

    return-void
.end method

.method public getContentTextView()Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mContentTv:Landroid/widget/TextView;

    return-object v0
.end method

.method public getDialogType()I
    .locals 1

    iget v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    return v0
.end method

.method public getTitleTextView()Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mTitleTv:Landroid/widget/TextView;

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->initView()V

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->initListener()V

    return-void
.end method

.method protected onStart()V
    .locals 1

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    iget-boolean v0, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mIsShowAnim:Z

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/ui/PromptDialog;->startWithAnimation(Z)V

    return-void
.end method

.method public setAnimationEnable(Z)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-boolean p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mIsShowAnim:Z

    return-object p0
.end method

.method public setAnimationIn(Landroid/view/animation/AnimationSet;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimIn:Landroid/view/animation/AnimationSet;

    return-object p0
.end method

.method public setAnimationOut(Landroid/view/animation/AnimationSet;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mAnimOut:Landroid/view/animation/AnimationSet;

    invoke-direct {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->initAnimListener()V

    return-object p0
.end method

.method public setContentText(I)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 1

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ui/PromptDialog;->setContentText(Ljava/lang/CharSequence;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object p1

    return-object p1
.end method

.method public setContentText(Ljava/lang/CharSequence;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mContent:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setDialogType(I)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mDialogType:I

    return-object p0
.end method

.method public setPositiveListener(ILcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 1

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/moba/unityplugin/ui/PromptDialog;->setPositiveListener(Ljava/lang/CharSequence;Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object p1

    return-object p1
.end method

.method public setPositiveListener(Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mOnPositiveListener:Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;

    return-object p0
.end method

.method public setPositiveListener(Ljava/lang/CharSequence;Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mBtnText:Ljava/lang/CharSequence;

    invoke-virtual {p0, p2}, Lcom/moba/unityplugin/ui/PromptDialog;->setPositiveListener(Lcom/moba/unityplugin/ui/PromptDialog$OnPositiveListener;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object p1

    return-object p1
.end method

.method public setTitleText(I)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 1

    invoke-virtual {p0}, Lcom/moba/unityplugin/ui/PromptDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/ui/PromptDialog;->setTitleText(Ljava/lang/CharSequence;)Lcom/moba/unityplugin/ui/PromptDialog;

    move-result-object p1

    return-object p1
.end method

.method public setTitleText(Ljava/lang/CharSequence;)Lcom/moba/unityplugin/ui/PromptDialog;
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ui/PromptDialog;->mTitle:Ljava/lang/CharSequence;

    return-object p0
.end method
