.class public Lcom/alibaba/sdk/android/httpdns/b/c;
.super Lcom/alibaba/sdk/android/httpdns/b/b;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/b/d;


# instance fields
.field private a:I

.field private a:J

.field private final a:Lcom/alibaba/sdk/android/httpdns/d/d;

.field private b:I

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>(Lcom/alibaba/sdk/android/httpdns/d/d;)V
    .locals 7

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/b;->a()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/b;->getPorts()[I

    move-result-object v3

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/b;->b()[Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/b;->a()[I

    move-result-object v5

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/b/b;->getRegion()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/b/b;-><init>([Ljava/lang/String;[I[Ljava/lang/String;[ILjava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    iput-object p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    return-void
.end method

.method private b(Ljava/lang/String;I)Z
    .locals 4

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getPorts()[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    :cond_0
    iget v3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    aget-object v3, v0, v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v1, :cond_1

    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    aget p1, v1, p1

    if-eq p1, p2, :cond_1

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    array-length v0, v0

    if-lt p1, v0, :cond_2

    iput v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    :cond_2
    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    if-ne p1, v0, :cond_3

    const/4 v2, 0x1

    :cond_3
    :goto_0
    return v2
.end method


# virtual methods
.method public a(Landroid/content/SharedPreferences$Editor;)V
    .locals 3

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "serverIps"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getPorts()[I

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ports"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "current"

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "last"

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "serverIpsIpv6"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[I

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "portsIpv6"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "currentIpv6"

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "lastIpv6"

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "servers_last_updated_time"

    iget-wide v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v0, "server_region"

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method public a(Landroid/content/SharedPreferences;)V
    .locals 7

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "serverIps"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getPorts()[I

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ports"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->c(Ljava/lang/String;)[I

    move-result-object v4

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "serverIpsIpv6"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[I

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "portsIpv6"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->c(Ljava/lang/String;)[I

    move-result-object v6

    const-string v0, "server_region"

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getRegion()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/alibaba/sdk/android/httpdns/b/c;->a(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)Z

    const-string v0, "current"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    const-string v0, "last"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    const-string v0, "currentIpv6"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    const-string v0, "lastIpv6"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    const-string v0, "servers_last_updated_time"

    const-wide/16 v1, 0x0

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    return-void
.end method

.method public a()Z
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x5265c00

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public a(Ljava/lang/String;I)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/alibaba/sdk/android/httpdns/b/c;->b(Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method public b()I
    .locals 3

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[I

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    array-length v2, v0

    if-ge v1, v2, :cond_1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    aget v0, v0, v1

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(ILjava/lang/String;)I

    move-result v0

    return v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->d()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-static {v1, v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public b()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    array-length v2, v0

    if-ge v1, v2, :cond_1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    aget-object v0, v0, v1

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public b(Ljava/lang/String;[Ljava/lang/String;[I[Ljava/lang/String;[I)Z
    .locals 4

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/j/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    array-length v0, p2

    if-nez v0, :cond_1

    :cond_0
    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/b/b;->a()[Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object p3

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/b/b;->getPorts()[I

    move-result-object p3

    :cond_1
    if-eqz p4, :cond_2

    array-length v0, p4

    if-nez v0, :cond_3

    :cond_2
    iget-object p4, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p4}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object p4

    invoke-virtual {p4}, Lcom/alibaba/sdk/android/httpdns/b/b;->b()[Ljava/lang/String;

    move-result-object p4

    iget-object p5, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p5}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object p5

    invoke-virtual {p5}, Lcom/alibaba/sdk/android/httpdns/b/b;->a()[I

    move-result-object p5

    :cond_3
    invoke-virtual {p0, p1, p2, p3}, Lcom/alibaba/sdk/android/httpdns/b/c;->a(Ljava/lang/String;[Ljava/lang/String;[I)Z

    move-result p1

    invoke-virtual {p0, p4, p5}, Lcom/alibaba/sdk/android/httpdns/b/c;->a([Ljava/lang/String;[I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    iput v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    iput v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    :cond_4
    if-eqz v0, :cond_5

    iput v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    iput v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    :cond_5
    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/httpdns/b/b;->a()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/alibaba/sdk/android/httpdns/b/b;->getPorts()[I

    move-result-object v3

    invoke-static {p2, p3, v2, v3}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([Ljava/lang/String;[I[Ljava/lang/String;[I)Z

    move-result p2

    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/b/b;->b()[Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()Lcom/alibaba/sdk/android/httpdns/b/b;

    move-result-object p3

    invoke-virtual {p3}, Lcom/alibaba/sdk/android/httpdns/b/b;->a()[I

    move-result-object p3

    invoke-static {p4, p5, p2, p3}, Lcom/alibaba/sdk/android/httpdns/j/a;->a([Ljava/lang/String;[I[Ljava/lang/String;[I)Z

    move-result p2

    if-nez p2, :cond_7

    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    iget-object p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p2}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    :cond_7
    if-nez p1, :cond_8

    if-eqz v0, :cond_9

    :cond_8
    const/4 v1, 0x1

    :cond_9
    return v1
.end method

.method public c()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    array-length v2, v0

    if-ge v1, v2, :cond_1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    aget-object v0, v0, v1

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public c(Ljava/lang/String;I)Z
    .locals 4

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    :cond_0
    iget v3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    aget-object v3, v0, v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v1, :cond_1

    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    aget p1, v1, p1

    if-eq p1, p2, :cond_1

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    array-length v0, v0

    if-lt p1, v0, :cond_2

    iput v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    :cond_2
    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    iget v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    if-ne p1, v0, :cond_3

    const/4 v2, 0x1

    :cond_3
    :goto_0
    return v2
.end method

.method public d(Ljava/lang/String;I)Z
    .locals 4

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getPorts()[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    :cond_0
    iget v3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    aget-object v0, v0, v3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v1, :cond_1

    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    aget p1, v1, p1

    if-ne p1, p2, :cond_3

    :cond_1
    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    iget p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    if-eq p1, p2, :cond_2

    iput p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    return v2
.end method

.method public e(Ljava/lang/String;I)Z
    .locals 4

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->b()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->a()[I

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    :cond_0
    iget v3, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    aget-object v0, v0, v3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v1, :cond_1

    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    aget p1, v1, p1

    if-ne p1, p2, :cond_3

    :cond_1
    iget p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    iget p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    if-eq p1, p2, :cond_2

    iput p2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    iget-object p1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->a()V

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    return v2
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-super {p0, p1}, Lcom/alibaba/sdk/android/httpdns/b/b;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    check-cast p1, Lcom/alibaba/sdk/android/httpdns/b/c;

    iget v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    iget v3, p1, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    iget v3, p1, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    iget v3, p1, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    iget v3, p1, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    if-ne v2, v3, :cond_3

    iget-wide v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    iget-wide v4, p1, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_3

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    iget-object p1, p1, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v2, p1}, Lcom/alibaba/sdk/android/httpdns/d/d;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public getPort()I
    .locals 3

    invoke-virtual {p0}, Lcom/alibaba/sdk/android/httpdns/b/c;->getPorts()[I

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    array-length v2, v0

    if-ge v1, v2, :cond_1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    aget v0, v0, v1

    iget-object v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v1}, Lcom/alibaba/sdk/android/httpdns/d/d;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(ILjava/lang/String;)I

    move-result v0

    return v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/d/d;->d()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-static {v1, v0}, Lcom/alibaba/sdk/android/httpdns/j/a;->a(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    invoke-super {p0}, Lcom/alibaba/sdk/android/httpdns/b/b;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:Lcom/alibaba/sdk/android/httpdns/d/d;

    aput-object v2, v0, v1

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->d:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget-wide v1, p0, Lcom/alibaba/sdk/android/httpdns/b/c;->a:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
