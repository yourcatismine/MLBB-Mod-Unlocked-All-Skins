.class final enum Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
.super Ljava/lang/Enum;
.source "CPUArch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/CPUArch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "eCPUArchitecture"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

.field public static final enum UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

.field public static final enum arm:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

.field public static final enum arm64:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

.field public static final enum x86:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->x86:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm64:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    new-instance v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    const-string/jumbo v1, "x86"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->x86:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    new-instance v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    const-string v1, "arm"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    new-instance v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    const-string v1, "arm64"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->arm64:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-static {}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->$values()[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->$VALUES:[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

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

    iput p3, p0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->value:I

    return-void
.end method

.method public static fromInt(I)Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    .locals 5

    invoke-static {}, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->values()[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->UNKNOWN:Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    .locals 1

    const-class v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    return-object p0
.end method

.method public static values()[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->$VALUES:[Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    invoke-virtual {v0}, [Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moba/unityplugin/CPUArch$eCPUArchitecture;

    return-object v0
.end method
