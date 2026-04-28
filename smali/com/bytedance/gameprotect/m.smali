.class public Lcom/bytedance/gameprotect/m;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method static varargs a(IJ[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    const-wide/16 v0, -0x1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const-string p0, "Unknown action"

    return-object p0

    :pswitch_1
    invoke-static {}, Lcom/bytedance/gameprotect/c;->b()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/s;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/u;->a(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :pswitch_4
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/u;->b(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :pswitch_5
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/s;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_6
    invoke-static {}, Lcom/bytedance/gameprotect/s;->b()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_7
    invoke-static {}, Lcom/bytedance/gameprotect/s;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_8
    invoke-static {}, Lcom/bytedance/gameprotect/m;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_9
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->d([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_a
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->j([Ljava/lang/Object;)V

    return-object v2

    :pswitch_b
    invoke-static {p1, p2, p3}, Lcom/bytedance/gameprotect/m;->d(J[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_c
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/s;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_d
    invoke-static {}, Ltt/g/p/f/n/u;->a()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_e
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/s;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_f
    sget-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0}, Ltt/g/p/f/n/t;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_10
    invoke-static {p1, p2, p3}, Lcom/bytedance/gameprotect/m;->e(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_11
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->g([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_12
    invoke-static {p1, p2, p3}, Lcom/bytedance/gameprotect/m;->a(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_13
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->i([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_14
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->k([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_15
    invoke-static {}, Lcom/bytedance/gameprotect/p;->a()Lcom/bytedance/gameprotect/p;

    return-object v2

    :pswitch_16
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->a([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_17
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->c([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_18
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->h([Ljava/lang/Object;)V

    return-object v2

    :pswitch_19
    invoke-static {p1, p2, p3}, Lcom/bytedance/gameprotect/m;->c(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1a
    invoke-static {p1, p2, p3}, Lcom/bytedance/gameprotect/m;->b(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1b
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->b([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1c
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->f([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1d
    invoke-static {}, Lcom/bytedance/gameprotect/j;->c()V

    return-object v2

    :pswitch_1e
    invoke-static {v0, v1, p3}, Lcom/bytedance/gameprotect/m;->c(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1f
    invoke-static {v0, v1, p3}, Lcom/bytedance/gameprotect/m;->b(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_20
    invoke-static {p3}, Lcom/bytedance/gameprotect/m;->e([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_21
    const-string p0, "Hello"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static varargs a(J[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    const-string p0, "ok"

    return-object p0
.end method

.method private static a()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {v0}, Ltt/g/p/f/n/s;->f(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static varargs a([Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    array-length v0, p0

    if-nez v0, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/gameprotect/q;->a(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "false"

    goto :goto_0

    :cond_1
    const-string p0, "true"

    :goto_0
    return-object p0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    return-void
.end method

.method private static varargs b(J[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    array-length v0, p2

    const/4 v1, 0x1

    if-lt v0, v1, :cond_4

    array-length v0, p2

    const/4 v2, 0x3

    if-le v0, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/String;

    array-length v2, p2

    const/4 v3, 0x0

    if-le v2, v1, :cond_1

    aget-object v1, p2, v1

    check-cast v1, Ljava/util/Map;

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    array-length v2, p2

    const/4 v4, 0x2

    if-le v2, v4, :cond_2

    aget-object p2, p2, v4

    move-object v3, p2

    check-cast v3, Ljava/util/Map;

    :cond_2
    const-wide/16 v4, -0x1

    cmp-long p2, p0, v4

    if-nez p2, :cond_3

    invoke-static {v0, v1, v3}, Lcom/bytedance/gameprotect/k;->a(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-static {p0, p1, v0, v1, v3}, Lcom/bytedance/gameprotect/k;->a(JLjava/lang/String;Ljava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_1
    const-string p0, "Invalid argument"

    return-object p0
.end method

.method private static varargs b([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    array-length v0, p0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p0, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v1, p0, v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x2

    aget-object p0, p0, v2

    check-cast p0, Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/bytedance/gameprotect/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs c(J[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    array-length v0, p2

    const/4 v1, 0x2

    if-lt v0, v1, :cond_4

    array-length v0, p2

    const/4 v2, 0x4

    if-le v0, v2, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p2, v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    const/4 v0, 0x1

    aget-object v0, p2, v0

    move-object v5, v0

    check-cast v5, [B

    array-length v0, p2

    const/4 v2, 0x0

    if-le v0, v1, :cond_1

    aget-object v0, p2, v1

    check-cast v0, Ljava/util/Map;

    move-object v6, v0

    goto :goto_0

    :cond_1
    move-object v6, v2

    :goto_0
    array-length v0, p2

    const/4 v1, 0x3

    if-le v0, v1, :cond_2

    aget-object p2, p2, v1

    check-cast p2, Ljava/util/Map;

    move-object v7, p2

    goto :goto_1

    :cond_2
    move-object v7, v2

    :goto_1
    const-wide/16 v0, -0x1

    cmp-long p2, p0, v0

    if-nez p2, :cond_3

    invoke-static {v4, v5, v6, v7}, Lcom/bytedance/gameprotect/k;->a(Ljava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    move-wide v2, p0

    invoke-static/range {v2 .. v7}, Lcom/bytedance/gameprotect/k;->a(JLjava/lang/String;[BLjava/util/Map;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_2
    const-string p0, "Invalid argument"

    return-object p0
.end method

.method private static varargs c([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    array-length v0, p0

    if-nez v0, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/gameprotect/a;->a(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p0

    return-object p0
.end method

.method private static varargs d([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    array-length v0, p0

    if-nez v0, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/gameprotect/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs d(J[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    array-length v0, p2

    if-nez v0, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/String;

    sget-object v0, Lcom/bytedance/gameprotect/m;->a:Landroid/content/Context;

    invoke-static {p0, p1, p2, v0}, Ltt/g/p/f/n/s;->a(JLjava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs e(J[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const-wide/16 v0, 0x1

    cmp-long p2, p0, v0

    if-nez p2, :cond_0

    invoke-static {}, Lcom/bytedance/gameprotect/t;->b()Lcom/bytedance/gameprotect/t;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/gameprotect/t;->c()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/16 v0, 0x2

    cmp-long p2, p0, v0

    invoke-static {}, Lcom/bytedance/gameprotect/t;->b()Lcom/bytedance/gameprotect/t;

    move-result-object p0

    if-nez p2, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/gameprotect/t;->d()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/gameprotect/t;->a()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static varargs e([Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    array-length v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs f([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    array-length v0, p0

    if-nez v0, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lcom/bytedance/gameprotect/i;->a(Z)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private static varargs g([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    array-length v0, p0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x4

    aget-object v0, p0, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x5

    aget-object v1, p0, v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x6

    aget-object v2, p0, v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x7

    aget-object v3, p0, v3

    check-cast v3, Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/gameprotect/t;->b()Lcom/bytedance/gameprotect/t;

    move-result-object v4

    const/4 v5, 0x0

    aget-object v5, p0, v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x1

    aget-object v6, p0, v6

    check-cast v6, Ljava/lang/String;

    const/4 v7, 0x2

    aget-object v7, p0, v7

    check-cast v7, Ljava/lang/String;

    const/4 v8, 0x3

    aget-object p0, p0, v8

    move-object v8, p0

    check-cast v8, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    invoke-virtual/range {v4 .. v12}, Lcom/bytedance/gameprotect/t;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "ok"

    return-object p0

    :cond_1
    const-string p0, "fail"

    return-object p0
.end method

.method private static varargs h([Ljava/lang/Object;)V
    .locals 3

    array-length v0, p0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p0, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v1, p0, v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    aget-object p0, p0, v2

    check-cast p0, Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/bytedance/gameprotect/h;->a(IILjava/lang/String;)V

    return-void
.end method

.method private static varargs i([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    const-string p0, "ok"

    return-object p0
.end method

.method private static varargs j([Ljava/lang/Object;)V
    .locals 2

    invoke-static {}, Ltt/g/p/f/n/n;->a()Ltt/g/p/f/n/n;

    move-result-object v0

    const/4 v1, 0x0

    aget-object p0, p0, v1

    check-cast p0, [B

    invoke-virtual {v0, p0}, Ltt/g/p/f/n/n;->a([B)V

    return-void
.end method

.method private static varargs k([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    array-length v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-string p0, "Invalid argument"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/gameprotect/f;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
