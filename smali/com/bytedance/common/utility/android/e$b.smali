.class Lcom/bytedance/common/utility/android/e$b;
.super Ljava/lang/Object;
.source "ShakeDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/common/utility/android/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field a:I

.field final b:[F

.field final c:[J

.field d:I


# direct methods
.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/common/utility/android/e$b;->d:I

    new-array v0, p1, [F

    iput-object v0, p0, Lcom/bytedance/common/utility/android/e$b;->b:[F

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/bytedance/common/utility/android/e$b;->c:[J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/common/utility/android/e$b;->a:I

    return-void
.end method


# virtual methods
.method a()V
    .locals 4

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/common/utility/android/e$b;->a:I

    :goto_0
    iget v1, p0, Lcom/bytedance/common/utility/android/e$b;->d:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/common/utility/android/e$b;->c:[J

    const-wide/16 v2, 0x0

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method a(FJ)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/common/utility/android/e$b;->b:[F

    iget v1, p0, Lcom/bytedance/common/utility/android/e$b;->a:I

    aput p1, v0, v1

    iget-object p1, p0, Lcom/bytedance/common/utility/android/e$b;->c:[J

    aput-wide p2, p1, v1

    add-int/lit8 v1, v1, 0x1

    iget p1, p0, Lcom/bytedance/common/utility/android/e$b;->d:I

    rem-int/2addr v1, p1

    iput v1, p0, Lcom/bytedance/common/utility/android/e$b;->a:I

    return-void
.end method

.method a(J)Z
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Lcom/bytedance/common/utility/android/e$b;->a:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v7, v4

    move-wide v9, v7

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    :goto_0
    iget v13, v0, Lcom/bytedance/common/utility/android/e$b;->d:I

    if-ge v6, v13, :cond_a

    add-int/lit8 v1, v1, -0x1

    if-gez v1, :cond_0

    add-int/lit8 v13, v13, -0x1

    move v1, v13

    :cond_0
    iget-object v13, v0, Lcom/bytedance/common/utility/android/e$b;->c:[J

    aget-wide v14, v13, v1

    cmp-long v13, v14, v4

    if-gtz v13, :cond_1

    return v3

    :cond_1
    sub-long v16, p1, v14

    const-wide/16 v18, 0x3e8

    cmp-long v13, v16, v18

    if-lez v13, :cond_2

    return v3

    :cond_2
    cmp-long v13, v7, v4

    if-lez v13, :cond_3

    sub-long v16, v7, v14

    const-wide/16 v18, 0x320

    cmp-long v13, v16, v18

    if-lez v13, :cond_3

    return v3

    :cond_3
    cmp-long v13, v9, v4

    if-lez v13, :cond_4

    sub-long v16, v9, v14

    const-wide/16 v18, 0x1f4

    cmp-long v13, v16, v18

    if-lez v13, :cond_4

    return v3

    :cond_4
    iget-object v13, v0, Lcom/bytedance/common/utility/android/e$b;->b:[F

    aget v13, v13, v1

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v16

    const/high16 v17, 0x40000000    # 2.0f

    cmpl-float v16, v16, v17

    if-ltz v16, :cond_9

    const/4 v9, 0x0

    cmpl-float v9, v13, v9

    if-lez v9, :cond_5

    const/4 v9, 0x1

    goto :goto_1

    :cond_5
    const/4 v9, 0x0

    :goto_1
    if-eqz v11, :cond_6

    if-eq v9, v12, :cond_7

    :cond_6
    add-int/lit8 v11, v11, 0x1

    move v12, v9

    move-wide v7, v14

    :cond_7
    const/4 v9, 0x3

    if-lt v11, v9, :cond_8

    return v2

    :cond_8
    move-wide v9, v14

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_a
    return v3
.end method
