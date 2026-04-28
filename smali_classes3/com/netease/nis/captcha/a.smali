.class public Lcom/netease/nis/captcha/a;
.super Landroid/app/Dialog;
.source "CaptchaDialog.java"


# instance fields
.field private final A:Z

.field private final B:Ljava/lang/String;

.field private final C:I

.field private final D:Z

.field private final E:Z

.field private final F:I

.field private final G:Z

.field private final a:Landroid/content/Context;

.field private final b:Ljava/lang/String;

.field private final c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

.field private final d:Ljava/lang/String;

.field private final e:I

.field private final f:I

.field private final g:I

.field private final h:Z

.field private final i:Z

.field private final j:Z

.field private final k:J

.field private final l:I

.field private final m:Lcom/netease/nis/captcha/CaptchaListener;

.field private n:Lcom/netease/nis/captcha/CaptchaWebView;

.field private o:Landroid/widget/LinearLayout;

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private final r:Z

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private u:Ljava/lang/String;

.field v:Z

.field private final w:Ljava/lang/String;

.field private final x:Ljava/lang/String;

.field private final y:Ljava/lang/String;

.field private final z:Z


# direct methods
.method public constructor <init>(Lcom/netease/nis/captcha/CaptchaConfiguration;)V
    .locals 5

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    iget-object v1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->H:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/netease/nis/captcha/R$style;->yd_CaptchaDialogStyle:I

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->H:Ljava/lang/String;

    iget-object v3, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "style"

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    :goto_0
    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->b:Ljava/lang/String;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->d:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    sget-object v1, Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;->DARK:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    if-ne v0, v1, :cond_1

    const-string v0, "dark"

    goto :goto_1

    :cond_1
    const-string v0, "light"

    :goto_1
    iput-object v0, p0, Lcom/netease/nis/captcha/a;->d:Ljava/lang/String;

    iget v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->i:I

    iput v0, p0, Lcom/netease/nis/captcha/a;->e:I

    iget v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->j:I

    iput v0, p0, Lcom/netease/nis/captcha/a;->f:I

    iget v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->k:I

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/netease/nis/captcha/a;->b()I

    move-result v0

    :cond_2
    iput v0, p0, Lcom/netease/nis/captcha/a;->g:I

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->o:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->h:Z

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->p:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->i:Z

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->q:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->j:Z

    iget-wide v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->m:J

    iput-wide v0, p0, Lcom/netease/nis/captcha/a;->k:J

    iget v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->r:I

    iput v0, p0, Lcom/netease/nis/captcha/a;->l:I

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->m:Lcom/netease/nis/captcha/CaptchaListener;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->s:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->p:Ljava/lang/String;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->t:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->q:Ljava/lang/String;

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->v:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->r:Z

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->w:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->s:Ljava/lang/String;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->x:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->t:Ljava/lang/String;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->y:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->u:Ljava/lang/String;

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->n:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->v:Z

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->u:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->w:Ljava/lang/String;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->C:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->x:Ljava/lang/String;

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->D:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->y:Ljava/lang/String;

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->E:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->z:Z

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->G:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->A:Z

    iget-object v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->N:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->B:Ljava/lang/String;

    iget v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->K:I

    iput v0, p0, Lcom/netease/nis/captcha/a;->C:I

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->L:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->D:Z

    iget-boolean v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->I:Z

    iput-boolean v0, p0, Lcom/netease/nis/captcha/a;->E:Z

    iget v0, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->J:I

    iput v0, p0, Lcom/netease/nis/captcha/a;->F:I

    iget-boolean p1, p1, Lcom/netease/nis/captcha/CaptchaConfiguration;->O:Z

    iput-boolean p1, p0, Lcom/netease/nis/captcha/a;->G:Z

    invoke-direct {p0}, Lcom/netease/nis/captcha/a;->h()V

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 5

    const-string v0, "&popupStyles.width="

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "file:///android_asset/mobile.v2.27.2.html?captchaId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/netease/nis/captcha/a;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&os=android&osVer="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&sdkVer=3.5.9.1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/netease/nis/captcha/a;->g:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    :try_start_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v4, "utf-8"

    invoke-static {v1, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    :goto_0
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    invoke-static {v0}, Lcom/netease/nis/captcha/d;->a(Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/netease/nis/captcha/d;->a()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    invoke-static {v0}, Lcom/netease/nis/captcha/d;->a(Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "&lang="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v0, "&defaultFallback="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->j:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "&errorFallbackCount="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/netease/nis/captcha/a;->l:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "&mobileTimeout="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/netease/nis/captcha/a;->k:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->r:Z

    if-eqz v0, :cond_3

    const-string v0, "&ipv6=true"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "ac-v6.dun.163yun.com"

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->t:Ljava/lang/String;

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->s:Ljava/lang/String;

    const-string v0, "acstatic-dun-v6.126.net"

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->u:Ljava/lang/String;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->p:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "c-v6.dun.163.com"

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->p:Ljava/lang/String;

    :cond_2
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->q:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "cstaticdun-v6.126.net"

    iput-object v0, p0, Lcom/netease/nis/captcha/a;->q:Ljava/lang/String;

    :cond_3
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->p:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "&apiServer="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->p:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->q:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "&staticServer="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->q:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->w:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "&protocol="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->w:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->s:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "&wmServerConfig.configServer="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->s:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->t:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "&wmServerConfig.apiServer="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->t:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->u:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "&wmServerConfig.staticServer="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->u:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_9
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->x:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "&extraData="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->x:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "&theme="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->d:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->y:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/netease/nis/captcha/d;->a(Landroid/content/Context;)F

    move-result v0

    const v1, 0x3f59999a    # 0.85f

    cmpl-float v1, v0, v1

    if-nez v1, :cond_c

    goto :goto_2

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-nez v1, :cond_d

    const-string v0, "&size=small"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_d
    const v1, 0x3f933333    # 1.15f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_e

    const-string v0, "&size=medium"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_e
    const-string v0, "&size=large"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_f
    const-string v0, "&size="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->y:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->D:Z

    if-eqz v0, :cond_10

    const-string v0, "&closeEnable=false"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    iget v0, p0, Lcom/netease/nis/captcha/a;->F:I

    if-eqz v0, :cond_11

    const-string v0, "&refreshInterval="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/netease/nis/captcha/a;->F:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_11
    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->E:Z

    if-eqz v0, :cond_12

    const-string v0, "&disableFocusVisible=true"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    const-string v0, "&logable=false"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->B:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->B:Ljava/lang/String;

    invoke-static {v0}, Lcom/netease/nis/captcha/h;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x2

    if-ne v3, v4, :cond_13

    const-string v3, "&"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_14
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private b()I
    .locals 4

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    if-ge v2, v1, :cond_0

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v1, v2, 0x4

    :cond_0
    mul-int/lit8 v1, v1, 0x4

    div-int/lit8 v1, v1, 0x5

    int-to-float v2, v1

    div-float/2addr v2, v0

    float-to-int v2, v2

    const/16 v3, 0x10e

    if-ge v2, v3, :cond_1

    int-to-float v1, v3

    mul-float v1, v1, v0

    float-to-int v1, v1

    :cond_1
    return v1
.end method

.method private f()V
    .locals 2

    :try_start_0
    const-string/jumbo v0, "\u8bbe\u7f6eContentView"

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->z:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/netease/nis/captcha/R$layout;->yd_dialog_captcha_bottom:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    goto :goto_0

    :cond_1
    sget v0, Lcom/netease/nis/captcha/R$layout;->yd_dialog_captcha:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    :goto_0
    sget v0, Lcom/netease/nis/captcha/R$id;->img_btn_close:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/netease/nis/captcha/a$a;

    invoke-direct {v1, p0, p0}, Lcom/netease/nis/captcha/a$a;-><init>(Lcom/netease/nis/captcha/a;Landroid/app/Dialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->v:Z

    if-eqz v0, :cond_3

    sget v0, Lcom/netease/nis/captcha/R$id;->img_btn_close:I

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->h:Z

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private h()V
    .locals 5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Object;

    iget v3, p0, Lcom/netease/nis/captcha/a;->e:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget v3, p0, Lcom/netease/nis/captcha/a;->f:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    iget v3, p0, Lcom/netease/nis/captcha/a;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const-string/jumbo v3, "set dialog position x:%d y:%d width:%d"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v2, p0, Lcom/netease/nis/captcha/a;->e:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    iget v4, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    or-int/2addr v1, v4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    :cond_0
    iget v1, p0, Lcom/netease/nis/captcha/a;->f:I

    if-eq v1, v3, :cond_1

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    or-int/lit8 v2, v2, 0x30

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    :cond_1
    iget v1, p0, Lcom/netease/nis/captcha/a;->g:I

    if-eqz v1, :cond_2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    :cond_2
    const/16 v1, 0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method


# virtual methods
.method c()Landroid/webkit/WebView;
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    return-object v0
.end method

.method d()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public dismiss()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "about:blank"

    if-eqz v0, :cond_1

    :try_start_1
    instance-of v2, v0, Landroid/app/Activity;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_2
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Captcha  Dialog dismiss Error: %s"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/netease/nis/basesdk/Logger;->e(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method e()V
    .locals 4

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/netease/nis/captcha/a;->g:I

    if-eqz v1, :cond_0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_0
    const/4 v1, -0x2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/netease/nis/captcha/a;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "request url is:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "%s"

    invoke-static {v2, v1}, Lcom/netease/nis/basesdk/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    new-instance v2, Lcom/netease/nis/captcha/g;

    iget-object v3, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/netease/nis/captcha/g;-><init>(Landroid/content/Context;)V

    const-string v3, "JSInterface"

    invoke-virtual {v1, v2, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method g()V
    .locals 4

    const-string v0, "file:///android_asset/mobile.v2.27.2.html?captchaId="

    :try_start_0
    iget-boolean v1, p0, Lcom/netease/nis/captcha/a;->z:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v3, Lcom/netease/nis/captcha/R$layout;->yd_dialog_captcha_bottom:I

    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v3, Lcom/netease/nis/captcha/R$layout;->yd_dialog_captcha:I

    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->o:Landroid/widget/LinearLayout;

    sget v2, Lcom/netease/nis/captcha/R$id;->web_view:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/netease/nis/captcha/CaptchaWebView;

    iput-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/netease/nis/captcha/a;->C:I

    int-to-float v3, v3

    invoke-static {v2, v3}, Lcom/netease/nis/captcha/d;->a(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/netease/nis/captcha/CaptchaWebView;->setRadius(I)V

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    iget-object v2, p0, Lcom/netease/nis/captcha/a;->m:Lcom/netease/nis/captcha/CaptchaListener;

    invoke-virtual {v1, v2}, Lcom/netease/nis/captcha/CaptchaWebView;->setCaptchaListener(Lcom/netease/nis/captcha/CaptchaListener;)V

    iget-boolean v1, p0, Lcom/netease/nis/captcha/a;->G:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/netease/nis/captcha/a;->n:Lcom/netease/nis/captcha/CaptchaWebView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/netease/nis/captcha/a;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&preload=true"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/netease/nis/captcha/a;->i:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    iget-boolean p1, p0, Lcom/netease/nis/captcha/a;->A:Z

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/netease/nis/captcha/d;->a(Landroid/app/Dialog;)V

    :cond_0
    invoke-direct {p0}, Lcom/netease/nis/captcha/a;->f()V

    return-void
.end method

.method public show()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/netease/nis/captcha/a;->a:Landroid/content/Context;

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

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Captcha  Dialog show Error:%s"

    invoke-static {v1, v0}, Lcom/netease/nis/basesdk/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
