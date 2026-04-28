.class public Ltt/g/p/f/n/j0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ltt/g/p/f/n/i0;


# annotations
.annotation runtime Lcom/bytedance/JProtect;
.end annotation


# static fields
.field private static j:I = 0x7d0

.field private static k:Ljava/lang/String;

.field private static l:Ljava/lang/String;

.field private static m:Ljava/lang/String;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Ltt/g/p/f/n/y;->h:Ljava/lang/String;

    sput-object v0, Ltt/g/p/f/n/j0;->k:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/y;->a:Ljava/lang/String;

    sput-object v0, Ltt/g/p/f/n/j0;->l:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/y;->i:Ljava/lang/String;

    sput-object v0, Ltt/g/p/f/n/j0;->m:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Ltt/g/p/f/n/j0;->i:Ljava/lang/String;

    return-void
.end method

.method protected static a(Landroid/content/Intent;)Ltt/g/p/f/n/j0;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ltt/g/p/f/n/j0;->k:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ltt/g/p/f/n/j0;->l:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    if-eqz v0, :cond_0

    new-instance p0, Ltt/g/p/f/n/j0;

    invoke-direct {p0}, Ltt/g/p/f/n/j0;-><init>()V

    sget-object v1, Ltt/g/p/f/n/y;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->a:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/y;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->b:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/y;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->d:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/y;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->e:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/y;->r:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->f:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/y;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->c:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/y;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->g:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltt/g/p/f/n/j0;->h:Ljava/lang/String;

    invoke-direct {p0}, Ltt/g/p/f/n/j0;->c()Ltt/g/p/f/n/j0;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Intent;Ljava/lang/String;)Ltt/g/p/f/n/j0;
    .locals 1

    invoke-static {p0}, Ltt/g/p/f/n/j0;->a(Landroid/content/Intent;)Ltt/g/p/f/n/j0;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ltt/g/p/f/n/j0;->b(Landroid/content/Intent;)Ltt/g/p/f/n/j0;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ltt/g/p/f/n/j0;->a(Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method protected static b(Landroid/content/Intent;)Ltt/g/p/f/n/j0;
    .locals 11

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, Ltt/g/p/f/n/j0;->m:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v0, Ltt/g/p/f/n/j0;

    invoke-direct {v0}, Ltt/g/p/f/n/j0;-><init>()V

    iput-object p0, v0, Ltt/g/p/f/n/j0;->h:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/j0;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "[&]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_a

    aget-object v4, p0, v3

    const-string v5, "[=]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_9

    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    const v8, -0x4c445100

    const/4 v9, 0x3

    const/4 v10, 0x1

    if-eq v7, v8, :cond_3

    const v8, -0x301acbba

    if-eq v7, v8, :cond_2

    const v8, 0x35ddbd

    if-eq v7, v8, :cond_1

    const v8, 0x53eccbe2

    if-eq v7, v8, :cond_0

    goto :goto_1

    :cond_0
    const-string v7, "noncestr"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_2

    :cond_1
    const-string v7, "sign"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x2

    goto :goto_2

    :cond_2
    const-string v7, "package"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x3

    goto :goto_2

    :cond_3
    const-string v7, "prepayid"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v5, -0x1

    :goto_2
    if-eqz v5, :cond_8

    if-eq v5, v10, :cond_7

    if-eq v5, v6, :cond_6

    if-eq v5, v9, :cond_5

    goto :goto_3

    :cond_5
    aget-object v4, v4, v10

    iput-object v4, v0, Ltt/g/p/f/n/j0;->g:Ljava/lang/String;

    goto :goto_3

    :cond_6
    aget-object v4, v4, v10

    iput-object v4, v0, Ltt/g/p/f/n/j0;->f:Ljava/lang/String;

    goto :goto_3

    :cond_7
    aget-object v4, v4, v10

    iput-object v4, v0, Ltt/g/p/f/n/j0;->d:Ljava/lang/String;

    goto :goto_3

    :cond_8
    aget-object v4, v4, v10

    iput-object v4, v0, Ltt/g/p/f/n/j0;->c:Ljava/lang/String;

    :cond_9
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_a
    invoke-static {}, Ltt/g/p/f/n/o0;->a()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Ltt/g/p/f/n/j0;->e:Ljava/lang/String;

    invoke-direct {v0}, Ltt/g/p/f/n/j0;->c()Ltt/g/p/f/n/j0;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method private c()Ltt/g/p/f/n/j0;
    .locals 2

    iget-object v0, p0, Ltt/g/p/f/n/j0;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Ltt/g/p/f/n/j0;->a:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    iput-object v0, p0, Ltt/g/p/f/n/j0;->a:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/j0;->b:Ljava/lang/String;

    if-nez v0, :cond_1

    move-object v0, v1

    :cond_1
    iput-object v0, p0, Ltt/g/p/f/n/j0;->b:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/j0;->d:Ljava/lang/String;

    if-nez v0, :cond_2

    move-object v0, v1

    :cond_2
    iput-object v0, p0, Ltt/g/p/f/n/j0;->d:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/j0;->e:Ljava/lang/String;

    if-nez v0, :cond_3

    move-object v0, v1

    :cond_3
    iput-object v0, p0, Ltt/g/p/f/n/j0;->e:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/j0;->f:Ljava/lang/String;

    if-nez v0, :cond_4

    move-object v0, v1

    :cond_4
    iput-object v0, p0, Ltt/g/p/f/n/j0;->f:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/j0;->g:Ljava/lang/String;

    if-nez v0, :cond_5

    move-object v0, v1

    :cond_5
    iput-object v0, p0, Ltt/g/p/f/n/j0;->g:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/j0;->h:Ljava/lang/String;

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    move-object v1, v0

    :goto_0
    iput-object v1, p0, Ltt/g/p/f/n/j0;->h:Ljava/lang/String;

    return-object p0

    :cond_7
    const-string v0, "null"

    iput-object v0, p0, Ltt/g/p/f/n/j0;->c:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected a(ZZZZZZZ)Lorg/json/JSONObject;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p2, :cond_0

    :try_start_0
    sget-object p2, Ltt/g/p/f/n/y;->j:Ljava/lang/String;

    iget-object v1, p0, Ltt/g/p/f/n/j0;->a:Ljava/lang/String;

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    if-eqz p3, :cond_1

    sget-object p2, Ltt/g/p/f/n/y;->k:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/j0;->b:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    sget-object p2, Ltt/g/p/f/n/y;->l:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/j0;->c:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p4, :cond_2

    sget-object p2, Ltt/g/p/f/n/y;->m:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/j0;->d:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    sget-object p2, Ltt/g/p/f/n/y;->n:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/j0;->e:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p5, :cond_3

    sget-object p2, Ltt/g/p/f/n/y;->o:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/j0;->f:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    if-eqz p6, :cond_4

    sget-object p2, Ltt/g/p/f/n/y;->p:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/j0;->g:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    if-eqz p1, :cond_5

    sget-object p1, Ltt/g/p/f/n/y;->q:Ljava/lang/String;

    iget-object p2, p0, Ltt/g/p/f/n/j0;->h:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    if-eqz p7, :cond_6

    const-string p1, "st"

    :try_start_1
    iget-object p2, p0, Ltt/g/p/f/n/j0;->i:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_6
    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ltt/g/p/f/n/j0;->i:Ljava/lang/String;

    return-void
.end method

.method public b()Lorg/json/JSONObject;
    .locals 12

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_2
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_3
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_4
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v10}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_5
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/j0;->j:I

    if-le v1, v2, :cond_7

    sub-int v2, v1, v2

    iget-object v3, p0, Ltt/g/p/f/n/j0;->i:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v2, v3, :cond_6

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_6
    iget-object v2, p0, Ltt/g/p/f/n/j0;->i:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    sget v4, Ltt/g/p/f/n/j0;->j:I

    sub-int/2addr v1, v4

    sub-int/2addr v3, v1

    const/4 v1, 0x0

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/j0;->i:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v9}, Ltt/g/p/f/n/j0;->a(ZZZZZZZ)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_7
    :goto_0
    return-object v0
.end method
