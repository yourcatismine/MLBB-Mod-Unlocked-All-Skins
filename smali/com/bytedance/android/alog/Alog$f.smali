.class public final enum Lcom/bytedance/android/alog/Alog$f;
.super Ljava/lang/Enum;
.source "Alog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/alog/Alog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/android/alog/Alog$f;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum NONE:Lcom/bytedance/android/alog/Alog$f;

.field public static final enum TEA_16:Lcom/bytedance/android/alog/Alog$f;

.field public static final enum TEA_32:Lcom/bytedance/android/alog/Alog$f;

.field public static final enum TEA_64:Lcom/bytedance/android/alog/Alog$f;

.field private static final synthetic b:[Lcom/bytedance/android/alog/Alog$f;


# instance fields
.field private final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/bytedance/android/alog/Alog$f;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/android/alog/Alog$f;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/android/alog/Alog$f;->NONE:Lcom/bytedance/android/alog/Alog$f;

    new-instance v1, Lcom/bytedance/android/alog/Alog$f;

    const-string v3, "TEA_16"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/android/alog/Alog$f;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/android/alog/Alog$f;->TEA_16:Lcom/bytedance/android/alog/Alog$f;

    new-instance v3, Lcom/bytedance/android/alog/Alog$f;

    const-string v5, "TEA_32"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/bytedance/android/alog/Alog$f;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/bytedance/android/alog/Alog$f;->TEA_32:Lcom/bytedance/android/alog/Alog$f;

    new-instance v5, Lcom/bytedance/android/alog/Alog$f;

    const-string v7, "TEA_64"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/bytedance/android/alog/Alog$f;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/bytedance/android/alog/Alog$f;->TEA_64:Lcom/bytedance/android/alog/Alog$f;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/bytedance/android/alog/Alog$f;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/bytedance/android/alog/Alog$f;->b:[Lcom/bytedance/android/alog/Alog$f;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/bytedance/android/alog/Alog$f;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$f;
    .locals 1

    const-class v0, Lcom/bytedance/android/alog/Alog$f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/android/alog/Alog$f;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/android/alog/Alog$f;
    .locals 1

    sget-object v0, Lcom/bytedance/android/alog/Alog$f;->b:[Lcom/bytedance/android/alog/Alog$f;

    invoke-virtual {v0}, [Lcom/bytedance/android/alog/Alog$f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/android/alog/Alog$f;

    return-object v0
.end method


# virtual methods
.method a()I
    .locals 1

    iget v0, p0, Lcom/bytedance/android/alog/Alog$f;->a:I

    return v0
.end method
