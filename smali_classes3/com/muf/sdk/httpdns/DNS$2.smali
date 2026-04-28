.class Lcom/muf/sdk/httpdns/DNS$2;
.super Ljava/lang/Object;
.source "DNS.java"

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/httpdns/DNS;->getCacheTtlChanger()Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changeCacheTtl(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;I)I
    .locals 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {}, Lcom/muf/sdk/httpdns/DNS;->access$0()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "DNS"

    const-string p2, "getCacheTtlChanger, host is null or empty"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p3

    :cond_1
    invoke-static {}, Lcom/muf/sdk/httpdns/DNS;->access$1()Ljava/util/Map;

    move-result-object p2

    monitor-enter p2

    :try_start_0
    invoke-static {}, Lcom/muf/sdk/httpdns/DNS;->access$1()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/muf/sdk/httpdns/DNS;->access$1()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_2

    const/4 p3, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    move v0, p3

    const/4 p3, 0x0

    :goto_0
    invoke-static {}, Lcom/muf/sdk/httpdns/DNS;->access$0()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_4

    :try_start_1
    const-string v1, "DNS"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getCacheTtlChanger, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_3

    const-string/jumbo p3, "set "

    goto :goto_1

    :cond_3
    const-string p3, "default "

    :goto_1
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " host:"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "ttl:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_4
    :try_start_2
    monitor-exit p2

    return v0

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
