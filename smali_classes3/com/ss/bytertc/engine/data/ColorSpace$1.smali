.class synthetic Lcom/ss/bytertc/engine/data/ColorSpace$1;
.super Ljava/lang/Object;
.source "ColorSpace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/data/ColorSpace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$ss$bytertc$engine$data$ColorSpace:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/ss/bytertc/engine/data/ColorSpace;->values()[Lcom/ss/bytertc/engine/data/ColorSpace;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/ss/bytertc/engine/data/ColorSpace$1;->$SwitchMap$com$ss$bytertc$engine$data$ColorSpace:[I

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT601LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/ColorSpace;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace$1;->$SwitchMap$com$ss$bytertc$engine$data$ColorSpace:[I

    sget-object v1, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT601FullRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/ColorSpace;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace$1;->$SwitchMap$com$ss$bytertc$engine$data$ColorSpace:[I

    sget-object v1, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT709LimitedRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/ColorSpace;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/ss/bytertc/engine/data/ColorSpace$1;->$SwitchMap$com$ss$bytertc$engine$data$ColorSpace:[I

    sget-object v1, Lcom/ss/bytertc/engine/data/ColorSpace;->kColorSpaceYCbCrBT709FullRange:Lcom/ss/bytertc/engine/data/ColorSpace;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/data/ColorSpace;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
