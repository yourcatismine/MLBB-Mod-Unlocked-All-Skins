.class public final enum Lcom/benchmark/port/BTCFeature$BTCFeatureKind;
.super Ljava/lang/Enum;
.source "BTCFeature.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/benchmark/port/BTCFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BTCFeatureKind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/benchmark/port/BTCFeature$BTCFeatureKind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

.field public static final enum BOOLEAN:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

.field public static final enum FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

.field public static final enum STRING:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

.field public static final enum UNKNOWN:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->UNKNOWN:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    new-instance v1, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    const-string v3, "FLOAT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->FLOAT:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    new-instance v3, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    const-string v5, "STRING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->STRING:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    new-instance v5, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    const-string v7, "BOOLEAN"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->BOOLEAN:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->$VALUES:[Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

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

.method public static valueOf(Ljava/lang/String;)Lcom/benchmark/port/BTCFeature$BTCFeatureKind;
    .locals 1

    const-class v0, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    return-object p0
.end method

.method public static values()[Lcom/benchmark/port/BTCFeature$BTCFeatureKind;
    .locals 1

    sget-object v0, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->$VALUES:[Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-virtual {v0}, [Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    return-object v0
.end method
