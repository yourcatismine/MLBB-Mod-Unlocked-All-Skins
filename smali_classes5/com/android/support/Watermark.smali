.class public Lcom/android/support/Watermark;
.super Ljava/lang/Object;
.source "Watermark.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/support/Watermark$100000000;
    }
.end annotation


# instance fields
.field handler:Landroid/os/Handler;

.field menulayout:Landroid/widget/LinearLayout;

.field parentBox:Landroid/widget/FrameLayout;

.field timeText:Landroid/widget/TextView;

.field updateShaderRunnable:Ljava/lang/Runnable;

.field watermarkText:Landroid/widget/TextView;

.field wmManager:Landroid/view/WindowManager;

.field wmParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dpi(F)I
    .locals 7

    .prologue
    .line 106
    move-object v0, p0

    move v1, p1

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    move v3, v5

    .line 107
    move v5, v1

    move v6, v3

    mul-float/2addr v5, v6

    const v6, 0x3dcccccd    # 0.1f

    add-float/2addr v5, v6

    float-to-int v5, v5

    move v0, v5

    return v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .prologue
    .line 31
    move-object v0, p0

    move-object v1, p1

    move-object v5, v0

    new-instance v6, Landroid/widget/LinearLayout;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v1

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    .line 32
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 34
    move-object v5, v0

    new-instance v6, Landroid/widget/TextView;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v1

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    .line 35
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const v6, -0xff0100

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const-string v6, "sans-serif-medium"

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 37
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const/16 v6, 0x30

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 38
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const/high16 v6, 0x41100000    # 9.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 39
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 40
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const-string v6, "NAMELESS MODZ"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    move-object v5, v0

    new-instance v6, Landroid/widget/TextView;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v1

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    .line 44
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    const/high16 v6, -0x10000

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    const-string v6, "sans-serif-medium"

    const/4 v7, 0x1

    invoke-static {v6, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 46
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    const/16 v6, 0x30

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 47
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    const/high16 v6, 0x41100000    # 9.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 48
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 51
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Watermark;->watermarkText:Landroid/widget/TextView;

    const/4 v7, -0x1

    const/4 v8, -0x1

    invoke-virtual {v5, v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 52
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    const/4 v7, -0x1

    const/4 v8, -0x1

    invoke-virtual {v5, v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 55
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    move-object v3, v5

    .line 56
    move-object v5, v3

    const/16 v6, 0xa

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 57
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    move-object v5, v0

    new-instance v6, Landroid/widget/FrameLayout;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    move-object v8, v1

    invoke-direct {v7, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v5, Lcom/android/support/Watermark;->parentBox:Landroid/widget/FrameLayout;

    .line 61
    move-object v5, v0

    move-object v6, v1

    check-cast v6, Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v6

    iput-object v6, v5, Lcom/android/support/Watermark;->wmManager:Landroid/view/WindowManager;

    .line 62
    move-object v5, v0

    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    move-object v13, v6

    move-object v6, v13

    move-object v7, v13

    const/4 v8, -0x2

    const/4 v9, -0x2

    const/4 v10, 0x2

    const v11, 0x2000508

    const/4 v12, -0x2

    invoke-direct/range {v7 .. v12}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v6, v5, Lcom/android/support/Watermark;->wmParams:Landroid/view/WindowManager$LayoutParams;

    .line 72
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x53

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 73
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->wmManager:Landroid/view/WindowManager;

    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/Watermark;->parentBox:Landroid/widget/FrameLayout;

    move-object v7, v0

    iget-object v7, v7, Lcom/android/support/Watermark;->wmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v5, v6, v7}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setHeight(I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .prologue
    .line 100
    move-object v0, p0

    move v1, p1

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    move-object v3, v5

    .line 101
    move-object v5, v3

    move v6, v1

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 102
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setWidth(I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .prologue
    .line 94
    move-object v0, p0

    move v1, p1

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    move-object v3, v5

    .line 95
    move-object v5, v3

    move v6, v1

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 96
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->menulayout:Landroid/widget/LinearLayout;

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public updateShaderRunnable()V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 83
    move-object v0, p0

    move-object v2, v0

    new-instance v3, Lcom/android/support/Watermark$100000000;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/android/support/Watermark$100000000;-><init>(Lcom/android/support/Watermark;)V

    iput-object v3, v2, Lcom/android/support/Watermark;->updateShaderRunnable:Ljava/lang/Runnable;

    .line 90
    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/Watermark;->handler:Landroid/os/Handler;

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Watermark;->updateShaderRunnable:Ljava/lang/Runnable;

    const/16 v4, 0x3e8

    int-to-long v4, v4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    return-void
.end method

.method public updateTime()V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 77
    move-object v0, p0

    new-instance v5, Ljava/text/SimpleDateFormat;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    const-string v7, "HH:mm:ss || EEEE"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v2, v5

    .line 78
    move-object v5, v2

    new-instance v6, Ljava/util/Date;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 79
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Watermark;->timeText:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuffer;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    const-string v7, ">Time: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    move-object v7, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
