.class public Lcom/bytedance/apm6/consumer/slardar/header/a;
.super Ljava/lang/Object;
.source "HeaderInfo.java"


# instance fields
.field private A:Lorg/json/JSONObject;

.field private B:Ljava/lang/String;

.field private C:J

.field private D:J

.field private E:J

.field private a:I

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:I

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private r:J

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private u:Ljava/lang/String;

.field private v:J

.field private w:J

.field private x:Ljava/lang/String;

.field private y:Lorg/json/JSONObject;

.field private z:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Android"

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->j:Ljava/lang/String;

    const-string v0, "android"

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->k:Ljava/lang/String;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->C:J

    return-void
.end method


# virtual methods
.method A()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->C:J

    return-wide v0
.end method

.method a()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->a:I

    return v0
.end method

.method a(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->m:I

    return-void
.end method

.method a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->r:J

    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->j:Ljava/lang/String;

    return-void
.end method

.method a(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->A:Lorg/json/JSONObject;

    return-void
.end method

.method b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method b(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->a:I

    return-void
.end method

.method b(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->v:J

    return-void
.end method

.method b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->k:Ljava/lang/String;

    return-void
.end method

.method c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->c:Ljava/lang/String;

    return-object v0
.end method

.method c(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->w:J

    return-void
.end method

.method c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->l:Ljava/lang/String;

    return-void
.end method

.method d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->d:Ljava/lang/String;

    return-object v0
.end method

.method d(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->C:J

    return-void
.end method

.method d(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->n:Ljava/lang/String;

    return-void
.end method

.method e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->e:Ljava/lang/String;

    return-object v0
.end method

.method e(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->o:Ljava/lang/String;

    return-void
.end method

.method f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->f:Ljava/lang/String;

    return-object v0
.end method

.method f(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->p:Ljava/lang/String;

    return-void
.end method

.method g()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->g:Ljava/lang/String;

    return-object v0
.end method

.method g(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->q:Ljava/lang/String;

    return-void
.end method

.method public getDynamicExtra()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->y:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getNtpOffset()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->E:J

    return-wide v0
.end method

.method public getNtpTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->D:J

    return-wide v0
.end method

.method public getStableExtra()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->z:Lorg/json/JSONObject;

    return-object v0
.end method

.method h()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method h(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->s:Ljava/lang/String;

    return-void
.end method

.method i()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->i:Ljava/lang/String;

    return-object v0
.end method

.method i(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->b:Ljava/lang/String;

    return-void
.end method

.method j()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->j:Ljava/lang/String;

    return-object v0
.end method

.method j(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->c:Ljava/lang/String;

    return-void
.end method

.method k()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->k:Ljava/lang/String;

    return-object v0
.end method

.method k(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->d:Ljava/lang/String;

    return-void
.end method

.method l()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->l:Ljava/lang/String;

    return-object v0
.end method

.method l(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->e:Ljava/lang/String;

    return-void
.end method

.method m()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->m:I

    return v0
.end method

.method m(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->f:Ljava/lang/String;

    return-void
.end method

.method n()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->n:Ljava/lang/String;

    return-object v0
.end method

.method n(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->g:Ljava/lang/String;

    return-void
.end method

.method o()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->o:Ljava/lang/String;

    return-object v0
.end method

.method o(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->h:Ljava/lang/String;

    return-void
.end method

.method p()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->p:Ljava/lang/String;

    return-object v0
.end method

.method p(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->i:Ljava/lang/String;

    return-void
.end method

.method q()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->q:Ljava/lang/String;

    return-object v0
.end method

.method q(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->t:Ljava/lang/String;

    return-void
.end method

.method r()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->r:J

    return-wide v0
.end method

.method r(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->u:Ljava/lang/String;

    return-void
.end method

.method s()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->s:Ljava/lang/String;

    return-object v0
.end method

.method s(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->x:Ljava/lang/String;

    return-void
.end method

.method public setDynamicExtra(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->y:Lorg/json/JSONObject;

    return-void
.end method

.method public setNtpOffset(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->E:J

    return-void
.end method

.method public setNtpTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->D:J

    return-void
.end method

.method public setStableExtra(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->z:Lorg/json/JSONObject;

    return-void
.end method

.method t()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->t:Ljava/lang/String;

    return-object v0
.end method

.method t(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->B:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HeaderInfo{aid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deviceId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', channel=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', updateVersionCode=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', appVersion=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', manifestVersionCode=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', versionCode=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', versionName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', releaseBuild=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', os=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', devicePlatform=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', osVersion=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', apiVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->m:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", deviceModel=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', deviceBrand=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->o:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', deviceManufacturer=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->p:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', processName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->q:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->r:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", romVersion=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', packageName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', monitorVersion=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->u:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->v:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", phoneStartTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->w:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", verifyInfo=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->x:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', dynamicExtra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->y:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", stableExtra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->z:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", filters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->A:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", currentUpdateVersionCode=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->B:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method u()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->u:Ljava/lang/String;

    return-object v0
.end method

.method v()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->v:J

    return-wide v0
.end method

.method w()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->w:J

    return-wide v0
.end method

.method x()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->x:Ljava/lang/String;

    return-object v0
.end method

.method y()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->A:Lorg/json/JSONObject;

    return-object v0
.end method

.method z()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/header/a;->B:Ljava/lang/String;

    return-object v0
.end method
