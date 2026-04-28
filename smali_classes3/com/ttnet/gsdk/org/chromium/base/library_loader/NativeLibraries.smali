.class public Lcom/ttnet/gsdk/org/chromium/base/library_loader/NativeLibraries;
.super Ljava/lang/Object;
.source "NativeLibraries.java"


# static fields
.field public static final CPU_FAMILY_ARM:I = 0x1

.field public static final CPU_FAMILY_MIPS:I = 0x2

.field public static final CPU_FAMILY_UNKNOWN:I = 0x0

.field public static final CPU_FAMILY_X86:I = 0x3

.field public static LIBRARIES:[Ljava/lang/String; = null

.field public static sCpuFamily:I = 0x1

.field public static sUseLibraryInZipFile:Z = false

.field public static sUseLinker:Z = false

.field public static sUseModernLinker:Z = false

.field public static sVersionNumber:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/ttnet/gsdk/org/chromium/base/library_loader/NativeLibraries;->LIBRARIES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
