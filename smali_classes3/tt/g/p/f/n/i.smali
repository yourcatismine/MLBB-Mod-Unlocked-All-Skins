.class public Ltt/g/p/f/n/i;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static a()I
    .locals 1

    const/16 v0, 0x3a98

    return v0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;)Ltt/g/p/f/n/g;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ltt/g/p/f/n/g;"
        }
    .end annotation

    new-instance v6, Ltt/g/p/f/n/g;

    invoke-direct {v6}, Ltt/g/p/f/n/g;-><init>()V

    if-eqz p3, :cond_0

    invoke-virtual {v6, p1, p3, p2, p5}, Ltt/g/p/f/n/g;->a(Ljava/lang/String;[BLjava/util/Map;Ljava/util/Map;)V

    goto :goto_0

    :cond_0
    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Ltt/g/p/f/n/g;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    :goto_0
    return-object v6
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;Ltt/g/p/f/n/f;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ltt/g/p/f/n/f;",
            ")V"
        }
    .end annotation

    if-nez p6, :cond_0

    new-instance p6, Ltt/g/p/f/n/i$a;

    invoke-direct {p6}, Ltt/g/p/f/n/i$a;-><init>()V

    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p5}, Ltt/g/p/f/n/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;)Ltt/g/p/f/n/g;

    move-result-object p0

    new-instance p1, Ltt/g/p/f/n/e;

    invoke-direct {p1, p0, p6}, Ltt/g/p/f/n/e;-><init>(Ltt/g/p/f/n/g;Ltt/g/p/f/n/f;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-interface {p6, p0}, Ltt/g/p/f/n/f;->a(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method

.method public static b()I
    .locals 1

    const/16 v0, 0x3a98

    return v0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;)Ltt/g/p/f/n/h;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ltt/g/p/f/n/h;"
        }
    .end annotation

    invoke-static/range {p0 .. p5}, Ltt/g/p/f/n/i;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[BLjava/util/Map;Ljava/util/Map;)Ltt/g/p/f/n/g;

    move-result-object p0

    invoke-virtual {p0}, Ltt/g/p/f/n/g;->f()V

    invoke-virtual {p0}, Ltt/g/p/f/n/g;->c()Ltt/g/p/f/n/h;

    move-result-object p0

    return-object p0
.end method
