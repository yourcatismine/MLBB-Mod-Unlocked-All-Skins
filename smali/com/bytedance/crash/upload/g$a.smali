.class public final enum Lcom/bytedance/crash/upload/g$a;
.super Ljava/lang/Enum;
.source "CrashUploader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/upload/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/crash/upload/g$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFLATER:Lcom/bytedance/crash/upload/g$a;

.field public static final enum GZIP:Lcom/bytedance/crash/upload/g$a;

.field public static final enum NONE:Lcom/bytedance/crash/upload/g$a;

.field private static final synthetic b:[Lcom/bytedance/crash/upload/g$a;


# instance fields
.field final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/bytedance/crash/upload/g$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/crash/upload/g$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/crash/upload/g$a;->NONE:Lcom/bytedance/crash/upload/g$a;

    new-instance v1, Lcom/bytedance/crash/upload/g$a;

    const-string v3, "GZIP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/bytedance/crash/upload/g$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/crash/upload/g$a;->GZIP:Lcom/bytedance/crash/upload/g$a;

    new-instance v3, Lcom/bytedance/crash/upload/g$a;

    const-string v5, "DEFLATER"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/bytedance/crash/upload/g$a;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/bytedance/crash/upload/g$a;->DEFLATER:Lcom/bytedance/crash/upload/g$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/bytedance/crash/upload/g$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/bytedance/crash/upload/g$a;->b:[Lcom/bytedance/crash/upload/g$a;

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

    iput p3, p0, Lcom/bytedance/crash/upload/g$a;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/crash/upload/g$a;
    .locals 1

    const-class v0, Lcom/bytedance/crash/upload/g$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/upload/g$a;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/crash/upload/g$a;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/upload/g$a;->b:[Lcom/bytedance/crash/upload/g$a;

    invoke-virtual {v0}, [Lcom/bytedance/crash/upload/g$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/crash/upload/g$a;

    return-object v0
.end method
