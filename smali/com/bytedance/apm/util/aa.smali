.class public Lcom/bytedance/apm/util/aa;
.super Ljava/lang/Object;
.source "ReadElf.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/util/aa$a;
    }
.end annotation


# static fields
.field private static final a:[B

.field private static final b:I = 0x10

.field private static final c:I = 0x4

.field private static final d:I = 0x5

.field private static final e:I = 0x3

.field private static final f:I = 0x8

.field private static final g:I = 0x28

.field private static final h:I = 0x3e

.field private static final i:I = 0xa4

.field private static final j:I = 0xb7

.field private static final k:I = 0x1

.field private static final l:I = 0x2

.field private static final m:I = 0x1

.field private static final n:I = 0x2

.field private static final o:I = 0x1

.field private static final p:J = 0x1L

.field private static final q:I = 0x2

.field private static final r:I = 0x3

.field private static final s:I = 0x6

.field private static final t:I = 0xb


# instance fields
.field private A:I

.field private B:I

.field private C:J

.field private D:J

.field private E:J

.field private F:J

.field private G:J

.field private H:J

.field private I:J

.field private J:J

.field private K:J

.field private L:J

.field private M:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/util/aa$a;",
            ">;"
        }
    .end annotation
.end field

.field private N:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/util/aa$a;",
            ">;"
        }
    .end annotation
.end field

.field private final u:Ljava/lang/String;

.field private final v:Ljava/io/RandomAccessFile;

.field private final w:[B

.field private x:I

.field private y:Z

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/bytedance/apm/util/aa;->a:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x7ft
        0x45t
        0x4ct
        0x46t
    .end array-data
.end method

.method private constructor <init>(Ljava/io/File;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x200

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/bytedance/apm/util/aa;->w:[B

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->a()V

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Too small to be an ELF file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a([BI)I
    .locals 0

    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    return p1
.end method

.method private a(I)J
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/bytedance/apm/util/aa;->w:[B

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Ljava/io/RandomAccessFile;->readFully([BII)V

    iget v0, p0, Lcom/bytedance/apm/util/aa;->x:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sub-int/2addr p1, v1

    :goto_0
    if-ltz p1, :cond_2

    shl-int/lit8 v0, v2, 0x8

    iget-object v1, p0, Lcom/bytedance/apm/util/aa;->w:[B

    aget-byte v1, v1, p1

    and-int/lit16 v1, v1, 0xff

    or-int v2, v0, v1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v1

    const/4 v0, 0x0

    :goto_1
    if-gt v2, p1, :cond_1

    shl-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lcom/bytedance/apm/util/aa;->w:[B

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    move v2, v0

    :cond_2
    int-to-long v0, v2

    return-wide v0
.end method

.method private a(I[BI)J
    .locals 3

    iget v0, p0, Lcom/bytedance/apm/util/aa;->x:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    sub-int/2addr p1, v2

    :goto_0
    if-ltz p1, :cond_2

    shl-int/lit8 v0, v1, 0x8

    add-int v1, p1, p3

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v2

    const/4 v0, 0x0

    :goto_1
    if-gt v1, p1, :cond_1

    shl-int/lit8 v0, v0, 0x8

    add-int v2, v1, p3

    aget-byte v2, p2, v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    move v1, v0

    :cond_2
    int-to-long p1, v1

    return-wide p1
.end method

.method private a(J)Ljava/lang/String;
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/apm/util/aa;->G:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    cmp-long v4, p1, v2

    if-ltz v4, :cond_1

    iget-wide v2, p0, Lcom/bytedance/apm/util/aa;->H:J

    cmp-long v4, p1, v2

    if-ltz v4, :cond_0

    goto :goto_0

    :cond_0
    add-long/2addr v0, p1

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/util/aa;->b(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(JJJ)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1

    cmp-long v2, p5, v0

    if-ltz v2, :cond_1

    cmp-long v0, p5, p3

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    add-long/2addr p1, p5

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/util/aa;->b(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a()V
    .locals 14

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/bytedance/apm/util/aa;->w:[B

    const/16 v2, 0x10

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/RandomAccessFile;->readFully([BII)V

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->w:[B

    aget-byte v1, v0, v3

    sget-object v2, Lcom/bytedance/apm/util/aa;->a:[B

    aget-byte v3, v2, v3

    if-ne v1, v3, :cond_d

    const/4 v1, 0x1

    aget-byte v3, v0, v1

    aget-byte v4, v2, v1

    if-ne v3, v4, :cond_d

    const/4 v3, 0x2

    aget-byte v4, v0, v3

    aget-byte v5, v2, v3

    if-ne v4, v5, :cond_d

    const/4 v4, 0x3

    aget-byte v5, v0, v4

    aget-byte v2, v2, v4

    if-ne v5, v2, :cond_d

    const/4 v2, 0x4

    aget-byte v5, v0, v2

    const/16 v6, 0x8

    const-string v7, ": "

    if-ne v5, v1, :cond_0

    iput v2, p0, Lcom/bytedance/apm/util/aa;->B:I

    goto :goto_0

    :cond_0
    if-ne v5, v3, :cond_c

    iput v6, p0, Lcom/bytedance/apm/util/aa;->B:I

    :goto_0
    const/4 v2, 0x5

    aget-byte v0, v0, v2

    iput v0, p0, Lcom/bytedance/apm/util/aa;->x:I

    if-ne v0, v1, :cond_a

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/util/aa;->A:I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    move-result v0

    const/16 v2, 0xa4

    const/16 v8, 0x28

    const/16 v9, 0xb7

    const/16 v10, 0x3e

    if-eq v0, v4, :cond_2

    if-eq v0, v10, :cond_2

    if-eq v0, v9, :cond_2

    if-eq v0, v8, :cond_2

    if-eq v0, v6, :cond_2

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid ELF e_machine: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_1
    if-ne v0, v4, :cond_3

    if-ne v5, v1, :cond_7

    :cond_3
    if-ne v0, v10, :cond_4

    if-ne v5, v3, :cond_7

    :cond_4
    if-ne v0, v9, :cond_5

    if-ne v5, v3, :cond_7

    :cond_5
    if-ne v0, v8, :cond_6

    if-ne v5, v1, :cond_7

    :cond_6
    if-ne v0, v2, :cond_8

    if-ne v5, v1, :cond_7

    goto :goto_2

    :cond_7
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid e_machine/EI_CLASS ELF combination: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8
    :goto_2
    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->c()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_9

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->e()J

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->d()J

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->d()J

    move-result-wide v9

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->c()J

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    move-result v12

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    move-result v11

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    move-result v13

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lcom/bytedance/apm/util/aa;->a(JIII)V

    return-void

    :cond_9
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid e_version: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_a
    if-ne v0, v3, :cond_b

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported ELFDATA2MSB file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid ELF EI_DATA: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/apm/util/aa;->x:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid ELF EI_CLASS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid ELF file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->u:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a(JIII)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p5

    iget-object v2, v0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    mul-int v3, v1, p4

    int-to-long v3, v3

    add-long v3, p1, v3

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->c()J

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->c()J

    move-result-wide v2

    iget v4, v0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {v0, v4}, Lcom/bytedance/apm/util/aa;->a(I)J

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->e()J

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->d()J

    move-result-wide v4

    iget v6, v0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {v0, v6}, Lcom/bytedance/apm/util/aa;->a(I)J

    move-result-wide v6

    const-wide/16 v8, 0x3

    cmp-long v10, v2, v8

    if-nez v10, :cond_0

    iput-wide v4, v0, Lcom/bytedance/apm/util/aa;->G:J

    iput-wide v6, v0, Lcom/bytedance/apm/util/aa;->H:J

    :cond_0
    const/4 v2, 0x0

    move/from16 v3, p3

    :goto_0
    if-ge v2, v3, :cond_8

    if-ne v2, v1, :cond_1

    goto/16 :goto_2

    :cond_1
    iget-object v4, v0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    mul-int v5, v2, p4

    int-to-long v5, v5

    add-long v5, p1, v5

    invoke-virtual {v4, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->c()J

    move-result-wide v4

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->c()J

    move-result-wide v6

    iget v10, v0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {v0, v10}, Lcom/bytedance/apm/util/aa;->a(I)J

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->e()J

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/util/aa;->d()J

    move-result-wide v10

    iget v12, v0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {v0, v12}, Lcom/bytedance/apm/util/aa;->a(I)J

    move-result-wide v12

    const-wide/16 v14, 0x2

    cmp-long v16, v6, v14

    if-eqz v16, :cond_5

    const-wide/16 v14, 0xb

    cmp-long v16, v6, v14

    if-nez v16, :cond_2

    goto :goto_1

    :cond_2
    cmp-long v14, v6, v8

    if-nez v14, :cond_4

    invoke-direct {v0, v4, v5}, Lcom/bytedance/apm/util/aa;->a(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".strtab"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    iput-wide v10, v0, Lcom/bytedance/apm/util/aa;->I:J

    iput-wide v12, v0, Lcom/bytedance/apm/util/aa;->J:J

    goto :goto_2

    :cond_3
    const-string v5, ".dynstr"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    iput-wide v10, v0, Lcom/bytedance/apm/util/aa;->K:J

    iput-wide v12, v0, Lcom/bytedance/apm/util/aa;->L:J

    goto :goto_2

    :cond_4
    const-wide/16 v4, 0x6

    cmp-long v10, v6, v4

    if-nez v10, :cond_7

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/bytedance/apm/util/aa;->y:Z

    goto :goto_2

    :cond_5
    :goto_1
    invoke-direct {v0, v4, v5}, Lcom/bytedance/apm/util/aa;->a(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".symtab"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    iput-wide v10, v0, Lcom/bytedance/apm/util/aa;->C:J

    iput-wide v12, v0, Lcom/bytedance/apm/util/aa;->D:J

    goto :goto_2

    :cond_6
    const-string v5, ".dynsym"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    iput-wide v10, v0, Lcom/bytedance/apm/util/aa;->E:J

    iput-wide v12, v0, Lcom/bytedance/apm/util/aa;->F:J

    :cond_7
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .locals 12

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-wide v1, p0, Lcom/bytedance/apm/util/aa;->C:J

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/util/aa;->C:J

    iget-wide v4, p0, Lcom/bytedance/apm/util/aa;->D:J

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_3

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->c()J

    move-result-wide v10

    iget v0, p0, Lcom/bytedance/apm/util/aa;->B:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->f()I

    move-result v0

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->f()I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->e()J

    iget v1, p0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {p0, v1}, Lcom/bytedance/apm/util/aa;->a(I)J

    goto :goto_1

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->e()J

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->c()J

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->f()I

    move-result v0

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->f()I

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa;->b()I

    :goto_1
    const-wide/16 v1, 0x0

    cmp-long v3, v10, v1

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v6, p0, Lcom/bytedance/apm/util/aa;->I:J

    iget-wide v8, p0, Lcom/bytedance/apm/util/aa;->J:J

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lcom/bytedance/apm/util/aa;->a(JJJ)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lcom/bytedance/apm/util/aa$a;

    invoke-direct {v2, v1, v0}, Lcom/bytedance/apm/util/aa$a;-><init>(Ljava/lang/String;I)V

    iget v0, v2, Lcom/bytedance/apm/util/aa$a;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method private b()I
    .locals 2

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/bytedance/apm/util/aa;->a(I)J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method private b([BI)J
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1, p2}, Lcom/bytedance/apm/util/aa;->a(I[BI)J

    move-result-wide p1

    return-wide p1
.end method

.method private b(J)Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-object v3, p0, Lcom/bytedance/apm/util/aa;->w:[B

    array-length v4, v3

    int-to-long v4, v4

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    sub-long/2addr v6, p1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p2, p1

    const/4 p1, 0x0

    invoke-virtual {v2, v3, p1, p2}, Ljava/io/RandomAccessFile;->readFully([BII)V

    iget-object p2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {p2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 p2, 0x0

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->w:[B

    array-length v1, v0

    if-ge p2, v1, :cond_1

    aget-byte v1, v0, p2

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0, p1, p2}, Ljava/lang/String;-><init>([BII)V

    return-object v1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private b(Ljava/lang/String;)Z
    .locals 13

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-wide v1, p0, Lcom/bytedance/apm/util/aa;->D:J

    iget-wide v3, p0, Lcom/bytedance/apm/util/aa;->J:J

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    new-array v1, v2, [B

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-wide v3, p0, Lcom/bytedance/apm/util/aa;->C:J

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-wide v3, p0, Lcom/bytedance/apm/util/aa;->D:J

    long-to-int v4, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v4}, Ljava/io/RandomAccessFile;->readFully([BII)V

    const/4 v2, 0x0

    :goto_0
    int-to-long v4, v2

    iget-wide v6, p0, Lcom/bytedance/apm/util/aa;->D:J

    const/4 v8, 0x1

    cmp-long v9, v4, v6

    if-gez v9, :cond_3

    invoke-direct {p0, v1, v2}, Lcom/bytedance/apm/util/aa;->b([BI)J

    move-result-wide v4

    add-int/lit8 v2, v2, 0x4

    iget v6, p0, Lcom/bytedance/apm/util/aa;->B:I

    const/16 v7, 0x8

    if-ne v6, v7, :cond_0

    invoke-direct {p0, v1, v2}, Lcom/bytedance/apm/util/aa;->a([BI)I

    move-result v6

    add-int/lit8 v2, v2, 0x1

    iget v7, p0, Lcom/bytedance/apm/util/aa;->B:I

    add-int/lit8 v8, v7, 0x3

    add-int/2addr v8, v7

    add-int/2addr v2, v8

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x4

    add-int/2addr v2, v6

    invoke-direct {p0, v1, v2}, Lcom/bytedance/apm/util/aa;->a([BI)I

    move-result v6

    add-int/2addr v2, v8

    add-int/lit8 v2, v2, 0x3

    :goto_1
    const-wide/16 v7, 0x0

    cmp-long v9, v4, v7

    if-nez v9, :cond_1

    goto :goto_0

    :cond_1
    and-int/lit8 v6, v6, 0xf

    const/4 v7, 0x2

    if-eq v6, v7, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lcom/bytedance/apm/util/aa;->I:J

    invoke-virtual {v2, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v2, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lcom/bytedance/apm/util/aa;->J:J

    long-to-int v5, v4

    invoke-virtual {v2, v1, v3, v5}, Ljava/io/RandomAccessFile;->readFully([BII)V

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    array-length v2, p1

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_6

    int-to-long v6, v5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    add-long/2addr v6, v9

    long-to-int v7, v6

    int-to-long v9, v7

    iget-wide v11, p0, Lcom/bytedance/apm/util/aa;->J:J

    cmp-long v6, v9, v11

    if-ltz v6, :cond_5

    goto :goto_3

    :cond_5
    aget-byte v6, v1, v7

    aget-byte v7, p1, v5

    if-ne v6, v7, :cond_6

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    :goto_3
    if-ne v5, v2, :cond_4

    int-to-long v5, v5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    add-long/2addr v5, v9

    long-to-int v4, v5

    aget-byte v4, v1, v4

    if-nez v4, :cond_4

    return v8

    :cond_7
    return v3
.end method

.method private c()J
    .locals 2

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/bytedance/apm/util/aa;->a(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private d()J
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {p0, v0}, Lcom/bytedance/apm/util/aa;->a(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private e()J
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/util/aa;->B:I

    invoke-direct {p0, v0}, Lcom/bytedance/apm/util/aa;->a(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private f()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public static hasFuncSymbolInFile(Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    invoke-static {p0}, Lcom/bytedance/apm/util/aa;->read(Ljava/io/File;)Lcom/bytedance/apm/util/aa;

    move-result-object p0

    iget-wide v0, p0, Lcom/bytedance/apm/util/aa;->D:J

    iget-wide v2, p0, Lcom/bytedance/apm/util/aa;->J:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/32 v2, 0x30d40

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/util/aa;->b(Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/apm/util/aa;->a(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/apm/util/aa;->close()V

    return p1
.end method

.method public static read(Ljava/io/File;)Lcom/bytedance/apm/util/aa;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/util/aa;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/util/aa;-><init>(Ljava/io/File;)V

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/util/aa;->v:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected finalize()V
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/apm/util/aa;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method
