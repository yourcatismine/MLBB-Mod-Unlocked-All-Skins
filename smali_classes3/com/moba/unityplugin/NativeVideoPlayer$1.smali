.class Lcom/moba/unityplugin/NativeVideoPlayer$1;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayer;->play(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

.field final synthetic val$skipText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayer;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    iput-object p2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->val$skipText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoPath(Lcom/moba/unityplugin/NativeVideoPlayer;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v3}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/FrameLayout;)V

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v1

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-static {}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$sfgetmFillScreen()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    new-instance v4, Lcom/moba/unityplugin/FillScreenVideoView;

    iget-object v5, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v5}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/moba/unityplugin/FillScreenVideoView;-><init>(Landroid/content/Context;)V

    invoke-static {v3, v4}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/VideoView;)V

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    new-instance v4, Landroid/widget/VideoView;

    iget-object v5, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v5}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    invoke-static {v3, v4}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/VideoView;)V

    :goto_0
    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v3}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/widget/VideoView;->setAlpha(F)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/VideoView;->setZOrderOnTop(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/VideoView;->setZOrderMediaOverlay(Z)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    new-instance v5, Lcom/moba/unityplugin/NativeVideoPlayer$1$1;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$1$1;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$1;)V

    invoke-virtual {v0, v5}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    new-instance v5, Lcom/moba/unityplugin/NativeVideoPlayer$1$2;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$1$2;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$1;)V

    invoke-virtual {v0, v5}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    new-instance v5, Landroid/view/View;

    iget-object v6, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v6}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v5}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmClickView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/view/View;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmClickView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/view/View;

    move-result-object v0

    new-instance v5, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$1;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v0

    const v5, 0x800005

    const/16 v6, 0x8

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v3}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/TextView;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->val$skipText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0xff

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayer$1$4;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$1$4;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_1

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    iget-object v7, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v7}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/Display;->getHeight()I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v3

    const/high16 v9, 0x43b40000    # 360.0f

    div-float/2addr v8, v9

    const/high16 v10, 0x42000000    # 32.0f

    mul-float v8, v8, v10

    iget-object v10, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    new-instance v11, Landroid/widget/ImageView;

    iget-object v12, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v12}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-static {v10, v11}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;Landroid/widget/ImageView;)V

    iget-object v10, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v10}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v10

    invoke-virtual {v10, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v6, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v6}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v6

    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v3

    div-float/2addr v0, v9

    const/high16 v3, 0x41700000    # 15.0f

    mul-float v0, v0, v3

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    float-to-int v6, v8

    invoke-direct {v3, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    float-to-int v0, v0

    invoke-virtual {v3, v2, v0, v0, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    sget v2, Lcom/moba/unityplugin/R$drawable;->nextclose:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    new-instance v2, Lcom/moba/unityplugin/NativeVideoPlayer$1$5;

    invoke-direct {v2, p0}, Lcom/moba/unityplugin/NativeVideoPlayer$1$5;-><init>(Lcom/moba/unityplugin/NativeVideoPlayer$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmClickView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v0

    if-ltz v0, :cond_2

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput v5, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v2, 0x3c

    const/16 v3, 0x1e

    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v3}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :goto_2
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmActivity(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/app/Activity;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v2}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoLayout(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0, v4}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmIsPlaying(Lcom/moba/unityplugin/NativeVideoPlayer;Z)V

    return-void
.end method
