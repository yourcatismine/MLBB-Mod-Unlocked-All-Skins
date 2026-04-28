.class public Lorg/jcodec/movtool/MetadataEditorMain;
.super Ljava/lang/Object;
.source "MetadataEditorMain.java"


# static fields
.field private static final FLAG_DROP_ITUNES:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_DROP_KEYED:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_FAST:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_QUERY:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_SET_ITUNES:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_SET_ITUNES_BLOB:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_SET_KEYED:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final TYPENAME_FLOAT:Ljava/lang/String; = "float"

.field private static final TYPENAME_INT:Ljava/lang/String; = "int"

.field private static final TYPENAME_INT2:Ljava/lang/String; = "integer"

.field private static final flags:[Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static strToType:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v1, "set-keyed"

    const-string/jumbo v2, "sk"

    const-string v3, "key1[,type1]=value1:key2[,type2]=value2[,...] Sets the metadata piece into a file."

    invoke-direct {v0, v1, v2, v3}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_SET_KEYED:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v1, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v2, "set-itunes"

    const-string/jumbo v4, "si"

    invoke-direct {v1, v2, v4, v3}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_SET_ITUNES:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v2, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v3, "sib"

    const-string v4, "key[,type]=file Sets the data read from a file into the metadata field \'key\'. If file is not present stdin is read."

    const-string/jumbo v5, "set-itunes-blob"

    invoke-direct {v2, v5, v3, v4}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_SET_ITUNES_BLOB:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v3, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v4, "q"

    const-string v5, "Query the value of one key from the metadata set."

    const-string v6, "query"

    invoke-direct {v3, v6, v4, v5}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_QUERY:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v4, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v5, "Fast edit, will move the header to the end of the file when ther\'s no room to fit it."

    sget-object v6, Lorg/jcodec/common/tools/MainUtils$FlagType;->VOID:Lorg/jcodec/common/tools/MainUtils$FlagType;

    const-string v7, "fast"

    const-string v8, "f"

    invoke-direct {v4, v7, v8, v5, v6}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$FlagType;)V

    sput-object v4, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_FAST:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v5, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v6, "dk"

    const-string v7, "Drop the field(s) from keyed metadata, format: key1,key2,key3,..."

    const-string v8, "drop-keyed"

    invoke-direct {v5, v8, v6, v7}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_DROP_KEYED:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v6, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v7, "di"

    const-string v8, "Drop the field(s) from iTunes metadata, format: key1,key2,key3,..."

    const-string v9, "drop-itunes"

    invoke-direct {v6, v9, v7, v8}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_DROP_ITUNES:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v7, 0x7

    new-array v7, v7, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v8, 0x0

    aput-object v0, v7, v8

    const/4 v0, 0x1

    aput-object v1, v7, v0

    const/4 v1, 0x2

    aput-object v3, v7, v1

    const/4 v3, 0x3

    aput-object v4, v7, v3

    const/4 v3, 0x4

    aput-object v2, v7, v3

    const/4 v2, 0x5

    aput-object v5, v7, v2

    const/4 v2, 0x6

    aput-object v6, v7, v2

    sput-object v7, Lorg/jcodec/movtool/MetadataEditorMain;->flags:[Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    sput-object v2, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const-string/jumbo v3, "utf8"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const-string/jumbo v2, "utf16"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "float"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "int"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const-string v2, "integer"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "jpeg"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const-string v2, "jpg"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "png"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    const/16 v1, 0x1b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bmp"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fourccToString(I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    :try_start_0
    new-array v0, v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance p0, Ljava/lang/String;

    const-string v1, "iso8859-1"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/movtool/MetadataEditorMain;->flags:[Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v0}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/common/tools/MainUtils$Cmd;->argsLength()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    const-string p0, "file name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v1, "metaedit"

    invoke-static {v1, v0, p0}, Lorg/jcodec/common/tools/MainUtils;->printHelpCmdVa(Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;[Ljava/lang/String;)V

    const/4 p0, -0x1

    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void

    :cond_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/jcodec/movtool/MetadataEditor;->createFrom(Ljava/io/File;)Lorg/jcodec/movtool/MetadataEditor;

    move-result-object v0

    sget-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_SET_KEYED:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-static {v3}, Lorg/jcodec/movtool/MetadataEditorMain;->parseMetaSpec(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v4

    if-lez v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    or-int/2addr v4, v1

    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getKeyedMeta()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    sget-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_DROP_KEYED:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v3

    const-string v5, ","

    if-eqz v3, :cond_4

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getKeyedMeta()Ljava/util/Map;

    move-result-object v6

    array-length v7, v3

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v7, :cond_4

    aget-object v9, v3, v8

    invoke-interface {v6, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_3

    const/4 v9, 0x1

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    :goto_3
    or-int/2addr v4, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_4
    sget-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_DROP_ITUNES:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getItunesMeta()Ljava/util/Map;

    move-result-object v6

    array-length v7, v3

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v7, :cond_6

    aget-object v9, v3, v8

    invoke-static {v9}, Lorg/jcodec/movtool/MetadataEditorMain;->stringToFourcc(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_5

    const/4 v9, 0x1

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    :goto_5
    or-int/2addr v4, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_6
    sget-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_SET_ITUNES:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-static {v3}, Lorg/jcodec/movtool/MetadataEditorMain;->parseMetaSpec(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/movtool/MetadataEditorMain;->toFourccMeta(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v6

    if-lez v6, :cond_7

    const/4 v6, 0x1

    goto :goto_6

    :cond_7
    const/4 v6, 0x0

    :goto_6
    or-int/2addr v4, v6

    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getItunesMeta()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_8
    sget-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_SET_ITUNES_BLOB:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c

    const-string v6, "="

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v6, v3, v1

    invoke-virtual {v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v6, v5, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    array-length v8, v5

    if-le v8, v2, :cond_9

    sget-object v7, Lorg/jcodec/movtool/MetadataEditorMain;->strToType:Ljava/util/Map;

    aget-object v8, v5, v2

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    :cond_9
    if-eqz v7, :cond_b

    array-length v4, v3

    if-le v4, v2, :cond_a

    aget-object v3, v3, v2

    goto :goto_7

    :cond_a
    const/4 v3, 0x0

    :goto_7
    invoke-static {v3}, Lorg/jcodec/movtool/MetadataEditorMain;->readStdin(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getItunesMeta()Ljava/util/Map;

    move-result-object v4

    invoke-static {v6}, Lorg/jcodec/movtool/MetadataEditorMain;->stringToFourcc(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6, v3}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createOther(I[B)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object v3

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_b
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Unsupported metadata type: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v5, v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_c
    move v2, v4

    :goto_8
    if-eqz v2, :cond_d

    sget-object v2, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_FAST:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0, v2}, Lorg/jcodec/movtool/MetadataEditor;->save(Z)V

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getArg(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/jcodec/movtool/MetadataEditor;->createFrom(Ljava/io/File;)Lorg/jcodec/movtool/MetadataEditor;

    move-result-object v0

    :cond_d
    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getKeyedMeta()Ljava/util/Map;

    move-result-object v1

    const-string v2, ": "

    if-eqz v1, :cond_f

    sget-object v3, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_QUERY:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_e

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "Keyed metadata:"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_9

    :cond_e
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    invoke-static {v1}, Lorg/jcodec/movtool/MetadataEditorMain;->printValue(Lorg/jcodec/containers/mp4/boxes/MetaValue;)V

    :cond_f
    invoke-virtual {v0}, Lorg/jcodec/movtool/MetadataEditor;->getItunesMeta()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_11

    sget-object v1, Lorg/jcodec/movtool/MetadataEditorMain;->FLAG_QUERY:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_10

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "iTunes metadata:"

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Lorg/jcodec/movtool/MetadataEditorMain;->fourccToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_a

    :cond_10
    invoke-static {p0}, Lorg/jcodec/movtool/MetadataEditorMain;->stringToFourcc(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/jcodec/containers/mp4/boxes/MetaValue;

    invoke-static {p0}, Lorg/jcodec/movtool/MetadataEditorMain;->printValue(Lorg/jcodec/containers/mp4/boxes/MetaValue;)V

    :cond_11
    return-void
.end method

.method private static parseMetaSpec(Ljava/lang/String;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v5, v4, v2

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v6, v5, v2

    array-length v7, v4

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-le v7, v9, :cond_0

    aget-object v4, v4, v9

    goto :goto_1

    :cond_0
    move-object v4, v8

    :goto_1
    array-length v7, v5

    if-le v7, v9, :cond_1

    aget-object v8, v5, v9

    :cond_1
    invoke-static {v4, v8}, Lorg/jcodec/movtool/MetadataEditorMain;->typedValue(Ljava/lang/String;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static printValue(Lorg/jcodec/containers/mp4/boxes/MetaValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->isBlob()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->getData()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->write([B)V

    goto :goto_0

    :cond_1
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static readStdin(Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {v1}, Lorg/jcodec/common/io/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v1}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object p0

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :cond_0
    :try_start_2
    sget-object p0, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-static {p0}, Lorg/jcodec/common/io/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object p0

    :catchall_1
    move-exception p0

    :goto_0
    invoke-static {v0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static stringToFourcc(Ljava/lang/String;)I
    .locals 2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    :try_start_0
    const-string v0, "iso8859-1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static toFourccMeta(Ljava/util/Map;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/containers/mp4/boxes/MetaValue;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lorg/jcodec/movtool/MetadataEditorMain;->stringToFourcc(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static typedValue(Ljava/lang/String;Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/MetaValue;
    .locals 1

    const-string v0, "int"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "integer"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "float"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createFloat(F)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createString(Ljava/lang/String;)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lorg/jcodec/containers/mp4/boxes/MetaValue;->createInt(I)Lorg/jcodec/containers/mp4/boxes/MetaValue;

    move-result-object p0

    return-object p0
.end method
