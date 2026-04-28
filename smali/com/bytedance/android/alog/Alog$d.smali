.class public final enum Lcom/bytedance/android/alog/Alog$d;
.super Ljava/lang/Enum;
.source "Alog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/alog/Alog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/android/alog/Alog$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum SAFE:Lcom/bytedance/android/alog/Alog$d;

.field public static final enum SPEED:Lcom/bytedance/android/alog/Alog$d;

.field private static final synthetic b:[Lcom/bytedance/android/alog/Alog$d;


# instance fields
.field private final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/bytedance/android/alog/Alog$d;

    const-string v1, "SPEED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/android/alog/Alog$d;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/android/alog/Alog$d;->SPEED:Lcom/bytedance/android/alog/Alog$d;

    new-instance v1, Lcom/bytedance/android/alog/Alog$d;

    const-string v3, "SAFE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/android/alog/Alog$d;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/android/alog/Alog$d;->SAFE:Lcom/bytedance/android/alog/Alog$d;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/bytedance/android/alog/Alog$d;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/bytedance/android/alog/Alog$d;->b:[Lcom/bytedance/android/alog/Alog$d;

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

    iput p3, p0, Lcom/bytedance/android/alog/Alog$d;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/android/alog/Alog$d;
    .locals 1

    const-class v0, Lcom/bytedance/android/alog/Alog$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/android/alog/Alog$d;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/android/alog/Alog$d;
    .locals 1

    sget-object v0, Lcom/bytedance/android/alog/Alog$d;->b:[Lcom/bytedance/android/alog/Alog$d;

    invoke-virtual {v0}, [Lcom/bytedance/android/alog/Alog$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/android/alog/Alog$d;

    return-object v0
.end method


# virtual methods
.method a()I
    .locals 1

    iget v0, p0, Lcom/bytedance/android/alog/Alog$d;->a:I

    return v0
.end method
