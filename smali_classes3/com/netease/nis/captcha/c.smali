.class public Lcom/netease/nis/captcha/c;
.super Landroid/app/Dialog;
.source "CaptchaTipDialog.java"


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/ImageView;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/widget/RelativeLayout;

.field private f:Z

.field private g:I

.field private h:Ljava/lang/String;

.field private i:I

.field private final j:Z

.field private final k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ZZ)V
    .locals 1

    sget v0, Lcom/netease/nis/captcha/R$style;->yd_CaptchaDialogStyle:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/netease/nis/captcha/c;->f:Z

    iput-object p1, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/netease/nis/captcha/c;->j:Z

    iput-boolean p3, p0, Lcom/netease/nis/captcha/c;->k:Z

    return-void
.end method

.method static synthetic a(Lcom/netease/nis/captcha/c;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/c;->d:Landroid/widget/ImageView;

    return-object p0
.end method

.method private a()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->d:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->e:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->d:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/netease/nis/captcha/c;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    return-object p0
.end method

.method private b()V
    .locals 2

    iget-boolean v0, p0, Lcom/netease/nis/captcha/c;->j:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/netease/nis/captcha/R$layout;->yd_dialog_captcha_tip_bottom:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    goto :goto_0

    :cond_0
    sget v0, Lcom/netease/nis/captcha/R$layout;->yd_dialog_captcha_tip:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    :goto_0
    sget v0, Lcom/netease/nis/captcha/R$id;->tv_status:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/netease/nis/captcha/c;->b:Landroid/widget/TextView;

    sget v0, Lcom/netease/nis/captcha/R$id;->iv_loading:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/netease/nis/captcha/c;->c:Landroid/widget/ImageView;

    sget v0, Lcom/netease/nis/captcha/R$id;->tip_dialog_rl:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/netease/nis/captcha/c$a;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/c$a;-><init>(Lcom/netease/nis/captcha/c;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget v0, Lcom/netease/nis/captcha/R$id;->rl_close:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/netease/nis/captcha/c;->e:Landroid/widget/RelativeLayout;

    sget v0, Lcom/netease/nis/captcha/R$id;->img_btn_close:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/netease/nis/captcha/c;->d:Landroid/widget/ImageView;

    new-instance v1, Lcom/netease/nis/captcha/c$b;

    invoke-direct {v1, p0}, Lcom/netease/nis/captcha/c$b;-><init>(Lcom/netease/nis/captcha/c;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic c(Lcom/netease/nis/captcha/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->d()V

    return-void
.end method

.method private c()Z
    .locals 3

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    return v2
.end method

.method private d()V
    .locals 1

    iget v0, p0, Lcom/netease/nis/captcha/c;->g:I

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/netease/nis/captcha/c;->c(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/c;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/netease/nis/captcha/c;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_loading:I

    invoke-virtual {p0, v0}, Lcom/netease/nis/captcha/c;->c(I)V

    :goto_0
    return-void
.end method

.method static synthetic d(Lcom/netease/nis/captcha/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/netease/nis/captcha/c;->f:Z

    return p0
.end method

.method private e()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->d:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->e:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->d:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private f()V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/netease/nis/captcha/c;->i:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->c()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asGif()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget v1, p0, Lcom/netease/nis/captcha/c;->i:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/netease/nis/captcha/c;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->c()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asGif()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    sget v1, Lcom/netease/nis/captcha/R$drawable;->yd_captcha_anim_loading:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/netease/nis/captcha/c;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/c;->i:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/c;->h:Ljava/lang/String;

    return-void
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/netease/nis/captcha/c;->g:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->b:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->h:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->f()V

    :cond_0
    return-void
.end method

.method public c(I)V
    .locals 2

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->b:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_init_timeout:I

    if-eq p1, v0, :cond_3

    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_load_failed:I

    if-eq p1, v0, :cond_3

    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_no_network:I

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_loading:I

    if-eq p1, v0, :cond_2

    iget v0, p0, Lcom/netease/nis/captcha/c;->g:I

    if-ne p1, v0, :cond_5

    :cond_2
    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->f()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->a()V

    goto :goto_1

    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->c()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    sget v1, Lcom/netease/nis/captcha/R$drawable;->yd_ic_error:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/netease/nis/captcha/c;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    :cond_4
    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->e()V

    sget v0, Lcom/netease/nis/captcha/R$string;->yd_tip_no_network:I

    if-ne p1, v0, :cond_5

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/c;->f:Z

    :cond_5
    :goto_1
    return-void
.end method

.method public dismiss()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Captcha Tip Dialog dismiss Error: %s"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->e(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/netease/nis/captcha/c;->dismiss()V

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    iget-boolean p1, p0, Lcom/netease/nis/captcha/c;->k:Z

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/netease/nis/captcha/d;->a(Landroid/app/Dialog;)V

    :cond_0
    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->b()V

    return-void
.end method

.method protected onStart()V
    .locals 1

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->f()V

    invoke-direct {p0}, Lcom/netease/nis/captcha/c;->d()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/netease/nis/captcha/c;->f:Z

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    return-void
.end method

.method public show()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/c;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Captcha Tip Dialog show Error:%s"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->e(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
