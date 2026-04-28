.class public Lcom/alibaba/sdk/android/httpdns/d/d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/b/d;


# instance fields
.field private a:Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

.field private a:Lcom/alibaba/sdk/android/httpdns/b/b;

.field private a:Lcom/alibaba/sdk/android/httpdns/b/c;

.field protected a:Ljava/util/concurrent/ExecutorService;

.field private b:Lcom/alibaba/sdk/android/httpdns/b/a;

.field private b:Lcom/alibaba/sdk/android/httpdns/b/b;

.field private b:Z

.field private c:Ljava/lang/String;

.field private c:Z

.field private context:Landroid/content/Context;

.field private d:Ljava/lang/String;

.field private d:Z

.field private enabled:Z

.field private region:Ljava/lang/String;

.field private timeout:I

.field protected worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/b/b;

    sget-object v2, Lcom/alibaba/sdk/android/httpdns/a;->a:[Ljava/lang/String;

    sget-object v3, Lcom/alibaba/sdk/android/httpdns/j/b;->i:[I

    sget-object v4, Lcom/alibaba/sdk/android/httpdns/a;->b:[Ljava/lang/String;

    sget-object v5, Lcom/alibaba/sdk/android/httpdns/j/b;->i:[I

    const-string v6, "sg"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/b/b;-><init>([Ljava/lang/String;[I[Ljava/lang/String;[ILjava/lang/String;)V

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/b;

    new-instance v0, Lcom/alibaba/sdk/android/httpdns/b/b;

    sget-object v8, Lcom/alibaba/sdk/android/httpdns/a;->d:[Ljava/lang/String;

    sget-object v9, Lcom/alibaba/sdk/android/httpdns/j/b;->i:[I

    sget-object v10, Lcom/alibaba/sdk/android/httpdns/a;->c:[Ljava/lang/String;

    sget-object v11, Lcom/alibaba/sdk/android/httpdns/j/b;->i:[I

    const-string v12, "sg"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/alibaba/sdk/android/httpdns/b/b;-><init>([Ljava/lang/String;[I[Ljava/lang/String;[ILjava/lang/String;)V

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/b;

    const-string v0, "http://"

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    const-string v0, "sg"

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    const/16 v0, 0x3a98

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Z

    iput-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/j/c;->c()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Lcom/alibaba/sdk/android/httpdns/j/c;->d()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Ljava/util/concurrent/ExecutorService;

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Ljava/lang/String;

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/b/c;

    invoke-direct {p2, p0}, Lcom/alibaba/sdk/android/httpdns/b/c;-><init>(Lcom/alibaba/sdk/android/httpdns/d/d;)V

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    new-instance p2, Lcom/alibaba/sdk/android/httpdns/b/a;

    invoke-direct {p2}, Lcom/alibaba/sdk/android/httpdns/b/a;-><init>()V

    invoke-virtual {p2, p1, p0}, Lcom/alibaba/sdk/android/httpdns/b/a;->a(Landroid/content/Context;Lcom/alibaba/sdk/android/httpdns/d/d;)V

    iput-object p2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/a;

    return-void
.end method


# virtual methods
.method public a()Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    return-object v0
.end method

.method public a()Lcom/alibaba/sdk/android/httpdns/b/b;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/b;

    return-object v0
.end method

.method public a()Lcom/alibaba/sdk/android/httpdns/b/c;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    return-object v0
.end method

.method public a()Ljava/util/concurrent/ExecutorService;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->worker:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/a;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p0}, Lcom/alibaba/sdk/android/httpdns/b/a;->b(Landroid/content/Context;Lcom/alibaba/sdk/android/httpdns/d/d;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    const-string v0, "enable"

    iget-boolean v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public a(Landroid/content/SharedPreferences;)V
    .locals 2

    const-string v0, "enable"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    return-void
.end method

.method public a(Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/HttpDnsSettings$NetworkDetector;

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public a(Z)Z
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string p1, "https://"

    goto :goto_0

    :cond_0
    const-string p1, "http://"

    :goto_0
    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    :cond_1
    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public a()[Lcom/alibaba/sdk/android/httpdns/b/d;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/alibaba/sdk/android/httpdns/b/d;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public b()Lcom/alibaba/sdk/android/httpdns/b/b;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/b;

    return-object v0
.end method

.method public b()Ljava/util/concurrent/ExecutorService;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Z

    return-void
.end method

.method public b()Z
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/b/c;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public c()Z
    .locals 2

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/b;

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    invoke-virtual {v0, v1}, Lcom/alibaba/sdk/android/httpdns/b/b;->a(Lcom/alibaba/sdk/android/httpdns/b/b;)Z

    move-result v0

    return v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    return-object v0
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Z

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto/16 :goto_1

    :cond_1
    check-cast p1, Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-boolean v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    iget-boolean v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    iget v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Z

    iget-boolean v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Z

    iget-boolean v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Z

    iget-boolean v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Z

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->context:Landroid/content/Context;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->context:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/b;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/b;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/b;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/b;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Ljava/lang/String;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/a;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/a;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->worker:Ljava/util/concurrent/ExecutorService;

    iget-object v3, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-static {v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Ljava/util/concurrent/ExecutorService;

    iget-object p1, p1, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Ljava/util/concurrent/ExecutorService;

    invoke-static {v2, p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public getAccountId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .locals 1

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0xf

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->context:Landroid/content/Context;

    aput-object v2, v0, v1

    iget-boolean v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/b;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/b;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Lcom/alibaba/sdk/android/httpdns/b/c;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->region:Ljava/lang/String;

    aput-object v2, v0, v1

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->d:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0xb

    aput-object v1, v0, v2

    const/16 v1, 0xc

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Lcom/alibaba/sdk/android/httpdns/b/a;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->worker:Ljava/util/concurrent/ExecutorService;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->a:Ljava/util/concurrent/ExecutorService;

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->b:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->c:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setEnabled(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->enabled:Z

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    :cond_0
    return-void
.end method

.method public setTimeout(I)V
    .locals 1

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/alibaba/sdk/android/httpdns/d/d;->timeout:I

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    :cond_0
    return-void
.end method
