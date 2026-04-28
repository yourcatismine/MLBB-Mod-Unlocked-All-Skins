.class public final enum Lcom/moba/wifip2p/P2PTransferStatus;
.super Ljava/lang/Enum;
.source "P2PTransferStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moba/wifip2p/P2PTransferStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum CancelConnectFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum CancelConnectSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum CheckFileList:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum Connect5GSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ConnectGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum Connecting:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum CreateConnectionSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum CreateGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum Default:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum DownloadError:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum InitFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum NoSpace:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ReceiveClientMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ReceiveDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ReceiveDeviceMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ReceiveServerMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum RequestPeerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum RequestPeersSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ResNotMatchError:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum SDKInvalidate:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum Searching:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum SendDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum SendDeviceMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum SenderCheckFinish:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StartClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StartClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StartServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StartServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StopClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StopClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StopServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum StopServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum TransferClientMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum TransferError:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum TransferServerMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum TransferStart:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum UnZipFinish:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum UnZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum UseProxyError:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum WIFIInvalidate:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ZipFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum ZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

.field public static final enum createGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;


# instance fields
.field private value:I


# direct methods
.method private static synthetic $values()[Lcom/moba/wifip2p/P2PTransferStatus;
    .locals 3

    const/16 v0, 0x2e

    new-array v0, v0, [Lcom/moba/wifip2p/P2PTransferStatus;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->Default:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferStart:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->CreateConnectionSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StartServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StopServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StartClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StopClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->CreateGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ConnectGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeersSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveClientMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveServerMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->CancelConnectSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->Connect5GSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->Searching:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->SendDeviceMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveDeviceMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->Connecting:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x15

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->SenderCheckFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x16

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x17

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->InitFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x18

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x19

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->SDKInvalidate:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->DownloadError:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->NoSpace:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->WIFIInvalidate:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->createGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x20

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferClientMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x21

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferServerMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x22

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StopClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x23

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StopServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x24

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StartClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x25

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StartServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x26

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->CancelConnectFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x27

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->UseProxyError:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x28

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ResNotMatchError:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x29

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->CheckFileList:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->SendDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->TransferError:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->ZipFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "Default"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->Default:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "TransferStart"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferStart:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "TransferSuccess"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "CreateConnectionSuccess"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->CreateConnectionSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "StartServerSuccess"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StartServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "StopServerSuccess"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StopServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "StartClientSuccess"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StartClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "StopClientSuccess"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StopClientSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "CreateGroupSuccess"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->CreateGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "ConnectGroupSuccess"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ConnectGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "RequestPeersSuccess"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeersSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "ReceiveClientMessageSuccess"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveClientMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "ReceiveServerMessageSuccess"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveServerMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "CancelConnectSuccess"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->CancelConnectSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "ZipSuccess"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "Connect5GSuccess"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->Connect5GSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "Searching"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->Searching:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "SendDeviceMessageSuccess"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->SendDeviceMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "ReceiveDeviceMessageSuccess"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveDeviceMessageSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "Connecting"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->Connecting:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "UnZipSuccess"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "SenderCheckFinish"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->SenderCheckFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x16

    const/16 v2, 0x16

    const-string v3, "UnZipFinish"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipFinish:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x17

    const/16 v2, 0x64

    const-string v3, "InitFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->InitFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x18

    const/16 v2, 0x65

    const-string v3, "NoPermission"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x19

    const/16 v2, 0x66

    const-string v3, "SDKInvalidate"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->SDKInvalidate:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x1a

    const/16 v2, 0x67

    const-string v3, "DownloadError"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->DownloadError:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x1b

    const/16 v2, 0x68

    const-string v3, "NoSpace"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->NoSpace:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x1c

    const/16 v2, 0x69

    const-string v3, "WIFIInvalidate"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->WIFIInvalidate:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x1d

    const/16 v2, 0x6a

    const-string v3, "createGroupFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->createGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x1e

    const/16 v2, 0x6b

    const-string v3, "connectGroupFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x1f

    const/16 v2, 0x6c

    const-string v3, "RequestPeerFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->RequestPeerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x20

    const/16 v2, 0x6d

    const-string v3, "TransferClientMessageFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferClientMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x21

    const/16 v2, 0x6e

    const-string v3, "TransferServerMessageFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferServerMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x22

    const/16 v2, 0x6f

    const-string v3, "StopClientFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StopClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x23

    const/16 v2, 0x70

    const-string v3, "StopServerFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StopServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x24

    const/16 v2, 0x71

    const-string v3, "StartClientFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StartClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x25

    const/16 v2, 0x72

    const-string v3, "StartServerFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StartServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x26

    const/16 v2, 0x73

    const-string v3, "CancelConnectFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->CancelConnectFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x27

    const/16 v2, 0x74

    const-string v3, "UseProxyError"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->UseProxyError:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x28

    const/16 v2, 0x75

    const-string v3, "ResNotMatchError"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ResNotMatchError:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x29

    const/16 v2, 0x76

    const-string v3, "CheckFileList"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->CheckFileList:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x2a

    const/16 v2, 0x77

    const-string v3, "SendDeviceMessageFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->SendDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x2b

    const/16 v2, 0x78

    const-string v3, "ReceiveDeviceMessageFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x2c

    const/16 v2, 0x79

    const-string v3, "TransferError"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferError:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v0, Lcom/moba/wifip2p/P2PTransferStatus;

    const/16 v1, 0x2d

    const/16 v2, 0x7a

    const-string v3, "ZipFailed"

    invoke-direct {v0, v3, v1, v2}, Lcom/moba/wifip2p/P2PTransferStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->ZipFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-static {}, Lcom/moba/wifip2p/P2PTransferStatus;->$values()[Lcom/moba/wifip2p/P2PTransferStatus;

    move-result-object v0

    sput-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->$VALUES:[Lcom/moba/wifip2p/P2PTransferStatus;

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

    iput p3, p0, Lcom/moba/wifip2p/P2PTransferStatus;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/moba/wifip2p/P2PTransferStatus;
    .locals 1

    const-class v0, Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moba/wifip2p/P2PTransferStatus;

    return-object p0
.end method

.method public static values()[Lcom/moba/wifip2p/P2PTransferStatus;
    .locals 1

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->$VALUES:[Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, [Lcom/moba/wifip2p/P2PTransferStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moba/wifip2p/P2PTransferStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/moba/wifip2p/P2PTransferStatus;->value:I

    return v0
.end method
