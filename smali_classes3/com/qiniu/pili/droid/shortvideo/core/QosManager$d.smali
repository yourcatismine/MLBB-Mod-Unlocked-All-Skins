.class Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;
.super Ljava/lang/Object;
.source "QosManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/QosManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field private a:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

.field final synthetic b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;


# direct methods
.method constructor <init>(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;)V
    .locals 0

    iput-object p1, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->c()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/qiniu/droid/shortvideo/u/h;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    iget-object v1, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    invoke-static {v0, v1}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->a(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    :try_start_1
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://sdk-dau.cn-shanghai.log.aliyuncs.com/logstores/deal_data/track"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v3, "POST"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string/jumbo v3, "x-log-apiversion"

    const-string v4, "0.6.0"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v3, "x-log-bodyrawsize"

    const-string v4, "1234"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Ljava/io/PrintWriter;

    new-instance v4, Ljava/io/BufferedOutputStream;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v3, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/PrintWriter;->flush()V

    invoke-virtual {v3}, Ljava/io/PrintWriter;->close()V

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const/16 v0, 0xc8

    if-ne v1, v0, :cond_4

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->b(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    sget-object v1, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;->a:Lcom/qiniu/pili/droid/shortvideo/core/QosManager$b;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->c(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->c(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->d(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->d(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->e(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->e(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->f(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/u/k;->a(J)J

    move-result-wide v1

    const-string v3, "last_report_method"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->f(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->g(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->g(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->f(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/qiniu/droid/shortvideo/u/k;->a(J)J

    move-result-wide v1

    const-string v3, "last_report_config"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/qiniu/pili/droid/shortvideo/core/QosManager$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/QosManager;

    invoke-static {v0}, Lcom/qiniu/pili/droid/shortvideo/core/QosManager;->f(Lcom/qiniu/pili/droid/shortvideo/core/QosManager;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    :goto_2
    return-void
.end method
