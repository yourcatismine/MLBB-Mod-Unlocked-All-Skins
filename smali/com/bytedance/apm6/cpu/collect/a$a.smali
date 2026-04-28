.class public final enum Lcom/bytedance/apm6/cpu/collect/a$a;
.super Ljava/lang/Enum;
.source "CpuCacheItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm6/cpu/collect/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/apm6/cpu/collect/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BACK:Lcom/bytedance/apm6/cpu/collect/a$a;

.field public static final enum FRONT:Lcom/bytedance/apm6/cpu/collect/a$a;

.field public static final enum MIX:Lcom/bytedance/apm6/cpu/collect/a$a;

.field private static final synthetic a:[Lcom/bytedance/apm6/cpu/collect/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/bytedance/apm6/cpu/collect/a$a;

    const-string v1, "MIX"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm6/cpu/collect/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/apm6/cpu/collect/a$a;->MIX:Lcom/bytedance/apm6/cpu/collect/a$a;

    new-instance v1, Lcom/bytedance/apm6/cpu/collect/a$a;

    const-string v3, "FRONT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/apm6/cpu/collect/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/apm6/cpu/collect/a$a;->FRONT:Lcom/bytedance/apm6/cpu/collect/a$a;

    new-instance v3, Lcom/bytedance/apm6/cpu/collect/a$a;

    const-string v5, "BACK"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/apm6/cpu/collect/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/apm6/cpu/collect/a$a;->BACK:Lcom/bytedance/apm6/cpu/collect/a$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/bytedance/apm6/cpu/collect/a$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/bytedance/apm6/cpu/collect/a$a;->a:[Lcom/bytedance/apm6/cpu/collect/a$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/apm6/cpu/collect/a$a;
    .locals 1

    const-class v0, Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm6/cpu/collect/a$a;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/apm6/cpu/collect/a$a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/cpu/collect/a$a;->a:[Lcom/bytedance/apm6/cpu/collect/a$a;

    invoke-virtual {v0}, [Lcom/bytedance/apm6/cpu/collect/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/apm6/cpu/collect/a$a;

    return-object v0
.end method
