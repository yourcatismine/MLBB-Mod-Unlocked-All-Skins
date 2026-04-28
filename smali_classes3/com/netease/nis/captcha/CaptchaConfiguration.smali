.class public Lcom/netease/nis/captcha/CaptchaConfiguration;
.super Ljava/lang/Object;
.source "CaptchaConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;,
        Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;,
        Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;
    }
.end annotation


# instance fields
.field final A:I

.field final B:I

.field final C:Ljava/lang/String;

.field final D:Ljava/lang/String;

.field final E:Z

.field final F:Z

.field final G:Z

.field final H:Ljava/lang/String;

.field final I:Z

.field final J:I

.field final K:I

.field final L:Z

.field final M:Z

.field final N:Ljava/lang/String;

.field final O:Z

.field final a:Landroid/content/Context;

.field final b:Ljava/lang/String;

.field final c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

.field final d:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

.field final e:F

.field final f:Ljava/lang/String;

.field final g:Ljava/lang/String;

.field final h:Ljava/lang/String;

.field final i:I

.field final j:I

.field final k:I

.field final l:Lcom/netease/nis/captcha/CaptchaListener;

.field final m:J

.field final n:Z

.field final o:Z

.field final p:Z

.field final q:Z

.field final r:I

.field final s:Ljava/lang/String;

.field final t:Ljava/lang/String;

.field final u:Ljava/lang/String;

.field final v:Z

.field final w:Ljava/lang/String;

.field final x:Ljava/lang/String;

.field final y:Ljava/lang/String;

.field final z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->b:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->c:Lcom/netease/nis/captcha/CaptchaConfiguration$LangType;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->d:Lcom/netease/nis/captcha/CaptchaConfiguration$Theme;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)F

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->e:F

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->f:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->g:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->h:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->i:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->j:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->k:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Lcom/netease/nis/captcha/CaptchaListener;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->l:Lcom/netease/nis/captcha/CaptchaListener;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->m:J

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->n:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->o:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->p:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->q:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->r:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->u:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->s:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$1900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->t:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->v:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->w:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->x:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->y:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->z:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->A:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->B:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->C:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->D:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$2900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->E:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->F:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3100(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->G:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3200(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->H:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3300(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->K:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3400(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->I:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3500(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->J:I

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3600(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->L:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3700(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->M:Z

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3800(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->N:Ljava/lang/String;

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$3900(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/netease/nis/captcha/CaptchaConfiguration;->O:Z

    const-string p1, "Captcha"

    invoke-static {p1}, Lcom/netease/nis/basesdk/Logger;->setTag(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;->access$4000(Lcom/netease/nis/captcha/CaptchaConfiguration$Builder;)Z

    move-result p1

    invoke-static {p1}, Lcom/netease/nis/basesdk/Logger;->enableLog(Z)V

    return-void
.end method
