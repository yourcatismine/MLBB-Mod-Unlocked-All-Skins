.class public Lcom/bytedance/gameprotect/k;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static a(JLjava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/gameprotect/e;->a()Lcom/bytedance/gameprotect/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/gameprotect/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/bytedance/gameprotect/l;->a(JLjava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v6, Lcom/bytedance/gameprotect/k$a;

    invoke-direct {v6, p0, p1}, Lcom/bytedance/gameprotect/k$a;-><init>(J)V

    const-string v0, "GET"

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p2

    move-object v2, p3

    move-object v5, p4

    invoke-static/range {v0 .. v6}, Ltt/g/p/f/n/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;Ltt/g/p/f/n/f;)V

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static a(JLjava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/gameprotect/e;->a()Lcom/bytedance/gameprotect/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/gameprotect/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static/range {p0 .. p5}, Lcom/bytedance/gameprotect/l;->a(JLjava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v6, Lcom/bytedance/gameprotect/k$b;

    invoke-direct {v6, p0, p1}, Lcom/bytedance/gameprotect/k$b;-><init>(J)V

    const-string v0, "POST"

    const/4 v4, 0x0

    move-object v1, p2

    move-object v2, p4

    move-object v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v6}, Ltt/g/p/f/n/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;Ltt/g/p/f/n/f;)V

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/gameprotect/e;->a()Lcom/bytedance/gameprotect/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/gameprotect/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    invoke-static {v0, v1, p0, p1, p2}, Lcom/bytedance/gameprotect/l;->a(JLjava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    :try_start_0
    const-string v0, "GET"

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    invoke-static/range {v0 .. v5}, Ltt/g/p/f/n/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;)Ltt/g/p/f/n/h;

    move-result-object p0

    invoke-virtual {p0}, Ltt/g/p/f/n/h;->b()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, "Exception occurred"

    return-object p0
.end method

.method public static a(Ljava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/gameprotect/e;->a()Lcom/bytedance/gameprotect/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/gameprotect/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v1, -0x1

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/bytedance/gameprotect/l;->a(JLjava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    :try_start_0
    const-string v0, "POST"

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Ltt/g/p/f/n/i;->b(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;)Ltt/g/p/f/n/h;

    move-result-object p0

    invoke-virtual {p0}, Ltt/g/p/f/n/h;->b()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const-string p0, "Exception occurred"

    return-object p0
.end method
