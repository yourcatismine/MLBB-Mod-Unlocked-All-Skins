.class public Lcom/benchmark/port/BXFeatureParamAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "BXFeatureParamAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/TypeAdapter<",
        "Lcom/benchmark/port/BXFeatureParam;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/gson/TypeAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Lcom/google/gson/stream/JsonReader;)Lcom/benchmark/port/BXFeatureParam;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/benchmark/port/BXFeatureParamAdapter;->read(Lcom/google/gson/stream/JsonReader;)Lcom/benchmark/port/BXFeatureParam;

    move-result-object p1

    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Lcom/benchmark/port/BXFeatureParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;

    const-string v0, "key"

    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    iget-object v1, p2, Lcom/benchmark/port/BXFeatureParam;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string/jumbo v0, "value_type"

    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    iget-object v1, p2, Lcom/benchmark/port/BXFeatureParam;->value_type:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-virtual {v1}, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->ordinal()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;

    iget-object v0, p2, Lcom/benchmark/port/BXFeatureParam;->value_type:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    sget-object v1, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    const-string/jumbo v2, "value"

    if-ne v0, v1, :cond_0

    invoke-virtual {p1, v2}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    iget-object p2, p2, Lcom/benchmark/port/BXFeatureParam;->value:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    float-to-double v1, p2

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/stream/JsonWriter;->value(D)Lcom/google/gson/stream/JsonWriter;

    goto :goto_0

    :cond_0
    iget-object v0, p2, Lcom/benchmark/port/BXFeatureParam;->value_type:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    sget-object v1, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->BOOLEAN:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    if-ne v0, v1, :cond_1

    invoke-virtual {p1, v2}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    iget-object p2, p2, Lcom/benchmark/port/BXFeatureParam;->value:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v0, p2}, Lcom/google/gson/stream/JsonWriter;->value(Z)Lcom/google/gson/stream/JsonWriter;

    goto :goto_0

    :cond_1
    iget-object v0, p2, Lcom/benchmark/port/BXFeatureParam;->value_type:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    sget-object v1, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->STRING:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1, v2}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    iget-object p2, p2, Lcom/benchmark/port/BXFeatureParam;->value:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p2}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    :cond_2
    :goto_0
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;

    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p2, Lcom/benchmark/port/BXFeatureParam;

    invoke-virtual {p0, p1, p2}, Lcom/benchmark/port/BXFeatureParamAdapter;->write(Lcom/google/gson/stream/JsonWriter;Lcom/benchmark/port/BXFeatureParam;)V

    return-void
.end method
