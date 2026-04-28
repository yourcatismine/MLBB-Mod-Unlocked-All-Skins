.class Lcom/bytedance/gameprotect/t$b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/gameprotect/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:J

.field private g:F


# direct methods
.method public constructor <init>(Lcom/bytedance/gameprotect/t;IIIIJFI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/bytedance/gameprotect/t$b;->a:I

    iput p3, p0, Lcom/bytedance/gameprotect/t$b;->b:I

    iput p4, p0, Lcom/bytedance/gameprotect/t$b;->c:I

    iput p5, p0, Lcom/bytedance/gameprotect/t$b;->d:I

    iput-wide p6, p0, Lcom/bytedance/gameprotect/t$b;->f:J

    iput p8, p0, Lcom/bytedance/gameprotect/t$b;->g:F

    iput p9, p0, Lcom/bytedance/gameprotect/t$b;->e:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/bytedance/gameprotect/t$b;->a:I

    return v0
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/bytedance/gameprotect/t$b;->b:I

    return v0
.end method

.method public c()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/gameprotect/t$b;->f:J

    return-wide v0
.end method

.method public d()I
    .locals 1

    iget v0, p0, Lcom/bytedance/gameprotect/t$b;->e:I

    return v0
.end method

.method public e()F
    .locals 1

    iget v0, p0, Lcom/bytedance/gameprotect/t$b;->g:F

    return v0
.end method

.method public f()I
    .locals 1

    iget v0, p0, Lcom/bytedance/gameprotect/t$b;->c:I

    return v0
.end method

.method public g()I
    .locals 1

    iget v0, p0, Lcom/bytedance/gameprotect/t$b;->d:I

    return v0
.end method
