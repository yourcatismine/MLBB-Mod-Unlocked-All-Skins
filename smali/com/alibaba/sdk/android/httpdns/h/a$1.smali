.class Lcom/alibaba/sdk/android/httpdns/h/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/g/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/sdk/android/httpdns/h/a;->k(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/alibaba/sdk/android/httpdns/g/i<",
        "Lcom/alibaba/sdk/android/httpdns/h/g;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:Lcom/alibaba/sdk/android/httpdns/h/a;

.field final synthetic l:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/alibaba/sdk/android/httpdns/h/a;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->l:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/alibaba/sdk/android/httpdns/h/g;)V
    .locals 7

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->i()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "disable service by server response "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->i(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/d/d;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->setEnabled(Z)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/d/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/d/d;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->setEnabled(Z)V

    :cond_1
    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->a()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->l:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->a()[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->b()[I

    move-result-object v4

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->e()[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->d()[I

    move-result-object v6

    invoke-static/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)V

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/h/d;

    move-result-object v1

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->l:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->a()[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->b()[I

    move-result-object v4

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->e()[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/h/g;->d()[I

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/h/d;->b(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)V

    :cond_2
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/h/f;

    move-result-object p1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->l:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/h/f;->end(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/alibaba/sdk/android/httpdns/h/g;

    invoke-virtual {p0, p1}, Lcom/alibaba/sdk/android/httpdns/h/a$1;->a(Lcom/alibaba/sdk/android/httpdns/h/g;)V

    return-void
.end method

.method public b(Ljava/lang/Throwable;)V
    .locals 1

    const-string v0, "update server ips fail"

    invoke-static {v0, p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->b:Lcom/alibaba/sdk/android/httpdns/h/a;

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/h/f;

    move-result-object p1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a$1;->l:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/alibaba/sdk/android/httpdns/h/f;->end(Ljava/lang/String;)V

    return-void
.end method
