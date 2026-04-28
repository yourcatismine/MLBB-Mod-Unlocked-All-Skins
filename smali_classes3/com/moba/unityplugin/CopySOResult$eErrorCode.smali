.class public final enum Lcom/moba/unityplugin/CopySOResult$eErrorCode;
.super Ljava/lang/Enum;
.source "CopySOResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/CopySOResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "eErrorCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moba/unityplugin/CopySOResult$eErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_BinaryPatchMD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_BinaryPatchMD5Missing:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_File_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_File_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Files_Empty:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Logic_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Logic_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Logic_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Logic_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_MaxCount:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Metadata_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Metadata_Delete:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Metadata_Invalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Metadata_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Metadata_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_Metadata_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_OverrideInstall:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kError_WithoutExtracted:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

.field public static final enum kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;


# direct methods
.method private static synthetic $values()[Lcom/moba/unityplugin/CopySOResult$eErrorCode;
    .locals 3

    const/16 v0, 0x15

    new-array v0, v0, [Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_WithoutExtracted:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_OverrideInstall:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Delete:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_BinaryPatchMD5Missing:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_BinaryPatchMD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Invalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Files_Empty:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_File_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_File_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_MaxCount:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kInvalid"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kOK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kOK:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_WithoutExtracted"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_WithoutExtracted:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_OverrideInstall"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_OverrideInstall:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Logic_Copy"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Metadata_Copy"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Metadata_Delete"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Delete:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_BinaryPatchMD5Missing"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_BinaryPatchMD5Missing:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_BinaryPatchMD5"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_BinaryPatchMD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Logic_MD5"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Logic_XXHash"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Metadata_MD5"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_MD5:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Metadata_XXHash"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_XXHash:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Metadata_Invalid"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Invalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Files_Empty"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Files_Empty:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_File_Copy"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_File_Copy:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Logic_Move"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Logic_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_Metadata_Move"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_Metadata_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_File_Move"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_File_Move:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    new-instance v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    const-string v1, "kError_MaxCount"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kError_MaxCount:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-static {}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->$values()[Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->$VALUES:[Lcom/moba/unityplugin/CopySOResult$eErrorCode;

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

.method public static fromInt(I)Lcom/moba/unityplugin/CopySOResult$eErrorCode;
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->values()[Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->ordinal()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    sget-object p0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->kInvalid:Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/moba/unityplugin/CopySOResult$eErrorCode;
    .locals 1

    const-class v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/moba/unityplugin/CopySOResult$eErrorCode;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/CopySOResult$eErrorCode;->$VALUES:[Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    invoke-virtual {v0}, [Lcom/moba/unityplugin/CopySOResult$eErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moba/unityplugin/CopySOResult$eErrorCode;

    return-object v0
.end method
