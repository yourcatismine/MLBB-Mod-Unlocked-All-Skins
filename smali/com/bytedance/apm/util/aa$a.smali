.class public Lcom/bytedance/apm/util/aa$a;
.super Ljava/lang/Object;
.source "ReadElf.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/util/aa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final STB_GLOBAL:I = 0x1

.field public static final STB_HIPROC:I = 0xf

.field public static final STB_LOCAL:I = 0x0

.field public static final STB_LOPROC:I = 0xd

.field public static final STB_WEAK:I = 0x2

.field public static final STT_COMMON:I = 0x5

.field public static final STT_FILE:I = 0x4

.field public static final STT_FUNC:I = 0x2

.field public static final STT_NOTYPE:I = 0x0

.field public static final STT_OBJECT:I = 0x1

.field public static final STT_SECTION:I = 0x3

.field public static final STT_TLS:I = 0x6


# instance fields
.field public final bind:I

.field public final name:Ljava/lang/String;

.field public final type:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/util/aa$a;->name:Ljava/lang/String;

    shr-int/lit8 p1, p2, 0x4

    and-int/lit8 p1, p1, 0xf

    iput p1, p0, Lcom/bytedance/apm/util/aa$a;->bind:I

    and-int/lit8 p1, p2, 0xf

    iput p1, p0, Lcom/bytedance/apm/util/aa$a;->type:I

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/util/aa$a;->bind:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STB_??? ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/apm/util/aa$a;->bind:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "WEAK"

    return-object v0

    :cond_1
    const-string v0, "GLOBAL"

    return-object v0

    :cond_2
    const-string v0, "LOCAL"

    return-object v0
.end method

.method private b()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/bytedance/apm/util/aa$a;->type:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STT_??? ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/apm/util/aa$a;->type:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    const-string v0, "TLS"

    return-object v0

    :pswitch_1
    const-string v0, "COMMON"

    return-object v0

    :pswitch_2
    const-string v0, "FILE"

    return-object v0

    :pswitch_3
    const-string v0, "SECTION"

    return-object v0

    :pswitch_4
    const-string v0, "FUNC"

    return-object v0

    :pswitch_5
    const-string v0, "OBJECT"

    return-object v0

    :pswitch_6
    const-string v0, "NOTYPE"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Symbol["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/util/aa$a;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa$a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/bytedance/apm/util/aa$a;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
