.class public Lcom/bytedance/crash/runtime/t;
.super Ljava/lang/Object;
.source "KeyEvent.java"


# static fields
.field public static final a:Ljava/lang/String; = "DST_STRATEGY"

.field public static final b:Ljava/lang/String; = "DST_SYNC_NATIVE_DROP"

.field public static final c:Ljava/lang/String; = "DST_RESTORE"

.field public static final d:Ljava/lang/String; = "DST_CHECK_RESTORE"

.field public static final e:Ljava/lang/String; = "DST_DROP_DATA"

.field public static final f:Ljava/lang/String; = "DST_CHECK_PERMISSION"

.field public static final g:Ljava/lang/String; = "DST_SET_DOMAIN"

.field public static final h:Ljava/lang/String; = "DST_NET_ERROR"


# instance fields
.field private i:J

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/t;->i:J

    iput-object p3, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;

    iput-object p6, p0, Lcom/bytedance/crash/runtime/t;->k:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/crash/runtime/t;->l:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/crash/runtime/t;->m:Ljava/lang/String;

    iput-object p7, p0, Lcom/bytedance/crash/runtime/t;->n:Ljava/lang/String;

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/e;->a()Ljava/text/DateFormat;

    move-result-object p1

    new-instance p2, Ljava/util/Date;

    iget-wide p3, p0, Lcom/bytedance/crash/runtime/t;->i:J

    invoke-direct {p2, p3, p4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, p2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, ""

    iput-object p1, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;

    :goto_0
    invoke-direct {p0}, Lcom/bytedance/crash/runtime/t;->a()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/t;->i:J

    iput-object p1, p0, Lcom/bytedance/crash/runtime/t;->k:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/runtime/t;->l:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/crash/runtime/t;->m:Ljava/lang/String;

    iput-object p4, p0, Lcom/bytedance/crash/runtime/t;->n:Ljava/lang/String;

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/e;->a()Ljava/text/DateFormat;

    move-result-object p1

    new-instance p2, Ljava/util/Date;

    iget-wide p3, p0, Lcom/bytedance/crash/runtime/t;->i:J

    invoke-direct {p2, p3, p4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, p2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, ""

    iput-object p1, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;

    :goto_0
    invoke-direct {p0}, Lcom/bytedance/crash/runtime/t;->a()V

    return-void
.end method

.method private a()V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/t;->i:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/t;->i:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/t;->k:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_1

    iput-object v1, p0, Lcom/bytedance/crash/runtime/t;->k:Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/crash/runtime/t;->l:Ljava/lang/String;

    if-nez v0, :cond_2

    iput-object v1, p0, Lcom/bytedance/crash/runtime/t;->l:Ljava/lang/String;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/crash/runtime/t;->m:Ljava/lang/String;

    if-nez v0, :cond_3

    iput-object v1, p0, Lcom/bytedance/crash/runtime/t;->m:Ljava/lang/String;

    :cond_3
    iget-object v0, p0, Lcom/bytedance/crash/runtime/t;->n:Ljava/lang/String;

    if-nez v0, :cond_4

    iput-object v1, p0, Lcom/bytedance/crash/runtime/t;->n:Ljava/lang/String;

    :cond_4
    iget-object v0, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;

    if-nez v0, :cond_5

    iput-object v1, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;

    :cond_5
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/bytedance/crash/runtime/t;->i:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/t;->j:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/t;->l:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/t;->m:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/crash/runtime/t;->k:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/t;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
