.class public final enum Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;
.super Ljava/lang/Enum;
.source "PreDownloadLogic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/PreDownloadLogic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "kResultCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathBinaryPatchMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathFilesEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathNotExists:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_AssetsPathPatchListMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_ClientRealVersionNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_ClientTimestampEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_ClientZoneIdEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_Error:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_OK:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_PersistentAssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_PersistentAssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_ServerHTTPUrlEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_ServerVersionsEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_ServerVersionsNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

.field public static final enum SDKOverride_VersionEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;


# direct methods
.method private static synthetic $values()[Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;
    .locals 3

    const/16 v0, 0x12

    new-array v0, v0, [Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_OK:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_Error:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_VersionEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientRealVersionNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathNotExists:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathFilesEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathBinaryPatchMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathPatchListMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientTimestampEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientZoneIdEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerHTTPUrlEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerVersionsEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerVersionsNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_OK:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_Error"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_Error:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_VersionEmpty"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_VersionEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_ClientRealVersionNotMatched"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientRealVersionNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathEmpty"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathNotExists"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathNotExists:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathFilesEmpty"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathFilesEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathBinaryPatchMD5Missing"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathBinaryPatchMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathPatchListMD5Missing"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathPatchListMD5Missing:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathMD5Invalid"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_AssetsPathCopyFailed"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_AssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_PersistentAssetsPathMD5Invalid"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathMD5Invalid:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_PersistentAssetsPathCopyFailed"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_PersistentAssetsPathCopyFailed:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_ClientTimestampEmpty"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientTimestampEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_ClientZoneIdEmpty"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ClientZoneIdEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_ServerHTTPUrlEmpty"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerHTTPUrlEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_ServerVersionsEmpty"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerVersionsEmpty:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    new-instance v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    const-string v1, "SDKOverride_ServerVersionsNotMatched"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->SDKOverride_ServerVersionsNotMatched:Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {}, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->$values()[Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->$VALUES:[Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;
    .locals 1

    const-class v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    return-object p0
.end method

.method public static values()[Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->$VALUES:[Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    invoke-virtual {v0}, [Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moba/unityplugin/PreDownloadLogic$kResultCode;

    return-object v0
.end method
