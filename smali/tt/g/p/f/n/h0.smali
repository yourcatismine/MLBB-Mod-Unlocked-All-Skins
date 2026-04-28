.class public Ltt/g/p/f/n/h0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Ltt/g/p/f/n/i0;


# annotations
.annotation runtime Lcom/bytedance/JProtect;
.end annotation


# static fields
.field private static m:I = 0x7d0

.field private static n:Ljava/lang/String;

.field private static o:Ljava/lang/String;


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

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Ltt/g/p/f/n/x;->a:Ljava/lang/String;

    sput-object v0, Ltt/g/p/f/n/h0;->n:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->b:Ljava/lang/String;

    sput-object v0, Ltt/g/p/f/n/h0;->o:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->b:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->e:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->f:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->g:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->h:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->i:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->j:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->k:Ljava/lang/String;

    iput-object v0, p0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    return-void
.end method

.method protected static a(Landroid/content/Intent;)Ltt/g/p/f/n/h0;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_3

    :try_start_0
    sget-object v0, Ltt/g/p/f/n/x;->s:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Ltt/g/p/f/n/h0;->n:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ltt/g/p/f/n/h0;

    invoke-direct {v0}, Ltt/g/p/f/n/h0;-><init>()V

    sget-object v1, Ltt/g/p/f/n/h0;->n:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object p0, v0, Ltt/g/p/f/n/h0;->k:Ljava/lang/String;

    invoke-static {v1}, Ltt/g/p/f/n/h0;->d(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    sget-object v1, Ltt/g/p/f/n/x;->e:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, ""

    if-eqz v1, :cond_0

    :try_start_1
    sget-object v1, Ltt/g/p/f/n/x;->e:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iput-object v1, v0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/x;->h:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Ltt/g/p/f/n/x;->h:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    iput-object v1, v0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/x;->f:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Ltt/g/p/f/n/x;->f:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    :cond_2
    iput-object v2, v0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    invoke-static {v2}, Ltt/g/p/f/n/o0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/x;->t:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Ltt/g/p/f/n/x;->t:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ltt/g/p/f/n/h0;->a(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-direct {v0}, Ltt/g/p/f/n/h0;->c()Ltt/g/p/f/n/h0;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Intent;Ljava/lang/String;)Ltt/g/p/f/n/h0;
    .locals 1

    invoke-static {p0}, Ltt/g/p/f/n/h0;->a(Landroid/content/Intent;)Ltt/g/p/f/n/h0;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ltt/g/p/f/n/h0;->b(Landroid/content/Intent;)Ltt/g/p/f/n/h0;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ltt/g/p/f/n/h0;->c(Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ltt/g/p/f/n/h0;
    .locals 1

    new-instance v0, Ltt/g/p/f/n/h0;

    invoke-direct {v0}, Ltt/g/p/f/n/h0;-><init>()V

    iput-object p0, v0, Ltt/g/p/f/n/h0;->k:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ltt/g/p/f/n/h0;->b(Ljava/lang/String;)Z

    iput-object p1, v0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    invoke-direct {v0}, Ltt/g/p/f/n/h0;->c()Ltt/g/p/f/n/h0;

    move-result-object p0

    return-object p0
.end method

.method protected static b(Landroid/content/Intent;)Ltt/g/p/f/n/h0;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Ltt/g/p/f/n/h0;->o:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ltt/g/p/f/n/h0;

    invoke-direct {v0}, Ltt/g/p/f/n/h0;-><init>()V

    iput-object p0, v0, Ltt/g/p/f/n/h0;->k:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/h0;->o:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ltt/g/p/f/n/h0;->d(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    sget-object v1, Ltt/g/p/f/n/x;->p:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Ltt/g/p/f/n/x;->p:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    iput-object v1, v0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    sget-object v1, Ltt/g/p/f/n/x;->q:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Ltt/g/p/f/n/x;->q:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sget-object v1, Ltt/g/p/f/n/x;->r:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ltt/g/p/f/n/h0;->b(Ljava/lang/String;)Z

    invoke-direct {v0}, Ltt/g/p/f/n/h0;->c()Ltt/g/p/f/n/h0;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private c()Ltt/g/p/f/n/h0;
    .locals 2

    iget-object v0, p0, Ltt/g/p/f/n/h0;->e:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    iput-object v0, p0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    if-nez v0, :cond_1

    move-object v0, v1

    :cond_1
    iput-object v0, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->j:Ljava/lang/String;

    if-nez v0, :cond_2

    move-object v0, v1

    :cond_2
    iput-object v0, p0, Ltt/g/p/f/n/h0;->j:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Ltt/g/p/f/n/o0;->a()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->h:Ljava/lang/String;

    if-nez v0, :cond_4

    move-object v0, v1

    :cond_4
    iput-object v0, p0, Ltt/g/p/f/n/h0;->h:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->i:Ljava/lang/String;

    if-nez v0, :cond_5

    move-object v0, v1

    :cond_5
    iput-object v0, p0, Ltt/g/p/f/n/h0;->i:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->b:Ljava/lang/String;

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iput-object v0, p0, Ltt/g/p/f/n/h0;->b:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->f:Ljava/lang/String;

    if-nez v0, :cond_7

    move-object v0, v1

    :cond_7
    iput-object v0, p0, Ltt/g/p/f/n/h0;->f:Ljava/lang/String;

    iget-object v0, p0, Ltt/g/p/f/n/h0;->g:Ljava/lang/String;

    if-nez v0, :cond_8

    goto :goto_1

    :cond_8
    move-object v1, v0

    :goto_1
    iput-object v1, p0, Ltt/g/p/f/n/h0;->g:Ljava/lang/String;

    return-object p0

    :cond_9
    const-string v0, "null"

    iput-object v0, p0, Ltt/g/p/f/n/h0;->e:Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method

.method protected static d(Ljava/lang/String;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :try_start_0
    const-string v1, "[&]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    const-string v5, "[=]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    aget-object v5, v4, v2

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-static {v4}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected a(ZZZZZ)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    sget-object v1, Ltt/g/p/f/n/x;->i:Ljava/lang/String;

    iget-object v2, p0, Ltt/g/p/f/n/h0;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Ltt/g/p/f/n/x;->e:Ljava/lang/String;

    iget-object v2, p0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Ltt/g/p/f/n/x;->f:Ljava/lang/String;

    iget-object v2, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Ltt/g/p/f/n/x;->g:Ljava/lang/String;

    iget-object v2, p0, Ltt/g/p/f/n/h0;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_0

    sget-object p2, Ltt/g/p/f/n/x;->h:Ljava/lang/String;

    iget-object v1, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    sget-object p2, Ltt/g/p/f/n/x;->j:Ljava/lang/String;

    iget-object v1, p0, Ltt/g/p/f/n/h0;->f:Ljava/lang/String;

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object p2, Ltt/g/p/f/n/x;->k:Ljava/lang/String;

    iget-object v1, p0, Ltt/g/p/f/n/h0;->g:Ljava/lang/String;

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p3, :cond_1

    sget-object p2, Ltt/g/p/f/n/x;->l:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/h0;->h:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    if-eqz p4, :cond_2

    sget-object p2, Ltt/g/p/f/n/x;->m:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/h0;->i:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    sget-object p2, Ltt/g/p/f/n/x;->n:Ljava/lang/String;

    iget-object p3, p0, Ltt/g/p/f/n/h0;->j:Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_3

    sget-object p1, Ltt/g/p/f/n/x;->o:Ljava/lang/String;

    iget-object p2, p0, Ltt/g/p/f/n/h0;->k:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    if-eqz p5, :cond_4

    const-string p1, "st"

    :try_start_1
    iget-object p2, p0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_4
    return-object v0
.end method

.method protected a(Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sget-object p1, Ltt/g/p/f/n/x;->i:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Ltt/g/p/f/n/x;->i:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltt/g/p/f/n/h0;->e:Ljava/lang/String;

    :cond_0
    sget-object p1, Ltt/g/p/f/n/x;->v:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Ltt/g/p/f/n/x;->v:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltt/g/p/f/n/h0;->j:Ljava/lang/String;

    :cond_1
    sget-object p1, Ltt/g/p/f/n/x;->l:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Ltt/g/p/f/n/x;->l:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltt/g/p/f/n/h0;->h:Ljava/lang/String;

    :cond_2
    sget-object p1, Ltt/g/p/f/n/x;->m:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Ltt/g/p/f/n/x;->m:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltt/g/p/f/n/h0;->i:Ljava/lang/String;

    :cond_3
    sget-object p1, Ltt/g/p/f/n/x;->k:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Ltt/g/p/f/n/x;->k:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltt/g/p/f/n/h0;->g:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public b()Lorg/json/JSONObject;
    .locals 10

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/h0;->m:I

    if-le v1, v2, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/h0;->m:I

    if-le v1, v2, :cond_1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/h0;->m:I

    if-le v1, v2, :cond_2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_2
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/h0;->m:I

    if-le v1, v2, :cond_3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    :cond_3
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Ltt/g/p/f/n/h0;->m:I

    if-le v1, v2, :cond_5

    sub-int v2, v1, v2

    iget-object v3, p0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-le v2, v3, :cond_4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_4
    iget-object v2, p0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    sget v4, Ltt/g/p/f/n/h0;->m:I

    sub-int/2addr v1, v4

    sub-int/2addr v3, v1

    const/4 v1, 0x0

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Ltt/g/p/f/n/h0;->a(ZZZZZ)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_0
    return-object v0
.end method

.method protected b(Ljava/lang/String;)Z
    .locals 3

    :try_start_0
    invoke-static {p1}, Ltt/g/p/f/n/h0;->d(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    sget-object v0, Ltt/g/p/f/n/x;->e:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "\""

    const-string v2, ""

    if-eqz v0, :cond_0

    :try_start_1
    sget-object v0, Ltt/g/p/f/n/x;->e:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Ltt/g/p/f/n/h0;->a:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->h:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Ltt/g/p/f/n/x;->h:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v2

    :goto_1
    iput-object v0, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->f:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Ltt/g/p/f/n/x;->f:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, v2

    :goto_2
    iput-object v0, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    invoke-static {v0}, Ltt/g/p/f/n/o0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltt/g/p/f/n/h0;->c:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->t:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Ltt/g/p/f/n/x;->t:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ltt/g/p/f/n/h0;->a(Ljava/lang/String;)Z

    goto/16 :goto_9

    :cond_3
    sget-object v0, Ltt/g/p/f/n/x;->u:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Ltt/g/p/f/n/x;->u:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    move-object v0, v2

    :goto_3
    iput-object v0, p0, Ltt/g/p/f/n/h0;->b:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->i:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Ltt/g/p/f/n/x;->i:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    move-object v0, v2

    :goto_4
    iput-object v0, p0, Ltt/g/p/f/n/h0;->e:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->j:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Ltt/g/p/f/n/x;->j:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_6
    move-object v0, v2

    :goto_5
    iput-object v0, p0, Ltt/g/p/f/n/h0;->f:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->l:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Ltt/g/p/f/n/x;->l:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_7
    move-object v0, v2

    :goto_6
    iput-object v0, p0, Ltt/g/p/f/n/h0;->h:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->m:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Ltt/g/p/f/n/x;->m:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_8
    move-object v0, v2

    :goto_7
    iput-object v0, p0, Ltt/g/p/f/n/h0;->i:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->n:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Ltt/g/p/f/n/x;->n:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_9
    move-object v0, v2

    :goto_8
    iput-object v0, p0, Ltt/g/p/f/n/h0;->j:Ljava/lang/String;

    sget-object v0, Ltt/g/p/f/n/x;->k:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Ltt/g/p/f/n/x;->k:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    :cond_a
    iput-object v2, p0, Ltt/g/p/f/n/h0;->g:Ljava/lang/String;

    :goto_9
    iget-object p1, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;

    invoke-static {p1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltt/g/p/f/n/h0;->d:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    const/4 p1, 0x0

    return p1
.end method

.method public c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ltt/g/p/f/n/h0;->l:Ljava/lang/String;

    return-void
.end method
