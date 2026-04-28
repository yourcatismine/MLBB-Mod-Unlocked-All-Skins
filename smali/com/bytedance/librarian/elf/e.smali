.class public Lcom/bytedance/librarian/elf/e;
.super Lcom/bytedance/librarian/elf/c$b;
.source "Elf64Header.java"


# instance fields
.field private final a:Lcom/bytedance/librarian/elf/f;


# direct methods
.method public constructor <init>(ZLcom/bytedance/librarian/elf/f;)V
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/librarian/elf/c$b;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/librarian/elf/e;->bigEndian:Z

    iput-object p2, p0, Lcom/bytedance/librarian/elf/e;->a:Lcom/bytedance/librarian/elf/f;

    const/16 v0, 0x8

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

    iput p1, p0, Lcom/bytedance/librarian/elf/e;->type:I

    const-wide/16 v1, 0x20

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->b(Ljava/nio/ByteBuffer;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/librarian/elf/e;->phoff:J

    const-wide/16 v1, 0x28

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->b(Ljava/nio/ByteBuffer;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/librarian/elf/e;->shoff:J

    const-wide/16 v1, 0x36

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/e;->phentsize:I

    const-wide/16 v1, 0x38

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/e;->phnum:I

    const-wide/16 v1, 0x3a

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/e;->shentsize:I

    const-wide/16 v1, 0x3c

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/e;->shnum:I

    const-wide/16 v1, 0x3e

    invoke-virtual {p2, v0, v1, v2}, Lcom/bytedance/librarian/elf/f;->d(Ljava/nio/ByteBuffer;J)I

    move-result p1

    iput p1, p0, Lcom/bytedance/librarian/elf/e;->shstrndx:I

    return-void
.end method


# virtual methods
.method public getDynamicStructure(JI)Lcom/bytedance/librarian/elf/c$a;
    .locals 7

    new-instance v6, Lcom/bytedance/librarian/elf/b;

    iget-object v1, p0, Lcom/bytedance/librarian/elf/e;->a:Lcom/bytedance/librarian/elf/f;

    move-object v0, v6

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/librarian/elf/b;-><init>(Lcom/bytedance/librarian/elf/f;Lcom/bytedance/librarian/elf/c$b;JI)V

    return-object v6
.end method

.method public getProgramHeader(J)Lcom/bytedance/librarian/elf/c$c;
    .locals 2

    new-instance v0, Lcom/bytedance/librarian/elf/h;

    iget-object v1, p0, Lcom/bytedance/librarian/elf/e;->a:Lcom/bytedance/librarian/elf/f;

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/bytedance/librarian/elf/h;-><init>(Lcom/bytedance/librarian/elf/f;Lcom/bytedance/librarian/elf/c$b;J)V

    return-object v0
.end method

.method public getSectionHeader(I)Lcom/bytedance/librarian/elf/c$d;
    .locals 2

    new-instance v0, Lcom/bytedance/librarian/elf/j;

    iget-object v1, p0, Lcom/bytedance/librarian/elf/e;->a:Lcom/bytedance/librarian/elf/f;

    invoke-direct {v0, v1, p0, p1}, Lcom/bytedance/librarian/elf/j;-><init>(Lcom/bytedance/librarian/elf/f;Lcom/bytedance/librarian/elf/c$b;I)V

    return-object v0
.end method
