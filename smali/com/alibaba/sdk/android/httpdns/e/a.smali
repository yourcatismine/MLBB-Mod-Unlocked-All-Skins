.class public Lcom/alibaba/sdk/android/httpdns/e/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/e/s;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/sdk/android/httpdns/e/a$a;
    }
.end annotation


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/l;

.field private a:Lcom/alibaba/sdk/android/httpdns/e/q;


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/h/a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$a;->b:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/e/l;

    invoke-direct {v0, p1, p0}, Lcom/alibaba/sdk/android/httpdns/e/l;-><init>(Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/e/s;)V

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/l;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/e/q;

    invoke-direct {v0, p1, p0}, Lcom/alibaba/sdk/android/httpdns/e/q;-><init>(Lcom/alibaba/sdk/android/httpdns/h/a;Lcom/alibaba/sdk/android/httpdns/e/s;)V

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/q;

    return-void
.end method


# virtual methods
.method public a()Lcom/alibaba/sdk/android/httpdns/e/e;
    .locals 2

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$1;->e:[I

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/e/a$a;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/l;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/q;

    return-object v0
.end method

.method public c()V
    .locals 2

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$1;->e:[I

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/e/a$a;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$a;->d:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$a;->c:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    :goto_0
    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    :goto_1
    return-void
.end method

.method public d()V
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$a;->b:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    return-void
.end method

.method public reset()V
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/e/a$a;->b:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/a$a;

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/e/a;->a:Lcom/alibaba/sdk/android/httpdns/e/q;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/e/q;->reset()V

    return-void
.end method
