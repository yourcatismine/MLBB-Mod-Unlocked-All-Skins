.class final enum Lcom/moba/sevenzip/SevenZipTask$TaskType;
.super Ljava/lang/Enum;
.source "SevenZipTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/sevenzip/SevenZipTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "TaskType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moba/sevenzip/SevenZipTask$TaskType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moba/sevenzip/SevenZipTask$TaskType;

.field public static final enum ASSET:Lcom/moba/sevenzip/SevenZipTask$TaskType;

.field public static final enum FILE:Lcom/moba/sevenzip/SevenZipTask$TaskType;

.field public static final enum INVALID:Lcom/moba/sevenzip/SevenZipTask$TaskType;


# direct methods
.method private static synthetic $values()[Lcom/moba/sevenzip/SevenZipTask$TaskType;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->INVALID:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->ASSET:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/moba/sevenzip/SevenZipTask$TaskType;->FILE:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const-string v1, "INVALID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/moba/sevenzip/SevenZipTask$TaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;->INVALID:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    new-instance v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const-string v1, "ASSET"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/moba/sevenzip/SevenZipTask$TaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;->ASSET:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    new-instance v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;

    const-string v1, "FILE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/moba/sevenzip/SevenZipTask$TaskType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;->FILE:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    invoke-static {}, Lcom/moba/sevenzip/SevenZipTask$TaskType;->$values()[Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v0

    sput-object v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;->$VALUES:[Lcom/moba/sevenzip/SevenZipTask$TaskType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/moba/sevenzip/SevenZipTask$TaskType;
    .locals 1

    const-class v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moba/sevenzip/SevenZipTask$TaskType;

    return-object p0
.end method

.method public static values()[Lcom/moba/sevenzip/SevenZipTask$TaskType;
    .locals 1

    sget-object v0, Lcom/moba/sevenzip/SevenZipTask$TaskType;->$VALUES:[Lcom/moba/sevenzip/SevenZipTask$TaskType;

    invoke-virtual {v0}, [Lcom/moba/sevenzip/SevenZipTask$TaskType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moba/sevenzip/SevenZipTask$TaskType;

    return-object v0
.end method
