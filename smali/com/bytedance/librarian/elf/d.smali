.class public Lcom/bytedance/librarian/elf/d;
.super Lcom/bytedance/librarian/elf/c$b;
.source "Elf32Header.java"


# instance fields
.field private final a:Lcom/bytedance/librarian/elf/f;


# direct methods
.method public constructor <init>(ZLcom/bytedance/librarian/elf/f;)V
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/librarian/elf/c$b;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/librarian/elf/d;->bigEndian:Z

    iput-object p2, p0, Lcom/bytedance/librarian/elf/d;->a:Lcom/bytedance/librarian/elf/f;

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eqz p1, :cond_0

    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    :goto_0
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const-wide/16 v1, 0x10

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/d;->type:I

    const-wide/16 v1, 0x1c

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->c(Ljava/nio/ByteBuffer;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/librarian/elf/d;->phoff:J

    const-wide/16 v1, 0x20

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->c(Ljava/nio/ByteBuffer;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/librarian/elf/d;->shoff:J

    const-wide/16 v1, 0x2a

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/d;->phentsize:I

    const-wide/16 v1, 0x2c

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/d;->phnum:I

    const-wide/16 v1, 0x2e

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/d;->shentsize:I

    const-wide/16 v1, 0x30

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/d;->shnum:I

    const-wide/16 v1, 0x32

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/d;->shstrndx:I

    return-void
.end method


# virtual methods
.method public getDynamicStructure(JI)Lcom/bytedance/librarian/elf/c$a;
    .locals 7

    new-instance v6, Lcom/bytedance/librarian/elf/a;

    iget-object v1, p0, Lcom/bytedance/librarian/elf/d;->a:Lcom/bytedance/librarian/elf/f;

    move-object v0, v6

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/librarian/elf/a;-><init>(Lcom/bytedance/librarian/elf/f;Lcom/bytedance/librarian/elf/c$b;JI)V

    return-object v6
.end method

.method public getProgramHeader(J)Lcom/bytedance/librarian/elf/c$c;
    .locals 2

    new-instance v0, Lcom/bytedance/librarian/elf/g;

    iget-object v1, p0, Lcom/bytedance/librarian/elf/d;->a:Lcom/bytedance/librarian/elf/f;

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/bytedance/librarian/elf/g;-><init>(Lcom/bytedance/librarian/elf/f;Lcom/bytedance/librarian/elf/c$b;J)V

    return-object v0
.end method

.method public getSectionHeader(I)Lcom/bytedance/librarian/elf/c$d;
    .locals 2

    new-instance v0, Lcom/bytedance/librarian/elf/i;

    iget-object v1, p0, Lcom/bytedance/librarian/elf/d;->a:Lcom/bytedance/librarian/elf/f;

    invoke-direct {v0, v1, p0, p1}, Lcom/bytedance/librarian/elf/i;-><init>(Lcom/bytedance/librarian/elf/f;Lcom/bytedance/librarian/elf/c$b;I)V

    return-object v0
.end method
