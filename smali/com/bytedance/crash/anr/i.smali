.class Lcom/bytedance/crash/anr/i;
.super Ljava/lang/Object;
.source "AnrDataCallbackList.java"


# instance fields
.field final a:[I

.field private final b:Lcom/bytedance/crash/anr/g;

.field private c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private h:Lcom/bytedance/crash/anr/h$a;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/regex/Pattern;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/crash/anr/g;

    invoke-direct {v0}, Lcom/bytedance/crash/anr/g;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->c:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->d:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->e:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->f:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->g:Ljava/util/HashMap;

    new-instance v0, Lcom/bytedance/crash/anr/i$1;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/anr/i$1;-><init>(Lcom/bytedance/crash/anr/i;)V

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->a:[I

    const-string v0, "unknown"

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->i:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->j:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->k:Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static synthetic a(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/anr/i;->c:Ljava/util/HashMap;

    return-object p0
.end method

.method private a(Ljava/lang/String;Lcom/bytedance/crash/anr/h$a;)Z
    .locals 6

    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_3

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getMaxUtmThreadIgnore()Lorg/json/JSONArray;

    move-result-object p2

    if-eqz p2, :cond_0

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    :try_start_0
    iget-object v4, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "npth_inner_default"

    :cond_1
    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    if-nez p2, :cond_2

    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    iput-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    const-string v3, "^main$"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    const-string v3, "^default_npth_thread$"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    const-string v3, "^RenderThread$"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    const-string v3, "^Jit thread pool worker thread.*$"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v3, "max_utm_thread_version"

    invoke-interface {p2, v3, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    iget-object p2, p0, Lcom/bytedance/crash/anr/i;->l:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_4

    return v1

    :cond_5
    return v0
.end method

.method static synthetic b(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/anr/i;->d:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/anr/i;->e:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/anr/i;->f:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic e(Lcom/bytedance/crash/anr/i;)Ljava/util/HashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/anr/i;->g:Ljava/util/HashMap;

    return-object p0
.end method


# virtual methods
.method a()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->e:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/crash/anr/g;->setCurProcessName(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method a(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->c:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    return-void
.end method

.method b()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/g;->getAnrAtribution()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method b(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    return-void
.end method

.method c(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->e:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    return-void
.end method

.method d(Lorg/json/JSONObject;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public endAll()V
    .locals 0

    return-void
.end method

.method public endFindAnrInfo()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "success_end_anrinfo"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public endFindTraceInfo()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "max_utm_thread"

    iget-object v2, p0, Lcom/bytedance/crash/anr/i;->i:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "max_stm_thread"

    iget-object v2, p0, Lcom/bytedance/crash/anr/i;->j:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "max_utm_stm_thread"

    iget-object v2, p0, Lcom/bytedance/crash/anr/i;->k:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "end trace: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/anr/i;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AnrDataCallback"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->a:[I

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v1, 0x1

    aput v2, v0, v1

    aput v2, v0, v2

    const-string v0, "unknown"

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->i:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->j:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/crash/anr/i;->k:Ljava/lang/String;

    return-void
.end method

.method public getTopProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/g;->getTopProcessName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onFindCpuAgo(Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 3

    add-float v0, p3, p4

    const-string v1, "kworker"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->a(Ljava/lang/Float;)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-virtual {p4}, Lcom/bytedance/crash/anr/g;->a()Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    const-string v1, "cpu_kwork"

    invoke-interface {p3, v1, p4}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    goto/16 :goto_0

    :cond_0
    const-string v1, "kswapd"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_kswapd"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->c(Ljava/lang/Float;)V

    goto/16 :goto_0

    :cond_1
    const-string v1, "mmcqd"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_mmcqd"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->b(Ljava/lang/Float;)V

    goto :goto_0

    :cond_2
    const-string v1, "dex2oat"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_dex2oat"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p3, p4, v1}, Lcom/bytedance/crash/anr/g;->a(ILjava/lang/Float;)V

    goto :goto_0

    :cond_3
    const-string v1, "system_server"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_system_server"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->d(Ljava/lang/Float;)V

    goto :goto_0

    :cond_4
    const-string v1, "lmkd"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_lmkd"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->e(Ljava/lang/Float;)V

    goto :goto_0

    :cond_5
    invoke-static {}, Lcom/bytedance/crash/util/b;->getCurProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v2, "cpu_app_total"

    invoke-interface {v1, v2, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object v1, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v2, "cpu_app_user"

    invoke-interface {v1, v2, p3}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "cpu_app_kernel"

    invoke-interface {p3, v1, p4}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    :cond_6
    :goto_0
    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p2, p1, p4}, Lcom/bytedance/crash/anr/g;->c(Ljava/lang/String;ILjava/lang/Float;)V

    return-void
.end method

.method public onFindCpuProcessLater(Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 3

    add-float v0, p3, p4

    const-string v1, "kworker"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->a(Ljava/lang/Float;)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-virtual {p4}, Lcom/bytedance/crash/anr/g;->a()Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    const-string v1, "cpu_kwork"

    invoke-interface {p3, v1, p4}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    goto/16 :goto_0

    :cond_0
    const-string v1, "kswapd"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_kswapd"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->c(Ljava/lang/Float;)V

    goto/16 :goto_0

    :cond_1
    const-string v1, "mmcqd"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_mmcqd"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->b(Ljava/lang/Float;)V

    goto :goto_0

    :cond_2
    const-string v1, "dex2oat"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_dex2oat"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p3, p4, v1}, Lcom/bytedance/crash/anr/g;->a(ILjava/lang/Float;)V

    goto :goto_0

    :cond_3
    const-string v1, "system_server"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_system_server"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->d(Ljava/lang/Float;)V

    goto :goto_0

    :cond_4
    const-string v1, "lmkd"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p4, "cpu_lmkd"

    invoke-interface {p3, p4, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/bytedance/crash/anr/g;->e(Ljava/lang/Float;)V

    goto :goto_0

    :cond_5
    invoke-static {}, Lcom/bytedance/crash/util/b;->getCurProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v2, "cpu_app_total"

    invoke-interface {v1, v2, v0}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object v1, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v2, "cpu_app_user"

    invoke-interface {v1, v2, p3}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "cpu_app_kernel"

    invoke-interface {p3, v1, p4}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    :cond_6
    :goto_0
    iget-object p3, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-virtual {p3, p2, p1, p4}, Lcom/bytedance/crash/anr/g;->a(Ljava/lang/String;ILjava/lang/Float;)V

    return-void
.end method

.method public onFindCpuProcessLater2(Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-float/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-virtual {v0, p2, p1, p3}, Lcom/bytedance/crash/anr/g;->b(Ljava/lang/String;ILjava/lang/Float;)V

    return-void
.end method

.method public onFindCpuThreadLater(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 0

    return-void
.end method

.method public onFindCpuThreadLater2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FF)V
    .locals 0

    return-void
.end method

.method public onFindCpuTotalAgo(FFFFFFFJ)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "anr_has_ago"

    const-string v2, "true"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    add-float v1, p1, p2

    add-float/2addr v1, p3

    add-float/2addr v1, p4

    add-float/2addr v1, p5

    const-string p4, "cpu_total"

    invoke-interface {v0, p4, v1}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p5, "cpu_user"

    invoke-interface {p4, p5, p1}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p5, "cpu_kernel"

    invoke-interface {p4, p5, p2}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p5, "cpu_iowait"

    invoke-interface {p4, p5, p3}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    const-wide/16 p4, 0x0

    cmp-long v0, p8, p4

    if-lez v0, :cond_0

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    long-to-float p5, p8

    div-float p8, p6, p5

    const-string p9, "minor_rate"

    invoke-interface {p4, p9, p8}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p8, "major_rate"

    div-float p5, p7, p5

    invoke-interface {p4, p8, p5}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/anr/g;->a(FFFFF)V

    return-void
.end method

.method public onFindCpuTotalLater(FFFFFFFJ)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    add-float v1, p1, p2

    add-float/2addr v1, p3

    add-float/2addr v1, p4

    add-float/2addr v1, p5

    const-string p4, "cpu_total"

    invoke-interface {v0, p4, v1}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p5, "cpu_user"

    invoke-interface {p4, p5, p1}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p5, "cpu_kernel"

    invoke-interface {p4, p5, p2}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p5, "cpu_iowait"

    invoke-interface {p4, p5, p3}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    const-wide/16 p4, 0x0

    cmp-long v0, p8, p4

    if-lez v0, :cond_0

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    long-to-float p5, p8

    div-float p8, p6, p5

    const-string p9, "minor_rate"

    invoke-interface {p4, p9, p8}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    iget-object p4, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string p8, "major_rate"

    div-float p5, p7, p5

    invoke-interface {p4, p8, p5}, Lcom/bytedance/crash/anr/h$a;->addFeature(Ljava/lang/String;F)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/anr/g;->a(FFFFF)V

    return-void
.end method

.method public onFindCpuTotalLater2(FFFFFFFJ)V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/anr/g;->b(FFFFF)V

    return-void
.end method

.method public onFindInputTimeoutType(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "input_timeout_type"

    invoke-interface {v0, v1, p1}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onFindLoad(FFF)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "load_0"

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "load_1"

    invoke-static {p2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "load_2"

    invoke-static {p3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/crash/anr/g;->a(Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;)V

    return-void
.end method

.method public onFindReason(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "anr_reason"

    invoke-interface {v0, v1, p1}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onFindTag(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    const-string v1, "anr_tag"

    invoke-interface {v0, v1, p1}, Lcom/bytedance/crash/anr/h$a;->addResult(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onFindTraceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;IIIJJJ)V
    .locals 13

    move-object v0, p0

    move-object/from16 v3, p3

    move/from16 v1, p5

    move/from16 v2, p6

    iget-object v4, v0, Lcom/bytedance/crash/anr/i;->h:Lcom/bytedance/crash/anr/h$a;

    invoke-direct {p0, v3, v4}, Lcom/bytedance/crash/anr/i;->a(Ljava/lang/String;Lcom/bytedance/crash/anr/h$a;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v0, Lcom/bytedance/crash/anr/i;->a:[I

    const/4 v5, 0x0

    aget v6, v4, v5

    if-le v1, v6, :cond_0

    aput v1, v4, v5

    iput-object v3, v0, Lcom/bytedance/crash/anr/i;->i:Ljava/lang/String;

    :cond_0
    const/4 v5, 0x1

    aget v6, v4, v5

    if-le v2, v6, :cond_1

    aput v2, v4, v5

    iput-object v3, v0, Lcom/bytedance/crash/anr/i;->j:Ljava/lang/String;

    :cond_1
    add-int v5, v1, v2

    const/4 v6, 0x2

    aget v7, v4, v6

    if-le v5, v7, :cond_2

    aput v5, v4, v6

    iput-object v3, v0, Lcom/bytedance/crash/anr/i;->k:Ljava/lang/String;

    :cond_2
    iget-object v4, v0, Lcom/bytedance/crash/anr/i;->b:Lcom/bytedance/crash/anr/g;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int v6, v1, v2

    move-object v1, v4

    move-object v2, p2

    move-object/from16 v3, p3

    move v4, v5

    move v5, v6

    move/from16 v6, p7

    move-wide/from16 v7, p8

    move-wide/from16 v9, p10

    move-wide/from16 v11, p12

    invoke-virtual/range {v1 .. v12}, Lcom/bytedance/crash/anr/g;->a(Ljava/lang/String;Ljava/lang/String;IIIJJJ)V

    return-void
.end method
