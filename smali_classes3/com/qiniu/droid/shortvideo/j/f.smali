.class public Lcom/qiniu/droid/shortvideo/j/f;
.super Ljava/lang/Object;
.source "ImageTransitionFactory.java"


# direct methods
.method public static a(Lcom/qiniu/pili/droid/shortvideo/PLTransitionType;)Lcom/qiniu/droid/shortvideo/i/e;
    .locals 4

    sget-object v0, Lcom/qiniu/droid/shortvideo/j/f$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x4

    const/4 v3, 0x0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    :pswitch_0
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/f;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/f;-><init>()V

    invoke-virtual {p0, v2}, Lcom/qiniu/droid/shortvideo/i/f;->c(I)V

    return-object p0

    :pswitch_1
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/f;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/f;-><init>()V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/i/f;->c(I)V

    return-object p0

    :pswitch_2
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/f;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/f;-><init>()V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/i/f;->c(I)V

    return-object p0

    :pswitch_3
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/f;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/f;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/i/f;->c(I)V

    return-object p0

    :pswitch_4
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/d;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/d;-><init>()V

    invoke-virtual {p0, v3, v1}, Lcom/qiniu/droid/shortvideo/i/d;->a(FF)V

    return-object p0

    :pswitch_5
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/d;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/d;-><init>()V

    invoke-virtual {p0, v3, v0}, Lcom/qiniu/droid/shortvideo/i/d;->a(FF)V

    return-object p0

    :pswitch_6
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/d;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/d;-><init>()V

    invoke-virtual {p0, v0, v3}, Lcom/qiniu/droid/shortvideo/i/d;->a(FF)V

    return-object p0

    :pswitch_7
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/d;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/d;-><init>()V

    invoke-virtual {p0, v1, v3}, Lcom/qiniu/droid/shortvideo/i/d;->a(FF)V

    return-object p0

    :pswitch_8
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/b;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/b;-><init>()V

    new-array v0, v2, [F

    fill-array-data v0, :array_0

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/i/b;->a([F)V

    return-object p0

    :pswitch_9
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/b;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/b;-><init>()V

    new-array v0, v2, [F

    fill-array-data v0, :array_1

    invoke-virtual {p0, v0}, Lcom/qiniu/droid/shortvideo/i/b;->a([F)V

    return-object p0

    :pswitch_a
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/a;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/a;-><init>()V

    return-object p0

    :pswitch_b
    new-instance p0, Lcom/qiniu/droid/shortvideo/i/c;

    invoke-direct {p0}, Lcom/qiniu/droid/shortvideo/i/c;-><init>()V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
