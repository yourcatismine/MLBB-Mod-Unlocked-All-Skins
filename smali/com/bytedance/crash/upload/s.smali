.class public Lcom/bytedance/crash/upload/s;
.super Ljava/lang/Object;
.source "NetState.java"


# static fields
.field static final a:Ljava/lang/String; = "aid"

.field static final b:Ljava/lang/String; = "path"

.field static final c:Ljava/lang/String; = "update_time"

.field static final d:Ljava/lang/String; = "update_time_format"

.field static final e:Ljava/lang/String; = "strategy"

.field static final f:Ljava/lang/String; = "alog_strategy"

.field static final g:Ljava/lang/String; = "retreatCount"

.field static final h:Ljava/lang/String; = "redirect"


# instance fields
.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:J

.field private m:Ljava/lang/String;

.field private n:I

.field private o:I

.field private p:I

.field private q:J

.field private r:Ljava/lang/String;

.field private s:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/crash/upload/s;->n:I

    iput p1, p0, Lcom/bytedance/crash/upload/s;->o:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/crash/upload/s;->l:J

    const-string p2, ""

    iput-object p2, p0, Lcom/bytedance/crash/upload/s;->m:Ljava/lang/String;

    iput p1, p0, Lcom/bytedance/crash/upload/s;->p:I

    iput-wide v0, p0, Lcom/bytedance/crash/upload/s;->q:J

    iput-object p2, p0, Lcom/bytedance/crash/upload/s;->r:Ljava/lang/String;

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    iget-object p2, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/upload/s;->i:Ljava/lang/String;

    :try_start_0
    iget-object p1, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string p2, "aid"

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string p2, "path"

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    const-string v0, "aid"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    const-string v0, "path"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    const-string v0, "strategy"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/upload/s;->n:I

    const-string v0, "alog_strategy"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/upload/s;->o:I

    const-string v0, "update_time"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/crash/upload/s;->l:J

    const-string v0, "update_time_format"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/s;->m:Ljava/lang/String;

    const-string v0, "retreatCount"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/crash/upload/s;->p:I

    const-string v0, "redirect"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/s;->r:Ljava/lang/String;

    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/upload/s;->i:Ljava/lang/String;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "json can\'t be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 7

    const-string v0, "update_time_format"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v3, "aid"

    iget-object v4, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v3, "path"

    iget-object v4, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v3, "update_time"

    iget-wide v4, p0, Lcom/bytedance/crash/upload/s;->l:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/crash/util/e;->a()Ljava/text/DateFormat;

    move-result-object v3

    new-instance v4, Ljava/util/Date;

    iget-wide v5, p0, Lcom/bytedance/crash/upload/s;->l:J

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_2
    iget-object v2, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v3, ""

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v2, "strategy"

    iget v3, p0, Lcom/bytedance/crash/upload/s;->n:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v2, "alog_strategy"

    iget v3, p0, Lcom/bytedance/crash/upload/s;->o:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v2, "retreatCount"

    iget v3, p0, Lcom/bytedance/crash/upload/s;->p:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    const-string v2, "redirect"

    iget-object v3, p0, Lcom/bytedance/crash/upload/s;->r:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->i:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/crash/upload/s;->s:Lorg/json/JSONObject;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-object v1
.end method

.method public a(I)V
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/bytedance/crash/upload/s;->n:I

    if-eq p1, v1, :cond_1

    iput v0, p0, Lcom/bytedance/crash/upload/s;->p:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/bytedance/crash/upload/s;->p:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/bytedance/crash/upload/s;->p:I

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/crash/upload/s;->p:I

    :goto_1
    iput p1, p0, Lcom/bytedance/crash/upload/s;->n:I

    return-void
.end method

.method public a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/upload/s;->q:J

    return-void
.end method

.method public b()I
    .locals 2

    iget v0, p0, Lcom/bytedance/crash/upload/s;->n:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/crash/upload/s;->p:I

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/crash/upload/s;->o:I

    return-void
.end method

.method public b(J)V
    .locals 2

    iput-wide p1, p0, Lcom/bytedance/crash/upload/s;->l:J

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/e;->a()Ljava/text/DateFormat;

    move-result-object p1

    new-instance p2, Ljava/util/Date;

    iget-wide v0, p0, Lcom/bytedance/crash/upload/s;->l:J

    invoke-direct {p2, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, p2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/upload/s;->m:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/upload/s;->n:I

    return v0
.end method

.method public d()I
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/upload/s;->o:I

    return v0
.end method

.method public e()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/upload/s;->q:J

    return-wide v0
.end method

.method public f()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/upload/s;->l:J

    return-wide v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->j:Ljava/lang/String;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/s;->k:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/s;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/bytedance/crash/upload/s;->n:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/bytedance/crash/upload/s;->o:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/bytedance/crash/upload/s;->p:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/crash/upload/s;->q:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
