.class public Lcom/alibaba/sdk/android/httpdns/h/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/sdk/android/httpdns/h/a$a;
    }
.end annotation


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/h/a$a;

.field private a:Lcom/alibaba/sdk/android/httpdns/h/d;

.field private a:Lcom/alibaba/sdk/android/httpdns/h/f;


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;Lcom/alibaba/sdk/android/httpdns/h/a$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/a$a;

    new-instance p1, Lcom/alibaba/sdk/android/httpdns/h/d;

    invoke-direct {p1}, Lcom/alibaba/sdk/android/httpdns/h/d;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/d;

    new-instance p1, Lcom/alibaba/sdk/android/httpdns/h/f;

    invoke-direct {p1}, Lcom/alibaba/sdk/android/httpdns/h/f;-><init>()V

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/f;

    return-void
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/d/d;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/h/d;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/d;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/h/a;)Lcom/alibaba/sdk/android/httpdns/h/f;
    .locals 0

    iget-object p0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/f;

    return-object p0
.end method

.method static synthetic a(Lcom/alibaba/sdk/android/httpdns/h/a;Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)V

    return-void
.end method

.method private a(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)V
    .locals 8

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getRegion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/c;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/alibaba/sdk/android/httpdns/b/c;->b(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/a$a;

    if-eqz p1, :cond_0

    invoke-interface {p1, v0}, Lcom/alibaba/sdk/android/httpdns/h/a$a;->c(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public h()V
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->getRegion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/alibaba/sdk/android/httpdns/h/a;->k(Ljava/lang/String;)V

    return-void
.end method

.method public k(Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/h/d;->a(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/h/d;->a(Ljava/lang/String;)[I

    move-result-object v4

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/h/d;->b(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/d;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/h/d;->b(Ljava/lang/String;)[I

    move-result-object v6

    if-nez v3, :cond_2

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/h/f;

    invoke-virtual {v0, p1}, Lcom/alibaba/sdk/android/httpdns/h/f;->e(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/h/a;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    new-instance v1, Lcom/alibaba/sdk/android/httpdns/h/a$1;

    invoke-direct {v1, p0, p1}, Lcom/alibaba/sdk/android/httpdns/h/a$1;-><init>(Lcom/alibaba/sdk/android/httpdns/h/a;Ljava/lang/String;)V

    invoke-static {v0, p1, v1}, Lcom/alibaba/sdk/android/httpdns/h/h;->a(Lcom/alibaba/sdk/android/httpdns/d/d;Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/g/i;)V

    :cond_1
    return-void

    :cond_2
    :goto_0
    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/h/a;->a(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)V

    return-void
.end method
