.class Lcom/bytedance/framwork/core/sdkmonitor/f$a;
.super Ljava/lang/Object;
.source "JsonUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/framwork/core/sdkmonitor/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;
    }
.end annotation


# instance fields
.field final a:Ljava/io/Writer;

.field private final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b:Ljava/util/List;

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    return-void
.end method

.method private a()Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    return-object v0
.end method

.method private a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_4

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xc

    if-eq v4, v5, :cond_3

    const/16 v5, 0xd

    if-eq v4, v5, :cond_2

    const/16 v5, 0x22

    const/16 v6, 0x5c

    if-eq v4, v5, :cond_1

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_1

    if-eq v4, v6, :cond_1

    packed-switch v4, :pswitch_data_0

    const/16 v5, 0x1f

    if-gt v4, v5, :cond_0

    iget-object v5, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v2

    const-string v4, "\\u%04x"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    iget-object v5, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-virtual {v5, v4}, Ljava/io/Writer;->write(I)V

    goto :goto_1

    :pswitch_0
    iget-object v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v5, "\\n"

    invoke-virtual {v4, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_1
    iget-object v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v5, "\\t"

    invoke-virtual {v4, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :pswitch_2
    iget-object v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v5, "\\b"

    invoke-virtual {v4, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-virtual {v5, v6}, Ljava/io/Writer;->write(I)V

    iget-object v5, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-virtual {v5, v4}, Ljava/io/Writer;->write(I)V

    goto :goto_1

    :cond_2
    iget-object v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v5, "\\r"

    invoke-virtual {v4, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    iget-object v4, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v5, "\\f"

    invoke-virtual {v4, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private a(Lorg/json/JSONArray;)V
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->array()Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->value(Ljava/lang/Object;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->endArray()Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->object()Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->key(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->value(Ljava/lang/Object;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->endObject()Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    return-void
.end method

.method private b()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a()Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    move-result-object v0

    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    if-ne v0, v1, :cond_1

    :goto_0
    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->DANGLING_KEY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;)V

    return-void

    :cond_1
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "Nesting problem"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private c()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a()Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    move-result-object v0

    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;)V

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(I)V

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->DANGLING_KEY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    invoke-direct {p0, v0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;)V

    goto :goto_0

    :cond_3
    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NULL:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    if-ne v0, v1, :cond_4

    :goto_0
    return-void

    :cond_4
    new-instance v0, Lorg/json/JSONException;

    const-string v1, "Nesting problem"

    invoke-direct {v0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static writeTo(Lorg/json/JSONArray;Ljava/io/Writer;)V
    .locals 1

    new-instance v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    invoke-direct {v0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;-><init>(Ljava/io/Writer;)V

    invoke-direct {v0, p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lorg/json/JSONArray;)V

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    return-void
.end method

.method public static writeTo(Lorg/json/JSONObject;Ljava/io/Writer;)V
    .locals 1

    new-instance v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    invoke-direct {v0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;-><init>(Ljava/io/Writer;)V

    invoke-direct {v0, p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lorg/json/JSONObject;)V

    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    return-void
.end method


# virtual methods
.method a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a()Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-virtual {p1, p3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p0
.end method

.method a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->c()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p0
.end method

.method public array()Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 2

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v1, "["

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    move-result-object v0

    return-object v0
.end method

.method public endArray()Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 3

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_ARRAY:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string v2, "]"

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    move-result-object v0

    return-object v0
.end method

.method public endObject()Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 3

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    sget-object v1, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->NONEMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string/jumbo v2, "}"

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    move-result-object v0

    return-object v0
.end method

.method public key(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->b()V

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Ljava/lang/String;)V

    return-object p0
.end method

.method public object()Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 2

    sget-object v0, Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;->EMPTY_OBJECT:Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;

    const-string/jumbo v1, "{"

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lcom/bytedance/framwork/core/sdkmonitor/f$a$a;Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public value(D)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->c()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-static {p1}, Lorg/json/JSONObject;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p0
.end method

.method public value(J)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->c()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p0
.end method

.method public value(Ljava/lang/Object;)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 1

    instance-of v0, p1, Lorg/json/JSONArray;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/json/JSONArray;

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lorg/json/JSONArray;)V

    return-object p0

    :cond_0
    instance-of v0, p1, Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    check-cast p1, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Lorg/json/JSONObject;)V

    return-object p0

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->c()V

    if-eqz p1, :cond_5

    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    check-cast p1, Ljava/lang/Number;

    invoke-static {p1}, Lorg/json/JSONObject;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    const-string v0, "null"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_1
    return-object p0
.end method

.method public value(Z)Lcom/bytedance/framwork/core/sdkmonitor/f$a;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->c()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/f$a;->a:Ljava/io/Writer;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object p0
.end method
