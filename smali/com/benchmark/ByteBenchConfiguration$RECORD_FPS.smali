.class public final enum Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;
.super Ljava/lang/Enum;
.source "ByteBenchConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/benchmark/ByteBenchConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RECORD_FPS"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

.field public static final enum FPS_AVERAGE:Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

.field public static final enum FPS_PTC30:Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

.field public static final enum FPS_PTC50:Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    const-string v1, "FPS_AVERAGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;->FPS_AVERAGE:Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    new-instance v1, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    const-string v3, "FPS_PTC50"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;->FPS_PTC50:Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    new-instance v3, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    const-string v5, "FPS_PTC30"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;->FPS_PTC30:Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;->$VALUES:[Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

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

.method public static valueOf(Ljava/lang/String;)Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;
    .locals 1

    const-class v0, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    return-object p0
.end method

.method public static values()[Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;
    .locals 1

    sget-object v0, Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;->$VALUES:[Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    invoke-virtual {v0}, [Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/benchmark/ByteBenchConfiguration$RECORD_FPS;

    return-object v0
.end method
