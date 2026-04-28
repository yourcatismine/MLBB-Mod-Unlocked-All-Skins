.class public Lcom/bytedance/apm/alog/c;
.super Ljava/lang/Object;
.source "DefaultAlogUploadStrategy.java"

# interfaces
.implements Lcom/bytedance/apm/alog/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/alog/c$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getUploadAlogFiles(Landroid/content/Context;Ljava/lang/String;JJ)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    cmp-long v1, p3, p5

    if-lez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p2, v2

    invoke-static {v3}, Lcom/bytedance/apm/alog/c$a;->parseLogFile(Ljava/io/File;)Lcom/bytedance/apm/alog/c$a;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/apm/alog/c$a;->isValid(Lcom/bytedance/apm/alog/c$a;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lcom/bytedance/apm/alog/c$a;->a(Lcom/bytedance/apm/alog/c$a;)J

    move-result-wide v4

    cmp-long v6, v4, p5

    if-gtz v6, :cond_3

    invoke-static {v3}, Lcom/bytedance/apm/alog/c$a;->b(Lcom/bytedance/apm/alog/c$a;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v3}, Lcom/bytedance/apm/alog/c$a;->b(Lcom/bytedance/apm/alog/c$a;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/util/PriorityQueue;

    invoke-direct {v5}, Ljava/util/PriorityQueue;-><init>()V

    invoke-virtual {p1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-static {v3}, Lcom/bytedance/apm/alog/c$a;->b(Lcom/bytedance/apm/alog/c$a;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/PriorityQueue;

    invoke-virtual {v4, v3}, Ljava/util/PriorityQueue;->offer(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/PriorityQueue;

    :cond_6
    invoke-virtual {p2}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_5

    invoke-virtual {p2}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/bytedance/apm/alog/c$a;

    invoke-static {p5}, Lcom/bytedance/apm/alog/c$a;->c(Lcom/bytedance/apm/alog/c$a;)Ljava/lang/String;

    move-result-object p6

    invoke-interface {v0, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p5}, Lcom/bytedance/apm/alog/c$a;->a(Lcom/bytedance/apm/alog/c$a;)J

    move-result-wide p5

    cmp-long v1, p5, p3

    if-gez v1, :cond_6

    goto :goto_2

    :cond_7
    :goto_3
    return-object v0
.end method
