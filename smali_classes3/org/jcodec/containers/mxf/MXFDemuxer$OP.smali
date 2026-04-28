.class public final Lorg/jcodec/containers/mxf/MXFDemuxer$OP;
.super Ljava/lang/Object;
.source "MXFDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mxf/MXFDemuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OP"
.end annotation


# static fields
.field public static final OP1a:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP1b:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP1c:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP2a:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP2b:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP2c:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP3a:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP3b:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OP3c:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field public static final OPAtom:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

.field private static final _values:[Lorg/jcodec/containers/mxf/MXFDemuxer$OP;


# instance fields
.field public major:I

.field public minor:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    new-instance v0, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v0, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP1a:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v2, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    const/4 v3, 0x2

    invoke-direct {v2, v1, v3}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v2, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP1b:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v4, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    const/4 v5, 0x3

    invoke-direct {v4, v1, v5}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v4, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP1c:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v6, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    invoke-direct {v6, v3, v1}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v6, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP2a:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v7, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    invoke-direct {v7, v3, v3}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v7, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP2b:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v8, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    invoke-direct {v8, v3, v5}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v8, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP2c:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v9, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    invoke-direct {v9, v5, v1}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v9, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP3a:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v10, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    invoke-direct {v10, v5, v3}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v10, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP3b:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v11, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    invoke-direct {v11, v5, v5}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v11, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OP3c:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    new-instance v12, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    const/16 v13, 0x10

    const/4 v14, 0x0

    invoke-direct {v12, v13, v14}, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;-><init>(II)V

    sput-object v12, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->OPAtom:Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    const/16 v13, 0xa

    new-array v13, v13, [Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    aput-object v0, v13, v14

    aput-object v2, v13, v1

    aput-object v4, v13, v3

    aput-object v6, v13, v5

    const/4 v0, 0x4

    aput-object v7, v13, v0

    const/4 v0, 0x5

    aput-object v8, v13, v0

    const/4 v0, 0x6

    aput-object v9, v13, v0

    const/4 v0, 0x7

    aput-object v10, v13, v0

    const/16 v0, 0x8

    aput-object v11, v13, v0

    const/16 v0, 0x9

    aput-object v12, v13, v0

    sput-object v13, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->_values:[Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    return-void
.end method

.method private constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->major:I

    iput p2, p0, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->minor:I

    return-void
.end method

.method public static values()[Lorg/jcodec/containers/mxf/MXFDemuxer$OP;
    .locals 1

    sget-object v0, Lorg/jcodec/containers/mxf/MXFDemuxer$OP;->_values:[Lorg/jcodec/containers/mxf/MXFDemuxer$OP;

    return-object v0
.end method
