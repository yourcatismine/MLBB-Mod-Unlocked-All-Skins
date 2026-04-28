.class Lcom/bytedance/apm6/consumer/slardar/send/b;
.super Ljava/lang/Object;
.source "DropDataMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/consumer/slardar/send/b$b;,
        Lcom/bytedance/apm6/consumer/slardar/send/b$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "drop_data_count"

.field private static final b:Ljava/lang/String; = "drop_data_bytes"

.field private static final c:Ljava/lang/String; = "x-tt-logid"

.field private static final d:Ljava/lang/String; = "timestamp"

.field private static final e:Ljava/lang/String; = "drop_timestamp"

.field private static final f:Ljava/lang/String; = "drop_reason"

.field private static final g:Ljava/lang/String; = "server_drop_data"

.field private static final h:Ljava/lang/String; = "log_type"

.field private static final i:Ljava/lang/String; = "drop_message"

.field private static final j:Ljava/lang/String; = "drop_data_items"

.field private static final k:I = 0xa


# instance fields
.field private l:Landroid/content/SharedPreferences;

.field private m:Lorg/json/JSONArray;

.field private volatile n:Z

.field private o:Ljava/lang/String;

.field private p:J


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    return-void
.end method

.method static a()Lcom/bytedance/apm6/consumer/slardar/send/b;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/b$a;->a()Lcom/bytedance/apm6/consumer/slardar/send/b;

    move-result-object v0

    return-object v0
.end method

.method private declared-synchronized c()V
    .locals 4

    const-string v0, "_drop_message"

    monitor-enter p0

    :try_start_0
    iget-boolean v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->n:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    iput-boolean v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->n:Z

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->l:Landroid/content/SharedPreferences;

    const-string v1, "drop_data_items"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    :try_start_2
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->p:J

    return-void
.end method

.method a(JJJLcom/bytedance/apm6/consumer/slardar/send/b$b;)V
    .locals 4

    const-string v0, "monitorDropLog:"

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/b;->c()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "log_type"

    const-string v3, "server_drop_data"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "timestamp"

    invoke-virtual {v1, v2, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p5, "drop_data_count"

    invoke-virtual {v1, p5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "drop_data_bytes"

    invoke-virtual {v1, p1, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-object p1, Lcom/bytedance/apm6/consumer/slardar/send/b$b;->SERVER_DROP:Lcom/bytedance/apm6/consumer/slardar/send/b$b;

    if-ne p7, p1, :cond_0

    const-string/jumbo p1, "x-tt-logid"

    iget-object p2, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->o:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "drop_timestamp"

    iget-wide p2, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->p:J

    invoke-virtual {v1, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_0
    if-eqz p7, :cond_1

    const-string p1, "drop_reason"

    invoke-virtual {v1, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {p3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->l:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "drop_data_items"

    iget-object p3, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {p3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object p2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->o:Ljava/lang/String;

    return-void
.end method

.method b()Lorg/json/JSONArray;
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/send/b;->c()V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    iget-object v3, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    iput-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->l:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/send/b;->m:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drop_data_items"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-object v0
.end method
