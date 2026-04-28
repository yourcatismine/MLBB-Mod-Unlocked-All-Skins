.class Lcom/android/support/Menu$100000009;
.super Ljava/lang/Object;
.source "Menu.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/support/Menu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000009"
.end annotation


# instance fields
.field private final this$0:Lcom/android/support/Menu;

.field private final val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

.field private final val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

.field private final val$featName:Ljava/lang/String;

.field private final val$featNum:I

.field private final val$switchR:Landroid/widget/Switch;


# direct methods
.method constructor <init>(Lcom/android/support/Menu;Ljava/lang/String;ILandroid/graphics/drawable/GradientDrawable;Landroid/graphics/drawable/GradientDrawable;Landroid/widget/Switch;)V
    .locals 10

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object v8, v0

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    move-object v8, v0

    move-object v9, v1

    iput-object v9, v8, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    move-object v8, v0

    move-object v9, v2

    iput-object v9, v8, Lcom/android/support/Menu$100000009;->val$featName:Ljava/lang/String;

    move-object v8, v0

    move v9, v3

    iput v9, v8, Lcom/android/support/Menu$100000009;->val$featNum:I

    move-object v8, v0

    move-object v9, v4

    iput-object v9, v8, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    move-object v8, v0

    move-object v9, v5

    iput-object v9, v8, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    move-object v8, v0

    move-object v9, v6

    iput-object v9, v8, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    return-void
.end method

.method static access$0(Lcom/android/support/Menu$100000009;)Lcom/android/support/Menu;
    .locals 4

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/CompoundButton;",
            "Z)V"
        }
    .end annotation

    .prologue
    .line 646
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$featName:Ljava/lang/String;

    move-object v5, v0

    iget v5, v5, Lcom/android/support/Menu$100000009;->val$featNum:I

    move v6, v2

    invoke-static {v4, v5, v6}, Lcom/android/support/Preferences;->changeFeatureBool(Ljava/lang/String;IZ)V

    .line 647
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$featName:Ljava/lang/String;

    move-object v5, v0

    iget v5, v5, Lcom/android/support/Menu$100000009;->val$featNum:I

    move v6, v2

    invoke-static {v4, v5, v6}, Lcom/android/support/Preferences;->loadPrefBool(Ljava/lang/String;IZ)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 648
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    const-string v5, "#AA2F3D4C"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 649
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 651
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    const-string v5, "#2F3D4C"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 652
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 654
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 655
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 667
    :goto_0
    move-object v4, v0

    iget v4, v4, Lcom/android/support/Menu$100000009;->val$featNum:I

    packed-switch v4, :pswitch_data_0

    .line 676
    :goto_1
    :pswitch_0
    return-void

    .line 658
    :cond_0
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    const-string v5, "#AA000000"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 659
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 661
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    const-string v5, "#000000"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 662
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/android/support/Menu;->access$1000060(Lcom/android/support/Menu;I)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 664
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->val$GD_THUMB:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 665
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->val$GD_TRACK:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 669
    :pswitch_1
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/Switch;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/support/Preferences;->with(Landroid/content/Context;)Lcom/android/support/Preferences;

    move-result-object v4

    const/4 v5, -0x1

    move v6, v2

    invoke-virtual {v4, v5, v6}, Lcom/android/support/Preferences;->writeBoolean(IZ)V

    .line 670
    move v4, v2

    if-nez v4, :cond_1

    .line 671
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->val$switchR:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/Switch;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/support/Preferences;->with(Landroid/content/Context;)Lcom/android/support/Preferences;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/support/Preferences;->clear()V

    .line 672
    :goto_2
    goto :goto_1

    .line 670
    :cond_1
    goto :goto_2

    .line 674
    :pswitch_2
    move v4, v2

    sput-boolean v4, Lcom/android/support/Preferences;->isExpanded:Z

    .line 675
    move-object v4, v0

    iget-object v4, v4, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    iget-object v4, v4, Lcom/android/support/Menu;->scrollView:Landroid/widget/ScrollView;

    move v5, v2

    if-eqz v5, :cond_2

    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    iget-object v5, v5, Lcom/android/support/Menu;->scrlLLExpanded:Landroid/widget/LinearLayout$LayoutParams;

    :goto_3
    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 676
    goto :goto_1

    .line 675
    :cond_2
    move-object v5, v0

    iget-object v5, v5, Lcom/android/support/Menu$100000009;->this$0:Lcom/android/support/Menu;

    iget-object v5, v5, Lcom/android/support/Menu;->scrlLL:Landroid/widget/LinearLayout$LayoutParams;

    goto :goto_3

    .line 667
    nop

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
