.class public LHexValueProcessor;
.super Ljava/lang/Object;
.source "HexValueProcessor.java"


# instance fields
.field private hexValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Ljava/lang/String;)V
    .locals 17

    .prologue
    .line 9
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v8, v1

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 10
    move-object v8, v1

    new-instance v9, Ljava/util/ArrayList;

    move-object v14, v9

    move-object v9, v14

    move-object v10, v14

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iput-object v9, v8, LHexValueProcessor;->hexValues:Ljava/util/List;

    .line 11
    move-object v8, v2

    move-object v4, v8

    const/4 v8, 0x0

    move v5, v8

    .line 12
    :goto_0
    move v8, v5

    move-object v9, v4

    array-length v9, v9

    if-lt v8, v9, :cond_0

    return-void

    .line 11
    :cond_0
    move-object v8, v4

    move v9, v5

    aget-object v8, v8, v9

    move-object v6, v8

    .line 12
    move-object v8, v1

    iget-object v8, v8, LHexValueProcessor;->hexValues:Ljava/util/List;

    move-object v9, v6

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9

    new-instance v11, Ljava/lang/Long;

    move-wide v14, v9

    move-object/from16 v16, v11

    move-object/from16 v9, v16

    move-wide v10, v14

    move-object/from16 v12, v16

    move-wide v14, v10

    move-object/from16 v16, v12

    move-object/from16 v10, v16

    move-wide v11, v14

    move-object/from16 v13, v16

    invoke-direct {v10, v11, v12}, Ljava/lang/Long;-><init>(J)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_0
.end method


# virtual methods
.method public getHexValues()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .prologue
    .line 17
    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, LHexValueProcessor;->hexValues:Ljava/util/List;

    move-object v0, v2

    return-object v0
.end method

.method public performOperation()V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    return-void
.end method

.method public printHexValues()V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 21
    move-object v0, p0

    move-object v6, v0

    iget-object v6, v6, LHexValueProcessor;->hexValues:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v2, v6

    .line 22
    :goto_0
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_0

    return-void

    .line 21
    :cond_0
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    move-object v4, v6

    .line 22
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "0x%016X"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    const/4 v10, 0x0

    move-object v11, v4

    aput-object v11, v9, v10

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method
