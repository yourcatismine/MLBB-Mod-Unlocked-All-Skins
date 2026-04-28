.class public final enum Lcom/bytedance/android/alog/Alog$c;
.super Ljava/lang/Enum;
.source "Alog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/alog/Alog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/android/alog/Alog$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum NONE:Lcom/bytedance/android/alog/Alog$c;

.field public static final enum ZLIB:Lcom/bytedance/android/alog/Alog$c;

.field public static final enum ZSTD:Lcom/bytedance/android/alog/Alog$c;

.field private static final synthetic b:[Lcom/bytedance/android/alog/Alog$c;


# instance fields
.field private final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/bytedance/android/alog/Alog$c;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/android/alog/Alog$c;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/android/alog/Alog$c;->NONE:Lcom/bytedance/android/alog/Alog$c;

    new-instance v1, Lcom/bytedance/android/alog/Alog$c;

    const-string v3, "ZLIB"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/android/alog/Alog$c;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/android/alog/Alog$c;->ZLIB:Lcom/bytedance/android/alog/Alog$c;

    new-instance v3, Lcom/bytedance/android/alog/Alog$c;

    const-string v5, "ZSTD"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/bytedance/android/alog/Alog$c;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/bytedance/android/alog/Alog$c;->ZSTD:Lcom/bytedance/android/alog/Alog$c;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/bytedance/android/alog/Alog$c;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/bytedance/android/alog/Alog$c;->b:[Lcom/bytedance/android/alog/Alog$c;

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

    iput p3, p0, Lcom/bytedance/android/alog/Alog$c;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$c;
    .locals 1

    const-class v0, Lcom/bytedance/android/alog/Alog$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/android/alog/Alog$c;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/android/alog/Alog$c;
    .locals 1

    sget-object v0, Lcom/bytedance/android/alog/Alog$c;->b:[Lcom/bytedance/android/alog/Alog$c;

    invoke-virtual {v0}, [Lcom/bytedance/android/alog/Alog$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/android/alog/Alog$c;

    return-object v0
.end method


# virtual methods
.method a()I
    .locals 1

    iget v0, p0, Lcom/bytedance/android/alog/Alog$c;->a:I

    return v0
.end method
